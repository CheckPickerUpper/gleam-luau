use std::sync::Arc;

use gleam_core::ast::{BinOp, CallArg, TypedArg, TypedExpr, TypedStatement};
use gleam_core::strings::convert_string_escape_chars;
use gleam_core::type_::{ModuleValueConstructor, Type, ValueConstructor, ValueConstructorVariant};
use src_span::SrcSpan;

use super::equality::{EqualityOperator, has_scalar_equality};
use super::lower_diagnostics::{RuntimeFailure, render_type_shape};
use super::stdlib_runtime::{StdlibFunctionTarget, is_stdlib_string_inspect};
use super::variant_representation::{
    VariantConstructor, native_variant, render_constructor, render_variant_value,
};
use super::{
    MemberKind, ModuleEmitter, RuntimeFunction, ValueDestination, local_name, lower_list,
    lower_parameters, quote_string, render_function_literal, render_positional_field,
    render_single_value_call, render_tuple_literal,
};
use crate::{CompileModuleError, LuauRefusal};

const MAX_SAFE_LUAU_INTEGER: u64 = 9_007_199_254_740_991;

#[derive(Clone, Copy)]
pub(super) enum LuauBinaryOperator {
    Infix(&'static str),
    RuntimeCall(RuntimeFunction),
    Equality(EqualityOperator),
}

#[derive(Clone, Copy)]
struct BinaryOperands<'module> {
    left: &'module TypedExpr,
    right: &'module TypedExpr,
}

pub(super) fn classify_binary_operator(
    operator: BinOp,
    operand_type: impl FnOnce() -> Arc<Type>,
) -> LuauBinaryOperator {
    match operator {
        BinOp::Concatenate => LuauBinaryOperator::Infix(".."),
        BinOp::AddInt | BinOp::AddFloat => LuauBinaryOperator::Infix("+"),
        BinOp::SubInt | BinOp::SubFloat => LuauBinaryOperator::Infix("-"),
        BinOp::MultInt | BinOp::MultFloat => LuauBinaryOperator::Infix("*"),
        BinOp::LtInt | BinOp::LtFloat => LuauBinaryOperator::Infix("<"),
        BinOp::LtEqInt | BinOp::LtEqFloat => LuauBinaryOperator::Infix("<="),
        BinOp::GtInt | BinOp::GtFloat => LuauBinaryOperator::Infix(">"),
        BinOp::GtEqInt | BinOp::GtEqFloat => LuauBinaryOperator::Infix(">="),
        BinOp::DivFloat => LuauBinaryOperator::RuntimeCall(RuntimeFunction::DivideFloat),
        BinOp::DivInt => LuauBinaryOperator::RuntimeCall(RuntimeFunction::DivideInt),
        BinOp::RemainderInt => LuauBinaryOperator::RuntimeCall(RuntimeFunction::RemainderInt),
        BinOp::And => LuauBinaryOperator::Infix("and"),
        BinOp::Or => LuauBinaryOperator::Infix("or"),
        BinOp::Eq => classify_equality(EqualityOperator::Equal, &operand_type()),
        BinOp::NotEq => classify_equality(EqualityOperator::NotEqual, &operand_type()),
    }
}

fn classify_equality(operator: EqualityOperator, operand_type: &Type) -> LuauBinaryOperator {
    if has_scalar_equality(operand_type) {
        return LuauBinaryOperator::Infix(operator.token());
    }
    LuauBinaryOperator::Equality(operator)
}

pub(super) fn lower_integer_literal(
    checked_value: impl TryInto<i64>,
    spelling: &str,
) -> Result<String, LuauRefusal> {
    let value = match checked_value.try_into() {
        Ok(value) if value.unsigned_abs() <= MAX_SAFE_LUAU_INTEGER => value,
        Ok(_) | Err(_) => {
            return Err(LuauRefusal::IntegerOutsideSafeRange {
                literal: spelling.to_owned(),
            });
        }
    };
    // JavaScript Gleam preserves the sign of zero literals.
    if value == 0 && spelling.starts_with('-') {
        return Ok("-0.0".to_owned());
    }
    Ok(value.to_string())
}

pub(super) fn render_float_literal(value: f64) -> String {
    format!("{value:e}")
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) fn lower_expression(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        let location = expression.location();
        match expression {
            TypedExpr::Int {
                value, int_value, ..
            } => lower_integer_literal(int_value, value)
                .map_err(|reason| self.refuse(location, reason)),
            TypedExpr::Float { float_value, .. } => Ok(render_float_literal(float_value.value())),
            TypedExpr::String { value, .. } => {
                Ok(quote_string(&convert_string_escape_chars(value)))
            }
            TypedExpr::Var {
                constructor, name, ..
            } => Ok(self.lower_variable(name, constructor)),
            TypedExpr::Call { fun, arguments, .. } => {
                self.lower_call(fun, arguments, location, expression.type_())
            }
            TypedExpr::BinOp {
                operator,
                left,
                right,
                ..
            } => self.lower_binary_expression(*operator, BinaryOperands { left, right }),
            TypedExpr::NegateBool { value, .. } => self
                .lower_expression(value)
                .map(|operand| format!("(not {operand})")),
            TypedExpr::NegateInt { value, .. } => self
                .lower_expression(value)
                .map(|operand| format!("(-({operand}))")),
            TypedExpr::Case {
                subjects,
                clauses,
                compiled_case,
                ..
            } => self.lower_case_expression(subjects, clauses, compiled_case, location),
            TypedExpr::Block { .. } | TypedExpr::Pipeline { .. } => {
                self.lower_block_or_pipeline_expression(expression)
            }
            TypedExpr::Fn {
                arguments, body, ..
            } => self.lower_anonymous_function(arguments, body.as_slice(), location),
            TypedExpr::List { elements, tail, .. } => {
                lower_list(elements, tail.as_deref(), |value| {
                    self.lower_expression(value)
                })
            }
            TypedExpr::Tuple { elements, .. } => {
                let values = self.lower_expression_list(elements)?;
                Ok(render_tuple_literal(&values))
            }
            TypedExpr::RecordAccess { record, index, .. }
            | TypedExpr::PositionalAccess { record, index, .. }
            | TypedExpr::TupleIndex {
                tuple: record,
                index,
                ..
            } => {
                let value = self.lower_expression(record)?;
                Ok(render_positional_field(&value, *index))
            }
            TypedExpr::RecordUpdate {
                updated_record,
                updated_record_assigned_name,
                constructor,
                arguments,
                ..
            } => self.lower_record_update(
                updated_record,
                updated_record_assigned_name.as_deref(),
                constructor,
                arguments,
            ),
            TypedExpr::ModuleSelect {
                constructor,
                module_name,
                label,
                ..
            } => Ok(self.lower_module_member(module_name, label, constructor)),
            TypedExpr::Todo { message, .. } => {
                self.lower_runtime_failure(RuntimeFailure::Todo, message.as_deref(), location)
            }
            TypedExpr::Panic { message, .. } => {
                self.lower_runtime_failure(RuntimeFailure::Panic, message.as_deref(), location)
            }
            TypedExpr::Echo {
                expression,
                message,
                type_,
                ..
            } => self.lower_echo_expression(
                expression.as_deref(),
                message.as_deref(),
                type_.clone(),
                location,
            ),
            TypedExpr::BitArray { segments, .. } => self.lower_bit_array_expression(segments),
            TypedExpr::Invalid { .. } => Err(self.refuse(location, LuauRefusal::InvalidExpression)),
        }
    }

    pub(super) fn lower_inline_case_value(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<Option<String>, CompileModuleError> {
        if let TypedExpr::Var {
            constructor, name, ..
        } = expression
        {
            return Ok(match &constructor.variant {
                ValueConstructorVariant::LocalVariable { .. } => Some(local_name(name)),
                ValueConstructorVariant::Record { name, .. } => {
                    native_variant(&constructor.type_, name).map(str::to_owned)
                }
                ValueConstructorVariant::ModuleFn { .. }
                | ValueConstructorVariant::ModuleConstant { .. } => None,
            });
        }
        if matches!(
            expression,
            TypedExpr::Int { .. } | TypedExpr::Float { .. } | TypedExpr::String { .. }
        ) {
            return self.lower_expression(expression).map(Some);
        }
        Ok(None)
    }

    fn lower_anonymous_function(
        &mut self,
        arguments: &'module [TypedArg],
        body: &'module [TypedStatement],
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let lowered_body = self.lower_function_scope(arguments.len(), |emitter| {
            emitter.lower_statements(body, location, ValueDestination::Return)
        })?;
        Ok(render_function_literal(
            &lower_parameters(arguments),
            &lowered_body,
        ))
    }

    fn lower_block_or_pipeline_expression(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        let body = self.lower_function_scope(0, |emitter| {
            emitter.lower_value_statement(expression, ValueDestination::Return)
        })?;
        let function = render_function_literal("", &body);
        Ok(render_single_value_call(&function, ""))
    }

    fn lower_call(
        &mut self,
        function: &'module TypedExpr,
        arguments: &'module [CallArg<TypedExpr>],
        location: SrcSpan,
        return_type: Arc<Type>,
    ) -> Result<String, CompileModuleError> {
        if let [argument] = arguments
            && let Some((module, function_name)) = function.module_function_name()
            && let Some(package) = self.module_package(module)
            && is_stdlib_string_inspect(StdlibFunctionTarget {
                package,
                module,
                function: function_name,
            })
        {
            let callee = self.lower_expression(function)?;
            let value = self.lower_expression(&argument.value)?;
            let shape = render_type_shape(argument.value.type_(), self.source);
            return Ok(render_single_value_call(
                &callee,
                &format!("{value}, {shape}"),
            ));
        }
        if let Some(variant_index) =
            direct_record_constructor(function, return_type.as_ref(), arguments.len())
        {
            let fields = self.lower_call_arguments(arguments)?;
            return Ok(render_variant_value(variant_index, &fields));
        }
        if let Some(inlined) =
            self.try_lower_intrinsic_call(function, arguments, location, return_type)?
        {
            return Ok(inlined);
        }
        let function = self.lower_expression(function)?;
        let arguments = self.lower_call_arguments(arguments)?;
        Ok(render_single_value_call(&function, &arguments))
    }

    fn module_package(&self, module: &str) -> Option<&str> {
        if module == self.source.module.name.as_str() {
            return Some(self.source.module.ast.type_info.package.as_str());
        }
        self.source
            .checked
            .module_interfaces
            .get(module)
            .map(|interface| interface.package.as_str())
    }

    fn lower_record_update(
        &mut self,
        record: &'module TypedExpr,
        assigned_name: Option<&str>,
        constructor: &'module TypedExpr,
        arguments: &'module [CallArg<TypedExpr>],
    ) -> Result<String, CompileModuleError> {
        let return_type = record.type_();
        let Some(name) = assigned_name else {
            return self.lower_call(constructor, arguments, constructor.location(), return_type);
        };
        let record = self.lower_expression(record)?;
        let call = self.lower_call(constructor, arguments, constructor.location(), return_type)?;
        let update = render_function_literal(&local_name(name), &format!("return {call}"));
        Ok(render_single_value_call(&update, &record))
    }

    fn lower_binary_expression(
        &mut self,
        operator: BinOp,
        operands: BinaryOperands<'module>,
    ) -> Result<String, CompileModuleError> {
        let operator = classify_binary_operator(operator, || operands.left.type_());
        let left = self.lower_expression(operands.left)?;
        let right = self.lower_expression(operands.right)?;
        Ok(self.render_binary_operator(operator, &left, &right))
    }

    pub(super) fn render_binary_operator(
        &mut self,
        operator: LuauBinaryOperator,
        left: &str,
        right: &str,
    ) -> String {
        match operator {
            LuauBinaryOperator::Infix(token) => format!("({left} {token} {right})"),
            LuauBinaryOperator::RuntimeCall(function) => {
                self.runtime_binary_call(function, left, right)
            }
            LuauBinaryOperator::Equality(operator) => operator
                .render_comparison(self.runtime_binary_call(RuntimeFunction::Equal, left, right)),
        }
    }

    pub(super) fn runtime_binary_call(
        &mut self,
        function: RuntimeFunction,
        left: &str,
        right: &str,
    ) -> String {
        self.runtime_functions.insert(function);
        render_single_value_call(function.name(), &format!("{left}, {right}"))
    }

    pub(super) fn lower_call_arguments(
        &mut self,
        arguments: &'module [CallArg<TypedExpr>],
    ) -> Result<String, CompileModuleError> {
        self.lower_expression_list(arguments.iter().map(|argument| &argument.value))
    }

    pub(super) fn lower_expression_list(
        &mut self,
        expressions: impl IntoIterator<Item = &'module TypedExpr>,
    ) -> Result<String, CompileModuleError> {
        let values = expressions
            .into_iter()
            .map(|expression| self.lower_expression(expression))
            .collect::<Result<Vec<_>, _>>()?;
        Ok(values.join(", "))
    }

    fn lower_variable(&mut self, name: &str, constructor: &'module ValueConstructor) -> String {
        match &constructor.variant {
            ValueConstructorVariant::LocalVariable { .. } => local_name(name),
            ValueConstructorVariant::ModuleFn { module, name, .. } => {
                self.member_reference(module, name, MemberKind::Function)
            }
            ValueConstructorVariant::ModuleConstant { module, name, .. } => {
                self.member_reference(module, name, MemberKind::Constant)
            }
            ValueConstructorVariant::Record {
                name,
                variant_index,
                arity,
                ..
            } => render_constructor(VariantConstructor {
                type_: &constructor.type_,
                name,
                index: *variant_index,
                arity: *arity,
            }),
        }
    }

    fn lower_module_member(
        &mut self,
        selected_module: &'module str,
        selected_name: &'module str,
        constructor: &'module ModuleValueConstructor,
    ) -> String {
        match constructor {
            ModuleValueConstructor::Fn { module, name, .. } => {
                self.member_reference(module, name, MemberKind::Function)
            }
            ModuleValueConstructor::Record {
                name,
                variant_index,
                arity,
                type_,
                ..
            } => render_constructor(VariantConstructor {
                type_,
                name,
                index: *variant_index,
                arity: *arity,
            }),
            ModuleValueConstructor::Constant { .. } => {
                self.member_reference(selected_module, selected_name, MemberKind::Constant)
            }
        }
    }
}

fn direct_record_constructor(
    function: &TypedExpr,
    return_type: &Type,
    argument_count: usize,
) -> Option<u16> {
    let (type_, name, variant_index, arity) = record_constructor_target(function)?;
    if argument_count != usize::from(arity) {
        return None;
    }
    match (
        native_variant(type_, name),
        native_variant(return_type, name),
    ) {
        (None, None) => Some(variant_index),
        (Some(_), Some(_) | None) | (None, Some(_)) => None,
    }
}

fn record_constructor_target(function: &TypedExpr) -> Option<(&Type, &str, u16, u16)> {
    if let TypedExpr::Var {
        constructor:
            ValueConstructor {
                type_,
                variant:
                    ValueConstructorVariant::Record {
                        name,
                        variant_index,
                        arity,
                        ..
                    },
                ..
            },
        ..
    } = function
    {
        return Some((type_.as_ref(), name.as_str(), *variant_index, *arity));
    }
    if let TypedExpr::ModuleSelect {
        constructor:
            ModuleValueConstructor::Record {
                name,
                variant_index,
                arity,
                type_,
                ..
            },
        ..
    } = function
    {
        return Some((type_.as_ref(), name.as_str(), *variant_index, *arity));
    }
    None
}
