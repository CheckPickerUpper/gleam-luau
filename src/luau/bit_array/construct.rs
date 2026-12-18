use std::sync::Arc;

use ecow::EcoString;
use gleam_core::{
    ast::{
        BitArraySegment, Constant, Endianness, TypedConstant, TypedConstantBitArraySegment,
        TypedExpr, TypedExprBitArraySegment,
    },
    exhaustiveness::StringEncoding,
    strings::convert_string_escape_chars,
    type_::Type,
};
use src_span::SrcSpan;

use super::{
    COMPILE_TIME_INT_MAX_BITS, endianness_luau_flag, int_to_bytes, quote_bytes, scale_by_unit,
};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{
        lower::{
            ModuleEmitter, expression::lower_integer_literal,
            expression_order::bit_array_enclosing_registers,
        },
        shared_runtime::RuntimeFunction,
    },
};

#[derive(Clone, Copy)]
enum SegmentKind {
    BitArray,
    Int,
    Float,
    UtfString(StringEncoding),
    UtfCodepoint(StringEncoding),
}

enum LoweredSegment {
    Empty,
    ConstantBytes(Vec<u8>),
    Dynamic(String),
}

enum SegmentSize {
    Default,
    Constant { bits: i128, source: String },
    Dynamic(String),
}

enum PlannedExprSize {
    Default,
    Constant(SegmentSize),
    Dynamic { unit: u8 },
}

enum PlannedExprSegment {
    Folded(LoweredSegment),
    Dynamic {
        kind: SegmentKind,
        size: PlannedExprSize,
        endianness: Endianness,
        location: SrcSpan,
    },
}

struct DynamicSegment<'a> {
    kind: SegmentKind,
    value: &'a str,
    size: &'a SegmentSize,
    endianness: Endianness,
}

#[derive(Clone, Copy)]
enum FoldableLiteral<'a> {
    Int {
        value: Option<i128>,
        size_bits: Option<i128>,
    },
    Utf8String(&'a EcoString),
    NotFoldable,
}

#[derive(Clone, Copy)]
struct IntSegmentLiteral {
    value: i128,
    size_bits: i128,
    endianness: Endianness,
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(in crate::luau) fn lower_bit_array_expression(
        &mut self,
        segments: &'module [TypedExprBitArraySegment],
    ) -> Result<String, CompileModuleError> {
        let mut planned = Vec::with_capacity(segments.len());
        let mut expr_refs = Vec::with_capacity(segments.len());
        for segment in segments {
            planned.push(self.plan_expr_segment(segment, &mut expr_refs)?);
        }
        self.runtime_functions.insert(RuntimeFunction::BitArray);
        let enclosing_registers = bit_array_enclosing_registers(segments.len());
        let lowered_exprs = self.lower_ordered_expressions(&expr_refs, enclosing_registers)?;
        let lowered = self.finish_planned_expr_segments(planned, expr_refs.len(), lowered_exprs)?;
        Ok(render_bit_array_segments(lowered))
    }

    pub(in crate::luau) fn lower_bit_array_constant(
        &mut self,
        segments: &'module [TypedConstantBitArraySegment],
        mut lower_child: impl FnMut(
            &mut Self,
            &'module TypedConstant,
        ) -> Result<String, CompileModuleError>,
    ) -> Result<String, CompileModuleError> {
        self.runtime_functions.insert(RuntimeFunction::BitArray);
        let lowered = segments
            .iter()
            .map(|segment| self.lower_constant_segment(segment, &mut lower_child))
            .collect::<Result<Vec<_>, _>>()?;
        Ok(render_bit_array_segments(lowered))
    }

    fn plan_expr_segment(
        &self,
        segment: &'module TypedExprBitArraySegment,
        expr_refs: &mut Vec<&'module TypedExpr>,
    ) -> Result<PlannedExprSegment, CompileModuleError> {
        let Some(kind) = classify_segment(segment) else {
            return Err(self.refuse(
                segment.location,
                LuauRefusal::BitArray {
                    segment_type: format!("{:?}", segment.type_),
                },
            ));
        };
        let endianness = segment.endianness();
        let unit = segment.unit();

        if let Some(folded) =
            try_fold_segment(kind, expr_foldable_literal(segment, unit), endianness)
        {
            return Ok(PlannedExprSegment::Folded(folded));
        }

        // Evaluate value before any dynamic size expression to preserve left-to-right order.
        expr_refs.push(segment.value.as_ref());
        let size = match segment.size() {
            None => PlannedExprSize::Default,
            Some(TypedExpr::Int {
                int_value,
                value: spelling,
                location,
                type_: _,
            }) => {
                let constant = constant_segment_size(int_value, spelling, unit)
                    .map_err(|reason| self.refuse(*location, reason))?;
                PlannedExprSize::Constant(constant)
            }
            Some(size_expr) => {
                expr_refs.push(size_expr);
                PlannedExprSize::Dynamic { unit }
            }
        };
        Ok(PlannedExprSegment::Dynamic {
            kind,
            size,
            endianness,
            location: segment.location,
        })
    }

    fn finish_planned_expr_segments(
        &self,
        planned: Vec<PlannedExprSegment>,
        expected_count: usize,
        lowered_exprs: Vec<String>,
    ) -> Result<Vec<LoweredSegment>, CompileModuleError> {
        let actual_count = lowered_exprs.len();
        let mut expr_iter = lowered_exprs.into_iter();
        let mut lowered = Vec::with_capacity(planned.len());
        for segment in planned {
            match segment {
                PlannedExprSegment::Folded(folded) => lowered.push(folded),
                PlannedExprSegment::Dynamic {
                    kind,
                    size,
                    endianness,
                    location,
                } => {
                    let Some(value) = expr_iter.next() else {
                        return Err(self.refuse(
                            location,
                            LuauRefusal::UnexpectedOperandCount {
                                expected: expected_count,
                                actual: actual_count,
                            },
                        ));
                    };
                    let size = match size {
                        PlannedExprSize::Default => SegmentSize::Default,
                        PlannedExprSize::Constant(constant) => constant,
                        PlannedExprSize::Dynamic { unit } => {
                            let Some(lowered_size) = expr_iter.next() else {
                                return Err(self.refuse(
                                    location,
                                    LuauRefusal::UnexpectedOperandCount {
                                        expected: expected_count,
                                        actual: actual_count,
                                    },
                                ));
                            };
                            SegmentSize::Dynamic(scale_by_unit(lowered_size, unit))
                        }
                    };
                    lowered.push(LoweredSegment::Dynamic(render_dynamic_segment(
                        &DynamicSegment {
                            kind,
                            value: &value,
                            size: &size,
                            endianness,
                        },
                    )));
                }
            }
        }
        Ok(lowered)
    }

    fn lower_constant_segment(
        &mut self,
        segment: &'module TypedConstantBitArraySegment,
        lower_child: &mut impl FnMut(
            &mut Self,
            &'module TypedConstant,
        ) -> Result<String, CompileModuleError>,
    ) -> Result<LoweredSegment, CompileModuleError> {
        let Some(kind) = classify_segment(segment) else {
            return Err(self.refuse(
                segment.location,
                LuauRefusal::BitArray {
                    segment_type: format!("{:?}", segment.type_),
                },
            ));
        };
        let endianness = segment.endianness();
        let unit = segment.unit();

        if let Some(folded) =
            try_fold_segment(kind, constant_foldable_literal(segment, unit), endianness)
        {
            return Ok(folded);
        }

        let value = lower_child(self, &segment.value)?;
        let size = match segment.size() {
            None => SegmentSize::Default,
            Some(Constant::Int {
                int_value,
                value: spelling,
                location,
            }) => constant_segment_size(int_value, spelling, unit)
                .map_err(|reason| self.refuse(*location, reason))?,
            Some(size_const) => {
                let lowered = lower_child(self, size_const)?;
                SegmentSize::Dynamic(scale_by_unit(lowered, unit))
            }
        };
        Ok(LoweredSegment::Dynamic(render_dynamic_segment(
            &DynamicSegment {
                kind,
                value: &value,
                size: &size,
                endianness,
            },
        )))
    }
}

fn string_segment_encoding<Value>(segment: &BitArraySegment<Value, Arc<Type>>) -> StringEncoding {
    if segment.has_utf16_option() {
        return StringEncoding::Utf16;
    }
    if segment.has_utf32_option() {
        return StringEncoding::Utf32;
    }
    StringEncoding::Utf8
}

fn codepoint_segment_encoding<Value>(
    segment: &BitArraySegment<Value, Arc<Type>>,
) -> StringEncoding {
    if segment.has_utf16_codepoint_option() {
        return StringEncoding::Utf16;
    }
    if segment.has_utf32_codepoint_option() {
        return StringEncoding::Utf32;
    }
    StringEncoding::Utf8
}

fn classify_segment<Value>(segment: &BitArraySegment<Value, Arc<Type>>) -> Option<SegmentKind> {
    if segment.type_.is_int() {
        return Some(SegmentKind::Int);
    }
    if segment.type_.is_float() {
        return Some(SegmentKind::Float);
    }
    if segment.type_.is_bit_array() {
        return Some(SegmentKind::BitArray);
    }
    if segment.type_.is_string() {
        return Some(SegmentKind::UtfString(string_segment_encoding(segment)));
    }
    if segment.type_.is_utf_codepoint() {
        return Some(SegmentKind::UtfCodepoint(codepoint_segment_encoding(
            segment,
        )));
    }
    None
}

fn expr_foldable_literal(segment: &TypedExprBitArraySegment, unit: u8) -> FoldableLiteral<'_> {
    if let TypedExpr::Int { int_value, .. } = segment.value.as_ref() {
        let size_bits = expr_constant_size_bits(segment, unit);
        let Ok(value) = i128::try_from(int_value) else {
            return FoldableLiteral::Int {
                value: None,
                size_bits,
            };
        };
        return FoldableLiteral::Int {
            value: Some(value),
            size_bits,
        };
    }
    if let TypedExpr::String { value, .. } = segment.value.as_ref() {
        return FoldableLiteral::Utf8String(value);
    }
    FoldableLiteral::NotFoldable
}

fn constant_foldable_literal(
    segment: &TypedConstantBitArraySegment,
    unit: u8,
) -> FoldableLiteral<'_> {
    if let Constant::Int { int_value, .. } = segment.value.as_ref() {
        let size_bits = constant_constant_size_bits(segment, unit);
        let Ok(value) = i128::try_from(int_value) else {
            return FoldableLiteral::Int {
                value: None,
                size_bits,
            };
        };
        return FoldableLiteral::Int {
            value: Some(value),
            size_bits,
        };
    }
    if let Constant::String { value, .. } = segment.value.as_ref() {
        return FoldableLiteral::Utf8String(value);
    }
    FoldableLiteral::NotFoldable
}

fn try_fold_segment(
    kind: SegmentKind,
    literal: FoldableLiteral<'_>,
    endianness: Endianness,
) -> Option<LoweredSegment> {
    match kind {
        SegmentKind::Int => match literal {
            FoldableLiteral::Int {
                size_bits: Some(size_bits),
                ..
            } if size_bits <= 0 => Some(LoweredSegment::Empty),
            FoldableLiteral::Int {
                value: Some(value),
                size_bits: Some(size_bits),
            } => try_fold_int_value(IntSegmentLiteral {
                value,
                size_bits,
                endianness,
            }),
            FoldableLiteral::Int { .. }
            | FoldableLiteral::Utf8String(_)
            | FoldableLiteral::NotFoldable => None,
        },
        SegmentKind::UtfString(StringEncoding::Utf8) => match literal {
            FoldableLiteral::Utf8String(value) => Some(LoweredSegment::ConstantBytes(
                convert_string_escape_chars(value).as_bytes().to_vec(),
            )),
            FoldableLiteral::Int { .. } | FoldableLiteral::NotFoldable => None,
        },
        SegmentKind::BitArray
        | SegmentKind::Float
        | SegmentKind::UtfString(StringEncoding::Utf16 | StringEncoding::Utf32)
        | SegmentKind::UtfCodepoint(_) => None,
    }
}

fn expr_constant_size_bits(segment: &TypedExprBitArraySegment, unit: u8) -> Option<i128> {
    let Some(size) = segment.size() else {
        return Some(8);
    };
    if let TypedExpr::Int { int_value, .. } = size {
        let Ok(raw) = i64::try_from(int_value) else {
            return None;
        };
        return Some(i128::from(raw) * i128::from(unit));
    }
    None
}

fn constant_constant_size_bits(segment: &TypedConstantBitArraySegment, unit: u8) -> Option<i128> {
    let Some(size) = segment.size() else {
        return Some(8);
    };
    if let Constant::Int { int_value, .. } = size {
        let Ok(raw) = i64::try_from(int_value) else {
            return None;
        };
        return Some(i128::from(raw) * i128::from(unit));
    }
    None
}

fn try_fold_int_value(literal: IntSegmentLiteral) -> Option<LoweredSegment> {
    if literal.size_bits <= 0 {
        return Some(LoweredSegment::Empty);
    }
    let Ok(size_u32) = u32::try_from(literal.size_bits) else {
        return None;
    };
    if size_u32 > COMPILE_TIME_INT_MAX_BITS || !size_u32.is_multiple_of(8) {
        return None;
    }
    let bytes = int_to_bytes(literal.value, size_u32, literal.endianness)?;
    Some(LoweredSegment::ConstantBytes(bytes))
}

fn constant_segment_size(
    int_value: impl TryInto<i64>,
    spelling: &str,
    unit: u8,
) -> Result<SegmentSize, LuauRefusal> {
    let Ok(raw) = int_value.try_into() else {
        return Err(LuauRefusal::IntegerOutsideSafeRange {
            literal: spelling.to_owned(),
        });
    };
    let bits = i128::from(raw) * i128::from(unit);
    let source = lower_integer_literal(bits, &bits.to_string())?;
    Ok(SegmentSize::Constant { bits, source })
}

fn render_dynamic_segment(segment: &DynamicSegment<'_>) -> String {
    let is_big = endianness_luau_flag(segment.endianness);
    let value = segment.value;
    match segment.kind {
        SegmentKind::BitArray => match segment.size {
            SegmentSize::Default => value.to_owned(),
            SegmentSize::Constant { source, .. } | SegmentSize::Dynamic(source) => {
                format!("gleam_bit_array_slice({value}, 0, {source})")
            }
        },
        SegmentKind::Int => match segment.size {
            SegmentSize::Default | SegmentSize::Constant { bits: 8, .. } => value.to_owned(),
            SegmentSize::Constant { source, .. } | SegmentSize::Dynamic(source) => {
                format!("gleam_bit_array_sized_int({value}, {source}, {is_big})")
            }
        },
        SegmentKind::Float => {
            let size = match segment.size {
                SegmentSize::Default => "64",
                SegmentSize::Constant { source, .. } | SegmentSize::Dynamic(source) => source,
            };
            format!("gleam_bit_array_sized_float({value}, {size}, {is_big})")
        }
        SegmentKind::UtfString(StringEncoding::Utf8) => value.to_owned(),
        SegmentKind::UtfString(StringEncoding::Utf16) => {
            format!("gleam_bit_array_string_utf16({value}, {is_big})")
        }
        SegmentKind::UtfString(StringEncoding::Utf32) => {
            format!("gleam_bit_array_string_utf32({value}, {is_big})")
        }
        SegmentKind::UtfCodepoint(StringEncoding::Utf8) => {
            format!("gleam_bit_array_codepoint_utf8({value})")
        }
        SegmentKind::UtfCodepoint(StringEncoding::Utf16) => {
            format!("gleam_bit_array_codepoint_utf16({value}, {is_big})")
        }
        SegmentKind::UtfCodepoint(StringEncoding::Utf32) => {
            format!("gleam_bit_array_codepoint_utf32({value}, {is_big})")
        }
    }
}

fn render_bit_array_segments(segments: Vec<LoweredSegment>) -> String {
    let mut rendered = Vec::new();
    let mut pending_bytes = Vec::new();
    let mut has_dynamic = false;

    for segment in segments {
        match segment {
            LoweredSegment::Empty => {}
            LoweredSegment::ConstantBytes(mut bytes) => pending_bytes.append(&mut bytes),
            LoweredSegment::Dynamic(source) => {
                has_dynamic = true;
                if !pending_bytes.is_empty() {
                    rendered.push(quote_bytes(&pending_bytes));
                    pending_bytes.clear();
                }
                rendered.push(source);
            }
        }
    }

    if !has_dynamic {
        if pending_bytes.is_empty() {
            return "gleam_bit_array_empty".to_owned();
        }
        return format!(
            "gleam_bit_array_from_bytes({})",
            quote_bytes(&pending_bytes)
        );
    }

    if !pending_bytes.is_empty() {
        rendered.push(quote_bytes(&pending_bytes));
    }
    format!(
        "gleam_bit_array_concat_segments({{ {} }})",
        rendered.join(", ")
    )
}
