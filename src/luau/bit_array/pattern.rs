use std::collections::BTreeMap;

use gleam_core::{
    ast::{Endianness, IntOperator},
    exhaustiveness::{
        BitArrayMatchedValue, BitArrayTest, BoundValue, MatchTest, Offset, ReadAction, ReadSize,
        ReadType, RuntimeCheck, SizeOperator, SizeTest, Variable, VariableUsage,
    },
    parse::LiteralFloatValue,
};
use src_span::SrcSpan;

use super::{
    COMPILE_TIME_INT_MAX_BITS, IntSignedness, endianness_luau_flag, int_to_bytes, quote_bytes,
    scale_by_unit, signedness_luau_flag,
};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{
        lower::{
            ModuleEmitter,
            case::{CaseStrings, case_string},
            expression::{RenderedOperands, lower_integer_literal, render_float_literal},
        },
        shared_runtime::RuntimeFunction,
        syntax::{FunctionLiteral, LuauCall, render_function_literal, render_single_value_call},
    },
};

struct PatternSegmentEntry<'a> {
    read_action: &'a ReadAction,
}

struct PatternSegmentSlots<'a> {
    entries: Vec<PatternSegmentEntry<'a>>,
    by_name: BTreeMap<&'a str, Vec<usize>>,
}

impl<'a> PatternSegmentSlots<'a> {
    fn empty() -> Self {
        Self {
            entries: Vec::new(),
            by_name: BTreeMap::new(),
        }
    }

    fn lookup_matching(&self, name: &str, read_action: &ReadAction) -> Option<usize> {
        let candidate_slots = self.by_name.get(name)?;
        for &slot in candidate_slots {
            if let Some(entry) = slot
                .checked_sub(1)
                .and_then(|index| self.entries.get(index))
                && shallow_read_action_eq(entry.read_action, read_action)
            {
                return Some(slot);
            }
        }
        None
    }

    fn lookup_slot(&self, name: &str, read_action: &ReadAction) -> Option<usize> {
        let candidate_slots = self.by_name.get(name)?;
        if let [only_slot] = candidate_slots.as_slice() {
            return Some(*only_slot);
        }
        self.lookup_matching(name, read_action)
    }

    fn collect_from_usage(&mut self, usage: &'a VariableUsage) {
        match usage {
            VariableUsage::OutsideVariable(_) => {}
            VariableUsage::PatternSegment(name, read_action) => {
                let read_action: &'a ReadAction = read_action;
                match self.lookup_matching(name.as_str(), read_action) {
                    Some(_already_collected_slot) => {}
                    None => self.collect_new_pattern_segment(name.as_str(), read_action),
                }
            }
        }
    }

    fn collect_new_pattern_segment(&mut self, name: &'a str, read_action: &'a ReadAction) {
        self.collect_from_read_action(read_action);
        // Collecting the read action's own offsets can register this same segment.
        let None = self.lookup_matching(name, read_action) else {
            return;
        };
        let slot = self.entries.len().saturating_add(1);
        self.entries.push(PatternSegmentEntry { read_action });
        self.by_name.entry(name).or_default().push(slot);
    }

    fn collect_from_offset(&mut self, offset: &'a Offset) {
        let mut segment_usages = Vec::new();
        for (usage, _) in &offset.variables {
            match usage {
                VariableUsage::OutsideVariable(_) => {}
                VariableUsage::PatternSegment(name, _) => {
                    segment_usages.push((name.as_str(), usage));
                }
            }
        }
        segment_usages.sort_unstable_by_key(|(name, _)| *name);
        for (_, usage) in segment_usages {
            self.collect_from_usage(usage);
        }
        for calculation in &offset.calculations {
            self.collect_from_offset(&calculation.left);
            self.collect_from_offset(&calculation.right);
        }
    }

    fn collect_from_read_size(&mut self, size: &'a ReadSize) {
        match size {
            ReadSize::VariableBits { variable, .. } => self.collect_from_usage(variable),
            ReadSize::BinaryOperator { left, right, .. } => {
                self.collect_from_read_size(left);
                self.collect_from_read_size(right);
            }
            ReadSize::ConstantBits(_) | ReadSize::RemainingBits | ReadSize::RemainingBytes => {}
        }
    }

    fn collect_from_read_action(&mut self, read_action: &'a ReadAction) {
        self.collect_from_offset(&read_action.from);
        self.collect_from_read_size(&read_action.size);
    }
}

#[derive(Clone, Copy)]
struct BitArrayReadContext<'a> {
    bit_array: &'a Variable,
    strings: &'a CaseStrings<'a>,
    location: SrcSpan,
    slots: Option<&'a PatternSegmentSlots<'a>>,
}

#[derive(Clone, Copy)]
struct BitArrayPatternTarget<'a> {
    subject: &'a str,
    context: BitArrayReadContext<'a>,
}

impl ModuleEmitter<'_, '_> {
    pub(in crate::luau) fn lower_bit_array_check(
        &mut self,
        variable: &Variable,
        test: &BitArrayTest,
        strings: &CaseStrings<'_>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        self.runtime_functions.insert(RuntimeFunction::BitArray);
        let slots = collect_test_pattern_segments(test);
        self.render_with_pattern_segments(
            variable,
            &slots,
            strings,
            location,
            |emitter, context| emitter.lower_bit_array_check_inner(test, context),
        )
    }

    fn lower_bit_array_check_inner(
        &mut self,
        test: &BitArrayTest,
        context: BitArrayReadContext<'_>,
    ) -> Result<String, CompileModuleError> {
        let subject = case_string(context.strings, context.bit_array).value(self);
        match test {
            BitArrayTest::Size(SizeTest { operator, size }) => {
                let operator = match operator {
                    SizeOperator::GreaterEqual => ">=",
                    SizeOperator::Equal => "==",
                };
                let size = self.lower_bit_array_offset(size, context)?;
                Ok(format!("({subject}.bit_size {operator} {size})"))
            }
            BitArrayTest::CatchAllIsBytes { size_so_far } => {
                if offset_is_zero(size_so_far) {
                    return Ok(format!("({subject}.bit_size % 8 == 0)"));
                }
                let so_far = self.lower_bit_array_offset(size_so_far, context)?;
                Ok(format!("((({subject}.bit_size - ({so_far})) % 8) == 0)"))
            }
            BitArrayTest::ReadSizeIsNotNegative { size } => {
                let size = self.lower_bit_array_read_size(size, context)?;
                Ok(format!("(({size}) >= 0)"))
            }
            BitArrayTest::SegmentIsFiniteFloat { read_action } => {
                let read = self.lower_bit_array_read_inner(read_action, context)?;
                Ok(format!("gleam_bit_array_is_finite({read})"))
            }
            BitArrayTest::Match(match_test) => self.lower_bit_array_match_check(
                BitArrayPatternTarget {
                    subject: &subject,
                    context,
                },
                match_test,
                test,
            ),
        }
    }

    fn lower_bit_array_match_check(
        &mut self,
        target: BitArrayPatternTarget<'_>,
        match_test: &MatchTest,
        test: &BitArrayTest,
    ) -> Result<String, CompileModuleError> {
        let MatchTest { value, read_action } = match_test;
        match value {
            BitArrayMatchedValue::LiteralString { bytes, .. } => {
                if bytes.is_empty() {
                    return Ok("true".to_owned());
                }
                let start = self.lower_bit_array_offset(&read_action.from, target.context)?;
                Ok(format!(
                    "gleam_bit_array_matches_bytes({}, {start}, {})",
                    target.subject,
                    quote_bytes(bytes),
                ))
            }
            BitArrayMatchedValue::LiteralInt { value, .. } => {
                self.lower_bit_array_literal_int_check(target, value, read_action)
            }
            BitArrayMatchedValue::LiteralFloat(expected) => {
                let Some(parsed) = LiteralFloatValue::parse(expected) else {
                    return Err(self.refuse(
                        target.context.location,
                        LuauRefusal::CasePattern {
                            check: Box::new(RuntimeCheck::BitArray { test: test.clone() }),
                        },
                    ));
                };
                let literal = render_float_literal(parsed.value());
                let read = self.lower_bit_array_read_inner(read_action, target.context)?;
                Ok(format!("({read} == {literal})"))
            }
            BitArrayMatchedValue::Variable(_)
            | BitArrayMatchedValue::Discard(_)
            | BitArrayMatchedValue::Assign { .. } => Err(self.refuse(
                target.context.location,
                LuauRefusal::CasePattern {
                    check: Box::new(RuntimeCheck::BitArray { test: test.clone() }),
                },
            )),
        }
    }

    fn lower_bit_array_literal_int_check<Value>(
        &mut self,
        target: BitArrayPatternTarget<'_>,
        value: Value,
        read_action: &ReadAction,
    ) -> Result<String, CompileModuleError>
    where
        Value: Copy + TryInto<i128> + TryInto<i64> + std::fmt::Display,
    {
        if let Some(size_bits) = read_size_constant_u32(&read_action.size) {
            match TryInto::<i128>::try_into(value) {
                Err(_) if size_bits <= 127 => return Ok("false".to_owned()),
                Err(_) => {}
                Ok(val_i128) => {
                    let signedness = read_action_signedness(read_action);
                    if !is_representable_in_bits(val_i128, size_bits, signedness) {
                        return Ok("false".to_owned());
                    }
                    if size_bits > 0
                        && size_bits <= COMPILE_TIME_INT_MAX_BITS
                        && size_bits.is_multiple_of(8)
                        && let Some(bytes) =
                            int_to_bytes(val_i128, size_bits, read_action.endianness)
                    {
                        if let [byte] = bytes.as_slice()
                            && let Some(from_byte) = offset_constant_bytes(&read_action.from)
                        {
                            return Ok(format!(
                                "(gleam_bit_array_byte_at({}, {from_byte}) == {byte})",
                                target.subject,
                            ));
                        }
                        let start =
                            self.lower_bit_array_offset(&read_action.from, target.context)?;
                        return Ok(format!(
                            "gleam_bit_array_matches_bytes({}, {start}, {})",
                            target.subject,
                            quote_bytes(&bytes),
                        ));
                    }
                }
            }
        }
        let literal = lower_integer_literal(value, &value.to_string())
            .map_err(|reason| self.refuse(target.context.location, reason))?;
        let read = self.lower_bit_array_read_inner(read_action, target.context)?;
        Ok(format!("({read} == {literal})"))
    }

    pub(in crate::luau) fn lower_bit_array_read(
        &mut self,
        bit_array: &Variable,
        read_action: &ReadAction,
        strings: &CaseStrings<'_>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        self.runtime_functions.insert(RuntimeFunction::BitArray);
        let mut slots = PatternSegmentSlots::empty();
        slots.collect_from_read_action(read_action);
        self.render_with_pattern_segments(
            bit_array,
            &slots,
            strings,
            location,
            |emitter, context| emitter.lower_bit_array_read_inner(read_action, context),
        )
    }

    fn render_with_pattern_segments(
        &mut self,
        bit_array: &Variable,
        slots: &PatternSegmentSlots<'_>,
        strings: &CaseStrings<'_>,
        location: SrcSpan,
        render_final: impl FnOnce(
            &mut Self,
            BitArrayReadContext<'_>,
        ) -> Result<String, CompileModuleError>,
    ) -> Result<String, CompileModuleError> {
        if slots.entries.is_empty() {
            return render_final(
                self,
                BitArrayReadContext {
                    bit_array,
                    strings,
                    location,
                    slots: None,
                },
            );
        }
        let context = BitArrayReadContext {
            bit_array,
            strings,
            location,
            slots: Some(slots),
        };
        let mut lines = Vec::with_capacity(slots.entries.len().saturating_add(2));
        lines.push("local gleam_seg = {}".to_owned());
        for (index, entry) in slots.entries.iter().enumerate() {
            let lowered = self.lower_bit_array_read_inner(entry.read_action, context)?;
            lines.push(format!(
                "gleam_seg[{}] = {lowered}",
                index.saturating_add(1),
            ));
        }
        let final_expr = render_final(self, context)?;
        lines.push(format!("return {final_expr}"));
        let body = lines.join("\n");
        let function = render_function_literal(FunctionLiteral {
            parameters: "",
            body: &body,
        });
        Ok(render_single_value_call(LuauCall {
            function: &function,
            arguments: "",
        }))
    }

    fn lower_bit_array_read_inner(
        &mut self,
        read_action: &ReadAction,
        context: BitArrayReadContext<'_>,
    ) -> Result<String, CompileModuleError> {
        let subject = case_string(context.strings, context.bit_array).value(self);
        match &read_action.size {
            ReadSize::RemainingBits | ReadSize::RemainingBytes => {
                let from = self.lower_bit_array_offset(&read_action.from, context)?;
                return Ok(format!("gleam_bit_array_slice({subject}, {from})"));
            }
            ReadSize::ConstantBits(_)
            | ReadSize::VariableBits { .. }
            | ReadSize::BinaryOperator { .. } => {}
        }

        if matches!(read_action.type_, ReadType::Int)
            && !read_action.signed
            && read_size_constant_u32(&read_action.size) == Some(8)
            && let Some(from_byte) = offset_constant_bytes(&read_action.from)
        {
            return Ok(format!("gleam_bit_array_byte_at({subject}, {from_byte})"));
        }

        let start = self.lower_bit_array_offset(&read_action.from, context)?;
        let size = self.lower_bit_array_read_size(&read_action.size, context)?;
        let is_big = endianness_luau_flag(read_action.endianness);
        let is_signed = signedness_luau_flag(read_action_signedness(read_action));
        match read_action.type_ {
            ReadType::Int => Ok(format!(
                "gleam_bit_array_slice_to_int({subject}, {start}, {size}, {is_big}, {is_signed})"
            )),
            ReadType::Float => Ok(format!(
                "gleam_bit_array_slice_to_float({subject}, {start}, {size}, {is_big})"
            )),
            ReadType::BitArray => Ok(format!("gleam_bit_array_slice({subject}, {start}, {size})")),
            ReadType::String | ReadType::UtfCodepoint => Err(self.refuse(
                context.location,
                LuauRefusal::CaseBinding {
                    value: Box::new(BoundValue::BitArraySlice {
                        bit_array: context.bit_array.clone(),
                        read_action: read_action.clone(),
                    }),
                },
            )),
        }
    }

    fn lower_bit_array_offset(
        &mut self,
        offset: &Offset,
        context: BitArrayReadContext<'_>,
    ) -> Result<String, CompileModuleError> {
        let mut pieces = Vec::new();
        if !matches!(i64::try_from(&offset.constant), Ok(0)) {
            let constant = lower_integer_literal(&offset.constant, &offset.constant.to_string())
                .map_err(|reason| self.refuse(context.location, reason))?;
            pieces.push(constant);
        }

        let mut lowered_variables = Vec::with_capacity(offset.variables.len());
        for (usage, &times) in &offset.variables {
            let rank = usage_kind_rank(usage);
            let rendered = self.lower_variable_usage(usage, context)?;
            lowered_variables.push((usage.name().as_str(), rank, times, rendered));
        }
        lowered_variables.sort_unstable();
        for (_, _, times, variable) in lowered_variables {
            if times == 1 {
                pieces.push(variable);
            } else {
                pieces.push(format!("(({variable}) * {times})"));
            }
        }

        for calculation in &offset.calculations {
            let left = self.lower_bit_array_offset(&calculation.left, context)?;
            let right = self.lower_bit_array_offset(&calculation.right, context)?;
            pieces.push(self.lower_int_operator(
                calculation.operator,
                RenderedOperands {
                    left: &left,
                    right: &right,
                },
            ));
        }

        match pieces.as_slice() {
            [] => Ok("0".to_owned()),
            [only] => Ok(only.clone()),
            [_, _, ..] => Ok(format!("({})", pieces.join(" + "))),
        }
    }

    fn lower_bit_array_read_size(
        &mut self,
        size: &ReadSize,
        context: BitArrayReadContext<'_>,
    ) -> Result<String, CompileModuleError> {
        match size {
            ReadSize::ConstantBits(value) => lower_integer_literal(value, &value.to_string())
                .map_err(|reason| self.refuse(context.location, reason)),
            ReadSize::VariableBits { variable, unit } => {
                let variable = self.lower_variable_usage(variable, context)?;
                Ok(scale_by_unit(variable, *unit))
            }
            ReadSize::BinaryOperator {
                left,
                right,
                operator,
            } => {
                let left = self.lower_bit_array_read_size(left, context)?;
                let right = self.lower_bit_array_read_size(right, context)?;
                Ok(self.lower_int_operator(
                    *operator,
                    RenderedOperands {
                        left: &left,
                        right: &right,
                    },
                ))
            }
            ReadSize::RemainingBits | ReadSize::RemainingBytes => Err(self.refuse(
                context.location,
                LuauRefusal::CasePattern {
                    check: Box::new(RuntimeCheck::BitArray {
                        test: BitArrayTest::ReadSizeIsNotNegative { size: size.clone() },
                    }),
                },
            )),
        }
    }

    fn lower_variable_usage(
        &mut self,
        usage: &VariableUsage,
        context: BitArrayReadContext<'_>,
    ) -> Result<String, CompileModuleError> {
        match usage {
            VariableUsage::PatternSegment(name, read_action) => {
                if let Some(slot) = context
                    .slots
                    .and_then(|table| table.lookup_slot(name.as_str(), read_action))
                {
                    return Ok(format!("gleam_seg[{slot}]"));
                }
                self.lower_bit_array_read_inner(read_action, context)
            }
            VariableUsage::OutsideVariable(name) => Ok(self.lookup_local(name)),
        }
    }

    fn lower_int_operator(
        &mut self,
        operator: IntOperator,
        operands: RenderedOperands<'_>,
    ) -> String {
        let left = operands.left;
        let right = operands.right;
        match operator {
            IntOperator::Add => format!("(({left}) + ({right}))"),
            IntOperator::Subtract => format!("(({left}) - ({right}))"),
            IntOperator::Multiply => format!("(({left}) * ({right}))"),
            IntOperator::Divide => self.runtime_binary_call(RuntimeFunction::DivideInt, operands),
            IntOperator::Remainder => {
                self.runtime_binary_call(RuntimeFunction::RemainderInt, operands)
            }
        }
    }
}

fn collect_test_pattern_segments(test: &BitArrayTest) -> PatternSegmentSlots<'_> {
    let mut slots = PatternSegmentSlots::empty();
    match test {
        BitArrayTest::Size(SizeTest { size, .. }) => slots.collect_from_offset(size),
        BitArrayTest::CatchAllIsBytes { size_so_far } => slots.collect_from_offset(size_so_far),
        BitArrayTest::ReadSizeIsNotNegative { size } => slots.collect_from_read_size(size),
        BitArrayTest::SegmentIsFiniteFloat { read_action } => {
            slots.collect_from_read_action(read_action);
        }
        BitArrayTest::Match(MatchTest { value, read_action }) => match value {
            BitArrayMatchedValue::LiteralString { bytes, .. } => {
                if !bytes.is_empty() {
                    slots.collect_from_offset(&read_action.from);
                }
            }
            BitArrayMatchedValue::LiteralInt { value, .. } => {
                collect_literal_int_pattern_segments(&mut slots, value, read_action);
            }
            BitArrayMatchedValue::LiteralFloat(_) => {
                slots.collect_from_read_action(read_action);
            }
            BitArrayMatchedValue::Variable(_)
            | BitArrayMatchedValue::Discard(_)
            | BitArrayMatchedValue::Assign { .. } => {}
        },
    }
    slots
}

fn collect_literal_int_pattern_segments<'a, Value>(
    slots: &mut PatternSegmentSlots<'a>,
    value: Value,
    read_action: &'a ReadAction,
) where
    Value: Copy + TryInto<i128>,
{
    if let Some(size_bits) = read_size_constant_u32(&read_action.size) {
        match TryInto::<i128>::try_into(value) {
            Err(_) if size_bits <= 127 => return,
            Err(_) => {}
            Ok(val_i128) => {
                let signedness = read_action_signedness(read_action);
                if !is_representable_in_bits(val_i128, size_bits, signedness) {
                    return;
                }
                if size_bits > 0
                    && size_bits <= COMPILE_TIME_INT_MAX_BITS
                    && size_bits.is_multiple_of(8)
                    && int_has_compile_time_bytes(val_i128, size_bits, read_action.endianness)
                {
                    slots.collect_from_offset(&read_action.from);
                    return;
                }
            }
        }
    }
    slots.collect_from_read_action(read_action);
}

fn int_has_compile_time_bytes(value: i128, size_bits: u32, endianness: Endianness) -> bool {
    match int_to_bytes(value, size_bits, endianness) {
        Some(_bytes) => true,
        None => false,
    }
}

const fn usage_kind_rank(usage: &VariableUsage) -> u8 {
    match usage {
        VariableUsage::OutsideVariable(_) => 0,
        VariableUsage::PatternSegment(_, _) => 1,
    }
}

fn shallow_usage_eq(first: &VariableUsage, second: &VariableUsage) -> bool {
    usage_kind_rank(first) == usage_kind_rank(second) && first.name() == second.name()
}

fn shallow_offset_eq(first: &Offset, second: &Offset) -> bool {
    if first.constant != second.constant
        || first.variables.len() != second.variables.len()
        || first.calculations.len() != second.calculations.len()
    {
        return false;
    }
    let mut first_vars = first
        .variables
        .iter()
        .map(|(usage, &times)| (usage.name().as_str(), usage_kind_rank(usage), times))
        .collect::<Vec<_>>();
    let mut second_vars = second
        .variables
        .iter()
        .map(|(usage, &times)| (usage.name().as_str(), usage_kind_rank(usage), times))
        .collect::<Vec<_>>();
    first_vars.sort_unstable();
    second_vars.sort_unstable();
    if first_vars != second_vars {
        return false;
    }
    first
        .calculations
        .iter()
        .zip(&second.calculations)
        .all(|(first_calc, second_calc)| {
            first_calc.operator == second_calc.operator
                && shallow_offset_eq(&first_calc.left, &second_calc.left)
                && shallow_offset_eq(&first_calc.right, &second_calc.right)
        })
}

fn shallow_read_size_eq(first: &ReadSize, second: &ReadSize) -> bool {
    match (first, second) {
        (ReadSize::ConstantBits(first_bits), ReadSize::ConstantBits(second_bits)) => {
            first_bits == second_bits
        }
        (
            ReadSize::VariableBits {
                variable: first_variable,
                unit: first_unit,
            },
            ReadSize::VariableBits {
                variable: second_variable,
                unit: second_unit,
            },
        ) => first_unit == second_unit && shallow_usage_eq(first_variable, second_variable),
        (
            ReadSize::BinaryOperator {
                left: first_left,
                right: first_right,
                operator: first_operator,
            },
            ReadSize::BinaryOperator {
                left: second_left,
                right: second_right,
                operator: second_operator,
            },
        ) => {
            first_operator == second_operator
                && shallow_read_size_eq(first_left, second_left)
                && shallow_read_size_eq(first_right, second_right)
        }
        (ReadSize::RemainingBits, ReadSize::RemainingBits)
        | (ReadSize::RemainingBytes, ReadSize::RemainingBytes) => true,
        (
            ReadSize::ConstantBits(_),
            ReadSize::VariableBits { .. }
            | ReadSize::BinaryOperator { .. }
            | ReadSize::RemainingBits
            | ReadSize::RemainingBytes,
        )
        | (
            ReadSize::VariableBits { .. },
            ReadSize::ConstantBits(_)
            | ReadSize::BinaryOperator { .. }
            | ReadSize::RemainingBits
            | ReadSize::RemainingBytes,
        )
        | (
            ReadSize::BinaryOperator { .. },
            ReadSize::ConstantBits(_)
            | ReadSize::VariableBits { .. }
            | ReadSize::RemainingBits
            | ReadSize::RemainingBytes,
        )
        | (
            ReadSize::RemainingBits,
            ReadSize::ConstantBits(_)
            | ReadSize::VariableBits { .. }
            | ReadSize::BinaryOperator { .. }
            | ReadSize::RemainingBytes,
        )
        | (
            ReadSize::RemainingBytes,
            ReadSize::ConstantBits(_)
            | ReadSize::VariableBits { .. }
            | ReadSize::BinaryOperator { .. }
            | ReadSize::RemainingBits,
        ) => false,
    }
}

fn shallow_read_action_eq(first: &ReadAction, second: &ReadAction) -> bool {
    first.type_ == second.type_
        && first.endianness == second.endianness
        && first.signed == second.signed
        && shallow_offset_eq(&first.from, &second.from)
        && shallow_read_size_eq(&first.size, &second.size)
}

fn read_action_signedness(read_action: &ReadAction) -> IntSignedness {
    if read_action.signed {
        return IntSignedness::Signed;
    }
    IntSignedness::Unsigned
}

fn is_representable_in_bits(value: i128, size_bits: u32, signedness: IntSignedness) -> bool {
    if size_bits == 0 {
        return value == 0;
    }
    match signedness {
        IntSignedness::Signed => {
            if size_bits >= 128 {
                return true;
            }
            let limit = 1_i128 << (size_bits - 1);
            value >= -limit && value < limit
        }
        IntSignedness::Unsigned => {
            if value < 0 {
                return false;
            }
            if size_bits >= 127 {
                return true;
            }
            let limit = 1_i128 << size_bits;
            value < limit
        }
    }
}

fn offset_is_zero(offset: &Offset) -> bool {
    offset.variables.is_empty()
        && offset.calculations.is_empty()
        && matches!(i64::try_from(&offset.constant), Ok(0))
}

fn offset_constant_bits(offset: &Offset) -> Option<i64> {
    if !offset.variables.is_empty() || !offset.calculations.is_empty() {
        return None;
    }
    let Ok(bits) = i64::try_from(&offset.constant) else {
        return None;
    };
    Some(bits)
}

fn offset_constant_bytes(offset: &Offset) -> Option<u64> {
    let bits = offset_constant_bits(offset)?;
    let Ok(bits) = u64::try_from(bits) else {
        return None;
    };
    if !bits.is_multiple_of(8) {
        return None;
    }
    Some(bits / 8)
}

fn read_size_constant_i64(size: &ReadSize) -> Option<i64> {
    let value = match size {
        ReadSize::ConstantBits(value) => value,
        ReadSize::VariableBits { .. }
        | ReadSize::BinaryOperator { .. }
        | ReadSize::RemainingBits
        | ReadSize::RemainingBytes => return None,
    };
    let Ok(bits) = i64::try_from(value) else {
        return None;
    };
    Some(bits)
}

fn read_size_constant_u32(size: &ReadSize) -> Option<u32> {
    let bits = read_size_constant_i64(size)?;
    let Ok(bits) = u32::try_from(bits) else {
        return None;
    };
    Some(bits)
}
