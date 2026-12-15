use gleam_core::{
    ast::{BinOp, Constant, TypedConstant},
    strings::convert_string_escape_chars,
    type_::ValueConstructorVariant,
};

use super::lower_expression::{lower_integer_literal, render_float_literal};
use super::variant_representation::{
    VariantConstructor, native_variant, render_constructor, render_variant_value,
};
use super::{
    EMPTY_LIST, MemberKind, ModuleEmitter, lower_list, quote_string, render_tuple_literal,
};
use crate::{CompileModuleError, LuauRefusal};

pub(super) enum ConstantValue {
    Inline(String),
    Initializer(String),
}

impl ConstantValue {
    pub(super) fn into_source(self) -> String {
        match self {
            Self::Inline(source) | Self::Initializer(source) => source,
        }
    }
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) fn lower_constant(
        &mut self,
        constant: &'module TypedConstant,
    ) -> Result<ConstantValue, CompileModuleError> {
        match constant {
            Constant::Int {
                int_value,
                value,
                location,
            } => lower_integer_literal(int_value, value)
                .map(ConstantValue::Inline)
                .map_err(|reason| self.refuse(*location, reason)),
            Constant::Float { float_value, .. } => Ok(ConstantValue::Inline(render_float_literal(
                float_value.value(),
            ))),
            Constant::String { value, .. } => Ok(ConstantValue::Inline(quote_string(
                &convert_string_escape_chars(value),
            ))),
            Constant::Var {
                constructor: Some(constructor),
                ..
            } => {
                let reference = match &constructor.variant {
                    ValueConstructorVariant::ModuleConstant { module, name, .. } => {
                        self.member_reference(module, name, MemberKind::Constant)
                    }
                    ValueConstructorVariant::ModuleFn { module, name, .. } => {
                        self.member_reference(module, name, MemberKind::Function)
                    }
                    ValueConstructorVariant::LocalVariable { .. }
                    | ValueConstructorVariant::Record { .. } => {
                        return Err(self.refuse_constant(constant));
                    }
                };
                Ok(ConstantValue::Inline(reference))
            }
            Constant::Tuple { elements, .. } => {
                let values = self.lower_constant_fields(elements)?;
                Ok(ConstantValue::Initializer(render_tuple_literal(&values)))
            }
            Constant::List { elements, tail, .. } if elements.is_empty() => match tail {
                Some(tail) => self.lower_constant(tail),
                None => Ok(ConstantValue::Inline(EMPTY_LIST.to_owned())),
            },
            Constant::List { elements, tail, .. } => {
                let list = lower_list(elements, tail.as_deref(), |value| {
                    self.lower_constant(value).map(ConstantValue::into_source)
                })?;
                Ok(ConstantValue::Initializer(list))
            }
            Constant::Record { type_, name, .. }
                if let Some(value) = native_variant(type_, name) =>
            {
                Ok(ConstantValue::Inline(value.to_owned()))
            }
            Constant::Record {
                type_,
                name,
                arguments,
                record_constructor: Some(constructor),
                ..
            } if let ValueConstructorVariant::Record {
                variant_index,
                arity,
                ..
            } = &constructor.variant =>
            {
                let source = match arguments {
                    Some(arguments) => {
                        let fields =
                            self.lower_constant_fields(arguments.iter().map(|arg| &arg.value))?;
                        render_variant_value(*variant_index, &fields)
                    }
                    None => render_constructor(VariantConstructor {
                        type_,
                        name,
                        index: *variant_index,
                        arity: *arity,
                    }),
                };
                Ok(ConstantValue::Initializer(source))
            }
            Constant::BinaryOperator {
                operator: BinOp::Concatenate,
                left,
                right,
                ..
            } => {
                let left = self.lower_constant(left)?.into_source();
                let right = self.lower_constant(right)?.into_source();
                Ok(ConstantValue::Initializer(format!("({left} .. {right})")))
            }
            Constant::BitArray { segments, .. } => self
                .lower_bit_array_constant(segments)
                .map(ConstantValue::Initializer),
            Constant::Record { .. }
            | Constant::RecordUpdate { .. }
            | Constant::Var { .. }
            | Constant::BinaryOperator { .. }
            | Constant::Invalid { .. }
            | Constant::Todo { .. } => Err(self.refuse_constant(constant)),
        }
    }

    fn lower_constant_fields(
        &mut self,
        fields: impl IntoIterator<Item = &'module TypedConstant>,
    ) -> Result<String, CompileModuleError> {
        let fields = fields
            .into_iter()
            .map(|field| self.lower_constant(field).map(ConstantValue::into_source))
            .collect::<Result<Vec<_>, _>>()?;
        Ok(fields.join(", "))
    }

    fn refuse_constant(&self, constant: &TypedConstant) -> CompileModuleError {
        self.refuse(
            constant.location(),
            LuauRefusal::Constant {
                constant: Box::new(constant.clone()),
            },
        )
    }
}
