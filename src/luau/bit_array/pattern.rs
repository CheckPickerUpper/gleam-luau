use gleam_core::{
    ast::IntOperator,
    exhaustiveness::{
        BitArrayMatchedValue, BitArrayTest, BoundValue, MatchTest, Offset, ReadAction, ReadSize,
        ReadType, RuntimeCheck, SizeOperator, SizeTest, Variable, VariableUsage,
    },
    parse::LiteralFloatValue,
};
use src_span::SrcSpan;

use super::{COMPILE_TIME_INT_MAX_BITS, int_to_bytes, luau_bool, quote_bytes, scale_by_unit};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{
        ModuleEmitter, RuntimeFunction, local_name,
        lower_case::CaseStrings,
        lower_expression::{lower_integer_literal, render_float_literal},
    },
};

struct BitArrayPatternTarget<'a> {
    variable: &'a Variable,
    subject: &'a str,
    strings: &'a CaseStrings<'a>,
    location: SrcSpan,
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
        let subject = strings.string(variable).value();
        match test {
            BitArrayTest::Size(SizeTest { operator, size }) => {
                let operator = match operator {
                    SizeOperator::GreaterEqual => ">=",
                    SizeOperator::Equal => "==",
                };
                let size = self.lower_bit_array_offset(variable, size, strings, location)?;
                Ok(format!("({subject}.bit_size {operator} {size})"))
            }
            BitArrayTest::CatchAllIsBytes { size_so_far } => {
                if offset_is_zero(size_so_far) {
                    return Ok(format!("({subject}.bit_size % 8 == 0)"));
                }
                let so_far =
                    self.lower_bit_array_offset(variable, size_so_far, strings, location)?;
                Ok(format!("((({subject}.bit_size - ({so_far})) % 8) == 0)"))
            }
            BitArrayTest::ReadSizeIsNotNegative { size } => {
                let size = self.lower_bit_array_read_size(variable, size, strings, location)?;
                Ok(format!("(({size}) >= 0)"))
            }
            BitArrayTest::SegmentIsFiniteFloat { read_action } => {
                let read = self.lower_bit_array_read(variable, read_action, strings, location)?;
                Ok(format!("gleam_bit_array_is_finite({read})"))
            }
            BitArrayTest::Match(match_test) => self.lower_bit_array_match_check(
                &BitArrayPatternTarget {
                    variable,
                    subject: &subject,
                    strings,
                    location,
                },
                match_test,
                test,
            ),
        }
    }

    fn lower_bit_array_match_check(
        &mut self,
        target: &BitArrayPatternTarget<'_>,
        match_test: &MatchTest,
        test: &BitArrayTest,
    ) -> Result<String, CompileModuleError> {
        let MatchTest { value, read_action } = match_test;
        match value {
            BitArrayMatchedValue::LiteralString { bytes, .. } => {
                if bytes.is_empty() {
                    return Ok("true".to_owned());
                }
                let start = self.lower_bit_array_offset(
                    target.variable,
                    &read_action.from,
                    target.strings,
                    target.location,
                )?;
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
                        target.location,
                        LuauRefusal::CasePattern {
                            check: Box::new(RuntimeCheck::BitArray { test: test.clone() }),
                        },
                    ));
                };
                let literal = render_float_literal(parsed.value());
                let read = self.lower_bit_array_read(
                    target.variable,
                    read_action,
                    target.strings,
                    target.location,
                )?;
                Ok(format!("({read} == {literal})"))
            }
            BitArrayMatchedValue::Variable(_)
            | BitArrayMatchedValue::Discard(_)
            | BitArrayMatchedValue::Assign { .. } => Err(self.refuse(
                target.location,
                LuauRefusal::CasePattern {
                    check: Box::new(RuntimeCheck::BitArray { test: test.clone() }),
                },
            )),
        }
    }

    fn lower_bit_array_literal_int_check<Value>(
        &mut self,
        target: &BitArrayPatternTarget<'_>,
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
                    if !is_representable_in_bits(val_i128, size_bits, read_action.signed) {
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
                        let start = self.lower_bit_array_offset(
                            target.variable,
                            &read_action.from,
                            target.strings,
                            target.location,
                        )?;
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
            .map_err(|reason| self.refuse(target.location, reason))?;
        let read = self.lower_bit_array_read(
            target.variable,
            read_action,
            target.strings,
            target.location,
        )?;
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
        let subject = strings.string(bit_array).value();
        match &read_action.size {
            ReadSize::RemainingBits | ReadSize::RemainingBytes => {
                let from =
                    self.lower_bit_array_offset(bit_array, &read_action.from, strings, location)?;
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

        let (start, end) = self.lower_bit_array_slice_bounds(
            bit_array,
            &read_action.from,
            &read_action.size,
            strings,
            location,
        )?;
        let is_big = luau_bool(read_action.endianness.is_big());
        let is_signed = luau_bool(read_action.signed);
        match read_action.type_ {
            ReadType::Int => Ok(format!(
                "gleam_bit_array_slice_to_int({subject}, {start}, {end}, {is_big}, {is_signed})"
            )),
            ReadType::Float => Ok(format!(
                "gleam_bit_array_slice_to_float({subject}, {start}, {end}, {is_big})"
            )),
            ReadType::BitArray => Ok(format!("gleam_bit_array_slice({subject}, {start}, {end})")),
            ReadType::String | ReadType::UtfCodepoint => Err(self.refuse(
                location,
                LuauRefusal::CaseBinding {
                    value: Box::new(BoundValue::BitArraySlice {
                        bit_array: bit_array.clone(),
                        read_action: read_action.clone(),
                    }),
                },
            )),
        }
    }

    fn lower_bit_array_slice_bounds(
        &mut self,
        bit_array: &Variable,
        from: &Offset,
        size: &ReadSize,
        strings: &CaseStrings<'_>,
        location: SrcSpan,
    ) -> Result<(String, String), CompileModuleError> {
        if let (Some(from_bits), Some(size_bits)) =
            (offset_constant_bits(from), read_size_constant_i64(size))
            && let Some(end_bits) = from_bits.checked_add(size_bits)
        {
            let start = lower_integer_literal(from_bits, &from_bits.to_string())
                .map_err(|reason| self.refuse(location, reason))?;
            let end = lower_integer_literal(end_bits, &end_bits.to_string())
                .map_err(|reason| self.refuse(location, reason))?;
            return Ok((start, end));
        }

        let size_expr = self.lower_bit_array_read_size(bit_array, size, strings, location)?;
        if offset_is_zero(from) {
            return Ok(("0".to_owned(), size_expr));
        }
        let start_expr = self.lower_bit_array_offset(bit_array, from, strings, location)?;
        let end_expr = format!("(({start_expr}) + ({size_expr}))");
        Ok((start_expr, end_expr))
    }

    fn lower_bit_array_offset(
        &mut self,
        bit_array: &Variable,
        offset: &Offset,
        strings: &CaseStrings<'_>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let mut pieces = Vec::new();
        if !matches!(i64::try_from(&offset.constant), Ok(0)) {
            let constant = lower_integer_literal(&offset.constant, &offset.constant.to_string())
                .map_err(|reason| self.refuse(location, reason))?;
            pieces.push(constant);
        }

        let mut lowered_variables = Vec::with_capacity(offset.variables.len());
        for (usage, &times) in &offset.variables {
            let rank = match usage {
                VariableUsage::OutsideVariable(_) => 0_u8,
                VariableUsage::PatternSegment(_, _) => 1_u8,
            };
            let rendered = self.lower_variable_usage(bit_array, usage, strings, location)?;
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
            let left =
                self.lower_bit_array_offset(bit_array, &calculation.left, strings, location)?;
            let right =
                self.lower_bit_array_offset(bit_array, &calculation.right, strings, location)?;
            pieces.push(self.lower_int_operator(calculation.operator, &left, &right));
        }

        match pieces.as_slice() {
            [] => Ok("0".to_owned()),
            [only] => Ok(only.clone()),
            [_, _, ..] => Ok(format!("({})", pieces.join(" + "))),
        }
    }

    fn lower_bit_array_read_size(
        &mut self,
        bit_array: &Variable,
        size: &ReadSize,
        strings: &CaseStrings<'_>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        match size {
            ReadSize::ConstantBits(value) => lower_integer_literal(value, &value.to_string())
                .map_err(|reason| self.refuse(location, reason)),
            ReadSize::VariableBits { variable, unit } => {
                let variable = self.lower_variable_usage(bit_array, variable, strings, location)?;
                Ok(scale_by_unit(variable, *unit))
            }
            ReadSize::BinaryOperator {
                left,
                right,
                operator,
            } => {
                let left = self.lower_bit_array_read_size(bit_array, left, strings, location)?;
                let right = self.lower_bit_array_read_size(bit_array, right, strings, location)?;
                Ok(self.lower_int_operator(*operator, &left, &right))
            }
            ReadSize::RemainingBits | ReadSize::RemainingBytes => Err(self.refuse(
                location,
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
        bit_array: &Variable,
        usage: &VariableUsage,
        strings: &CaseStrings<'_>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        match usage {
            VariableUsage::PatternSegment(_, read_action) => {
                self.lower_bit_array_read(bit_array, read_action, strings, location)
            }
            VariableUsage::OutsideVariable(name) => Ok(local_name(name)),
        }
    }

    fn lower_int_operator(&mut self, operator: IntOperator, left: &str, right: &str) -> String {
        match operator {
            IntOperator::Add => format!("(({left}) + ({right}))"),
            IntOperator::Subtract => format!("(({left}) - ({right}))"),
            IntOperator::Multiply => format!("(({left}) * ({right}))"),
            IntOperator::Divide => {
                self.runtime_binary_call(RuntimeFunction::DivideInt, left, right)
            }
            IntOperator::Remainder => {
                self.runtime_binary_call(RuntimeFunction::RemainderInt, left, right)
            }
        }
    }
}

fn is_representable_in_bits(value: i128, size_bits: u32, signed: bool) -> bool {
    if size_bits == 0 {
        return value == 0;
    }
    if signed {
        if size_bits >= 128 {
            return true;
        }
        let limit = 1_i128 << (size_bits - 1);
        return value >= -limit && value < limit;
    }
    if value < 0 {
        return false;
    }
    if size_bits >= 127 {
        return true;
    }
    let limit = 1_i128 << size_bits;
    value < limit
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
    i64::try_from(&offset.constant).ok()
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
    match size {
        ReadSize::ConstantBits(value) => i64::try_from(value).ok(),
        ReadSize::VariableBits { .. }
        | ReadSize::BinaryOperator { .. }
        | ReadSize::RemainingBits
        | ReadSize::RemainingBytes => None,
    }
}

fn read_size_constant_u32(size: &ReadSize) -> Option<u32> {
    let bits = read_size_constant_i64(size)?;
    u32::try_from(bits).ok()
}
