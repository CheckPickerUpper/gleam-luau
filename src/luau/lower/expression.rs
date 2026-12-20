use std::sync::Arc;

use ecow::EcoString;
use gleam_core::{
    ast::{BinOp, CallArg, TypedArg, TypedExpr, TypedStatement},
    strings::convert_string_escape_chars,
    type_::{ModuleValueConstructor, Type, ValueConstructor, ValueConstructorVariant},
};
use src_span::SrcSpan;

mod native_returns;

use super::{
    ModuleEmitter,
    diagnostics::{EchoExpression, RUNTIME_FAILURE_PANIC, RUNTIME_FAILURE_TODO},
    expression_order::{
        ExpressionDepth, child_expr_depth, list_enclosing_registers, should_break_expression,
        tuple_enclosing_registers,
    },
    lower_function_parameter_form,
    register_budget::{SAFE_REGISTER_CEILING, estimate_statement_expr_demand},
    statements::ValueDestination,
};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{
        equality::{
            EqualityOperator, equality_operator_token, has_scalar_equality,
            render_equality_comparison,
        },
        module_model::{
            FunctionParameterForm, MAX_DIRECT_CALL_ARGS, MAX_SYNTAX_DEPTH, MemberKind,
            MemberReference, module_package,
        },
        roblox_intrinsic::IntrinsicKey,
        shared_runtime::{RuntimeFunction, runtime_function_name},
        stdlib_runtime::{StdlibFunctionTarget, is_stdlib_string_inspect},
        syntax::{
            EMPTY_LIST, FunctionLiteral, INLINE_LIST_MAX_ELEMENTS, LuauCall, local_name,
            quote_string, render_function_literal, render_list_values, render_positional_field,
            render_single_value_call, render_tuple_literal,
        },
        variant_representation::{
            VariantConstructor, VariantFieldValue, constructor_field_keys, native_variant,
            native_variant_literal, pair_field_values, render_constructor,
            render_variant_field_access, render_variant_value, variant_constructor,
        },
    },
    variant_layout::VariantFieldKey,
};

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

#[derive(Clone, Copy)]
pub(in crate::luau) struct RenderedOperands<'a> {
    pub(in crate::luau) left: &'a str,
    pub(in crate::luau) right: &'a str,
}

struct SelectedModuleMember<'module> {
    module: &'module str,
    name: &'module str,
    constructor: &'module ModuleValueConstructor,
    value_type: Arc<Type>,
    location: SrcSpan,
}

#[derive(Clone, Copy)]
pub(super) struct RecordUpdateTarget<'module> {
    pub(super) updated_record: &'module TypedExpr,
    pub(super) constructor: &'module TypedExpr,
    pub(super) arguments: &'module [CallArg<TypedExpr>],
}

#[derive(Clone, Copy)]
enum CallArgumentForm {
    Direct,
    UnpackedTable,
}

const fn call_enclosing_registers(form: CallArgumentForm, argument_count: usize) -> usize {
    match form {
        CallArgumentForm::Direct => argument_count.saturating_add(3),
        CallArgumentForm::UnpackedTable => {
            if argument_count < 50 {
                return argument_count.saturating_add(5);
            }
            55
        }
    }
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
        return LuauBinaryOperator::Infix(equality_operator_token(operator));
    }
    LuauBinaryOperator::Equality(operator)
}

pub(in crate::luau) fn lower_integer_literal(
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
    if value == 0 && spelling.starts_with('-') {
        return Ok("-0.0".to_owned());
    }
    Ok(value.to_string())
}

pub(in crate::luau) fn render_float_literal(value: f64) -> String {
    format!("{value:e}")
}

fn lower_string_literal(value: &EcoString) -> String {
    quote_string(&convert_string_escape_chars(value))
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) const fn expression_depth(&self) -> ExpressionDepth {
        ExpressionDepth {
            expr: self.expr_depth,
            syntax: self.syntax_depth,
        }
    }

    pub(super) fn lower_expression(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        if should_break_expression(expression, self.expression_depth(), self.frame_budget()) {
            return self.break_deep_expression(expression);
        }
        let saved_depth = self.expr_depth;
        self.expr_depth = child_expr_depth(expression, saved_depth);
        let result = self.lower_expression_inner(expression);
        self.expr_depth = saved_depth;
        result
    }

    fn lower_expression_inner(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        let location = expression.location();
        match expression {
            TypedExpr::Int {
                value, int_value, ..
            } => self.lower_int_expression(int_value, value, location),
            TypedExpr::Float { float_value, .. } => Ok(render_float_literal(float_value.value())),
            TypedExpr::String { value, .. } => Ok(lower_string_literal(value)),
            TypedExpr::Var {
                constructor, name, ..
            } => self.lower_variable(name, constructor, expression.type_(), location),
            TypedExpr::Call { fun, arguments, .. } => {
                self.lower_call(fun, arguments, location, expression.type_())
            }
            TypedExpr::BinOp {
                operator,
                left,
                right,
                ..
            } => self.lower_binary_expression(*operator, BinaryOperands { left, right }),
            TypedExpr::NegateBool { value, .. } => self.lower_negate_bool(value),
            TypedExpr::NegateInt { value, .. } => self.lower_negate_int(value),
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
            } => self.lower_anonymous_function(expression, arguments, body.as_slice(), location),
            TypedExpr::List { elements, tail, .. } => {
                self.lower_list_expression(elements, tail.as_deref())
            }
            TypedExpr::Tuple { elements, .. } => self.lower_tuple_expression(elements),
            TypedExpr::RecordAccess { record, label, .. } => {
                self.lower_variant_field_access(record, VariantFieldKey::Labelled { label })
            }
            TypedExpr::PositionalAccess { record, index, .. } => self.lower_variant_field_access(
                record,
                VariantFieldKey::Positional {
                    position: positional_field_position(*index),
                },
            ),
            TypedExpr::TupleIndex { tuple, index, .. } => {
                self.lower_tuple_slot_access(tuple, *index)
            }
            TypedExpr::RecordUpdate {
                updated_record,
                updated_record_assigned_name,
                constructor,
                arguments,
                ..
            } => self.lower_record_update(
                expression,
                updated_record_assigned_name.as_deref(),
                RecordUpdateTarget {
                    updated_record,
                    constructor,
                    arguments,
                },
            ),
            TypedExpr::ModuleSelect {
                constructor,
                module_name,
                label,
                ..
            } => self.lower_module_member(SelectedModuleMember {
                module: module_name,
                name: label,
                constructor,
                value_type: expression.type_(),
                location,
            }),
            TypedExpr::Todo { message, .. } => self.lower_todo(message.as_deref(), location),
            TypedExpr::Panic { message, .. } => self.lower_panic(message.as_deref(), location),
            TypedExpr::Echo {
                expression,
                message,
                type_,
                ..
            } => self.lower_echo_expression(EchoExpression {
                expression: expression.as_deref(),
                message: message.as_deref(),
                type_: type_.clone(),
                location,
            }),
            TypedExpr::BitArray { segments, .. } => self.lower_bit_array_expression(segments),
            TypedExpr::Invalid { .. } => Err(self.refuse(location, LuauRefusal::InvalidExpression)),
        }
    }

    fn lower_int_expression(
        &self,
        int_value: impl TryInto<i64>,
        spelling: &str,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        lower_integer_literal(int_value, spelling).map_err(|reason| self.refuse(location, reason))
    }

    fn lower_negate_bool(
        &mut self,
        value: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        self.lower_unary_prefix_expression(value, |operand| format!("(not {operand})"))
    }

    fn lower_negate_int(
        &mut self,
        value: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        self.lower_unary_prefix_expression(value, |operand| format!("(-({operand}))"))
    }

    fn lower_todo(
        &mut self,
        message: Option<&'module TypedExpr>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        self.lower_runtime_failure(RUNTIME_FAILURE_TODO, message, location)
    }

    fn lower_panic(
        &mut self,
        message: Option<&'module TypedExpr>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        self.lower_runtime_failure(RUNTIME_FAILURE_PANIC, message, location)
    }

    fn lower_tuple_expression(
        &mut self,
        elements: &'module [TypedExpr],
    ) -> Result<String, CompileModuleError> {
        self.runtime_functions.insert(RuntimeFunction::Tuple);
        let refs = elements.iter().collect::<Vec<_>>();
        let values =
            self.lower_ordered_expressions(&refs, tuple_enclosing_registers(refs.len()))?;
        Ok(render_tuple_literal(elements.len(), &values.join(", ")))
    }

    fn lower_unary_prefix_expression(
        &mut self,
        value: &'module TypedExpr,
        render: impl FnOnce(String) -> String,
    ) -> Result<String, CompileModuleError> {
        self.with_expression_registers(2, |emitter| emitter.lower_expression(value).map(render))
    }

    fn lower_tuple_slot_access(
        &mut self,
        tuple: &'module TypedExpr,
        index: u64,
    ) -> Result<String, CompileModuleError> {
        self.with_expression_registers(2, |emitter| {
            let value = emitter.lower_expression(tuple)?;
            Ok(render_positional_field(&value, index))
        })
    }

    fn lower_variant_field_access(
        &mut self,
        record: &'module TypedExpr,
        key: VariantFieldKey<'module>,
    ) -> Result<String, CompileModuleError> {
        self.with_expression_registers(2, |emitter| {
            let value = emitter.lower_expression(record)?;
            Ok(render_variant_field_access(&value, key))
        })
    }

    fn lower_anonymous_function(
        &mut self,
        expression: &'module TypedExpr,
        arguments: &'module [TypedArg],
        body: &'module [TypedStatement],
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        if self.syntax_depth >= MAX_SYNTAX_DEPTH {
            return self.lower_outlined_expression(expression);
        }
        self.with_syntax_depth(2, |emitter| {
            match lower_function_parameter_form(arguments) {
                FunctionParameterForm::Varargs => {
                    let lowered_body = emitter.lower_function_scope(1, |emitter| {
                        let args_var = emitter.bind_vararg_parameters(arguments);
                        let statements =
                            emitter.lower_statements(body, location, ValueDestination::Return)?;
                        Ok(format!("local {args_var} = {{ ... }}\n{statements}"))
                    })?;
                    Ok(render_function_literal(FunctionLiteral {
                        parameters: "...",
                        body: &lowered_body,
                    }))
                }
                FunctionParameterForm::Direct { header, .. } => emitter
                    .lower_direct_function_literal(arguments, &header, |emitter| {
                        emitter.lower_statements(body, location, ValueDestination::Return)
                    }),
            }
        })
    }

    fn lower_direct_function_literal(
        &mut self,
        arguments: &'module [TypedArg],
        header: &str,
        lower_body: impl FnOnce(&mut Self) -> Result<String, CompileModuleError>,
    ) -> Result<String, CompileModuleError> {
        let body = self.lower_function_scope(arguments.len(), |emitter| {
            emitter.bind_direct_parameters(arguments);
            lower_body(emitter)
        })?;
        Ok(render_function_literal(FunctionLiteral {
            parameters: header,
            body: &body,
        }))
    }

    fn lower_block_or_pipeline_expression(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        if self.is_hoisting_active()
            && self.syntax_depth < MAX_SYNTAX_DEPTH
            && self.can_hoist_demand(estimate_statement_expr_demand(expression))
        {
            return self.hoist_value_statement(expression);
        }
        self.lower_outlined_expression(expression)
    }

    pub(super) fn lower_call(
        &mut self,
        function: &'module TypedExpr,
        arguments: &'module [CallArg<TypedExpr>],
        location: SrcSpan,
        return_type: Arc<Type>,
    ) -> Result<String, CompileModuleError> {
        if let [argument] = arguments
            && let Some((module, function_name)) = function.module_function_name()
            && let Some(package) = module_package(self.source.module, self.source.checked, module)
            && is_stdlib_string_inspect(StdlibFunctionTarget {
                package,
                module,
                function: function_name,
            })
        {
            return self.with_expression_registers(5, |emitter| {
                let callee = emitter.lower_expression(function)?;
                let value = emitter.lower_expression(&argument.value)?;
                let shape = emitter.lower_type_shape(argument.value.type_());
                Ok(render_single_value_call(LuauCall {
                    function: &callee,
                    arguments: &format!("{value}, {shape}"),
                }))
            });
        }
        if let Some(constructor) =
            direct_record_constructor(function, return_type.as_ref(), arguments.len())
        {
            let values = self.lower_call_argument_values(arguments)?;
            let fields = pair_field_values(constructor_field_keys(&constructor), values);
            return Ok(self.lower_variant_value(constructor.name, &fields));
        }
        if let Some(inlined) =
            self.try_lower_intrinsic_call(function, arguments, location, return_type)?
        {
            return Ok(inlined);
        }
        let mut operands = Vec::with_capacity(arguments.len().saturating_add(1));
        operands.push(function);
        operands.extend(arguments.iter().map(|argument| &argument.value));
        let call_form = self.choose_call_argument_form(arguments.len());
        let enclosing_registers = call_enclosing_registers(call_form, arguments.len());
        let lowered = self.lower_ordered_expressions(&operands, enclosing_registers)?;
        let Some((callee, lowered_arguments)) = lowered.split_first() else {
            return Err(self.refuse(
                location,
                LuauRefusal::UnexpectedOperandCount {
                    expected: operands.len(),
                    actual: lowered.len(),
                },
            ));
        };
        let rendered_arguments = render_call_arguments_for_form(call_form, lowered_arguments);
        Ok(render_single_value_call(LuauCall {
            function: callee,
            arguments: &rendered_arguments,
        }))
    }

    pub(in crate::luau) fn render_call_arguments(&self, arguments: &[String]) -> String {
        let form = self.choose_call_argument_form(arguments.len());
        render_call_arguments_for_form(form, arguments)
    }

    fn choose_call_argument_form(&self, argument_count: usize) -> CallArgumentForm {
        if argument_count > MAX_DIRECT_CALL_ARGS {
            return CallArgumentForm::UnpackedTable;
        }
        let budget = self.frame_budget();
        let projected_registers = budget
            .active_locals()
            .saturating_add(budget.reserved_expression_registers())
            .saturating_add(argument_count)
            .saturating_add(4);
        if argument_count > 20 && projected_registers > SAFE_REGISTER_CEILING {
            return CallArgumentForm::UnpackedTable;
        }
        CallArgumentForm::Direct
    }

    fn lower_record_update(
        &mut self,
        expression: &'module TypedExpr,
        assigned_name: Option<&str>,
        target: RecordUpdateTarget<'module>,
    ) -> Result<String, CompileModuleError> {
        let return_type = target.updated_record.type_();
        let Some(name) = assigned_name else {
            return self.lower_call(
                target.constructor,
                target.arguments,
                target.constructor.location(),
                return_type,
            );
        };
        if self.is_hoisting_active()
            && self.syntax_depth < MAX_SYNTAX_DEPTH
            && self.can_hoist_demand(estimate_statement_expr_demand(expression))
        {
            return self.hoist_value_statement(expression);
        }
        if self.syntax_depth >= MAX_SYNTAX_DEPTH {
            return self.lower_outlined_expression(expression);
        }
        let record = self.lower_expression(target.updated_record)?;
        let body = self.with_syntax_depth(2, |emitter| {
            emitter.lower_function_scope(1, |emitter| {
                emitter.bind_direct_user_local(name);
                emitter.lower_with_scoped_hoisting(|emitter| {
                    let call = emitter.lower_call(
                        target.constructor,
                        target.arguments,
                        target.constructor.location(),
                        return_type,
                    )?;
                    Ok(format!("return {call}"))
                })
            })
        })?;
        let update = render_function_literal(FunctionLiteral {
            parameters: &local_name(name),
            body: &body,
        });
        Ok(render_single_value_call(LuauCall {
            function: &update,
            arguments: &record,
        }))
    }

    fn lower_list_expression(
        &mut self,
        elements: &'module [TypedExpr],
        tail: Option<&'module TypedExpr>,
    ) -> Result<String, CompileModuleError> {
        if elements.is_empty() {
            let Some(tail_expr) = tail else {
                self.runtime_functions.insert(RuntimeFunction::EmptyList);
                return Ok(EMPTY_LIST.to_owned());
            };
            return self.lower_expression(tail_expr);
        }
        if elements.len() > INLINE_LIST_MAX_ELEMENTS {
            self.runtime_functions
                .insert(RuntimeFunction::ListFromArray);
        }
        let Some(tail_expr) = tail else {
            self.runtime_functions.insert(RuntimeFunction::EmptyList);
            let refs = elements.iter().collect::<Vec<_>>();
            let lowered =
                self.lower_ordered_expressions(&refs, list_enclosing_registers(elements.len()))?;
            return Ok(render_list_values(&lowered, None));
        };
        let mut refs = Vec::with_capacity(elements.len().saturating_add(1));
        refs.extend(elements.iter());
        refs.push(tail_expr);
        let mut lowered =
            self.lower_ordered_expressions(&refs, list_enclosing_registers(elements.len()))?;
        let lowered_tail = lowered.pop();
        Ok(render_list_values(&lowered, lowered_tail.as_deref()))
    }

    fn lower_binary_expression(
        &mut self,
        operator: BinOp,
        operands: BinaryOperands<'module>,
    ) -> Result<String, CompileModuleError> {
        let luau_operator = classify_binary_operator(operator, || operands.left.type_());
        match operator {
            BinOp::And | BinOp::Or => self.with_expression_registers(4, |emitter| {
                let left = emitter.lower_expression(operands.left)?;
                let right =
                    emitter.without_hoisting(|emitter| emitter.lower_expression(operands.right))?;
                Ok(emitter.render_binary_operator(
                    luau_operator,
                    RenderedOperands {
                        left: &left,
                        right: &right,
                    },
                ))
            }),
            BinOp::AddInt
            | BinOp::AddFloat
            | BinOp::SubInt
            | BinOp::SubFloat
            | BinOp::MultInt
            | BinOp::MultFloat
            | BinOp::DivInt
            | BinOp::DivFloat
            | BinOp::RemainderInt
            | BinOp::LtInt
            | BinOp::LtEqInt
            | BinOp::LtFloat
            | BinOp::LtEqFloat
            | BinOp::GtInt
            | BinOp::GtEqInt
            | BinOp::GtFloat
            | BinOp::GtEqFloat
            | BinOp::Eq
            | BinOp::NotEq
            | BinOp::Concatenate => {
                let lowered =
                    self.lower_ordered_expressions(&[operands.left, operands.right], 4)?;
                let [left, right] = lowered.as_slice() else {
                    return Err(self.refuse(
                        operands.left.location(),
                        LuauRefusal::UnexpectedOperandCount {
                            expected: 2,
                            actual: lowered.len(),
                        },
                    ));
                };
                Ok(self.render_binary_operator(luau_operator, RenderedOperands { left, right }))
            }
        }
    }

    pub(super) fn render_binary_operator(
        &mut self,
        operator: LuauBinaryOperator,
        operands: RenderedOperands<'_>,
    ) -> String {
        match operator {
            LuauBinaryOperator::Infix(token) => {
                format!("({} {token} {})", operands.left, operands.right)
            }
            LuauBinaryOperator::RuntimeCall(function) => {
                self.runtime_binary_call(function, operands)
            }
            LuauBinaryOperator::Equality(operator) => render_equality_comparison(
                operator,
                self.runtime_binary_call(RuntimeFunction::Equal, operands),
            ),
        }
    }

    pub(in crate::luau) fn runtime_binary_call(
        &mut self,
        function: RuntimeFunction,
        operands: RenderedOperands<'_>,
    ) -> String {
        self.runtime_functions.insert(function);
        render_single_value_call(LuauCall {
            function: runtime_function_name(function),
            arguments: &format!("{}, {}", operands.left, operands.right),
        })
    }

    pub(super) fn lower_variant_value(
        &mut self,
        name: &str,
        fields: &[VariantFieldValue<'_>],
    ) -> String {
        self.runtime_functions.insert(RuntimeFunction::VariantMeta);
        render_variant_value(name, fields)
    }

    pub(super) fn lower_variant_constructor(
        &mut self,
        constructor: VariantConstructor<'_>,
    ) -> String {
        if let Some(native) = native_variant(constructor.type_, constructor.name) {
            return native_variant_literal(native).to_owned();
        }
        self.runtime_functions.insert(RuntimeFunction::VariantMeta);
        render_constructor(constructor)
    }

    fn lower_variable(
        &mut self,
        name: &str,
        constructor: &'module ValueConstructor,
        value_type: Arc<Type>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        match &constructor.variant {
            ValueConstructorVariant::LocalVariable { .. } => Ok(self.lookup_local(name)),
            ValueConstructorVariant::ModuleFn { module, name, .. } => {
                if let Some(inlined) = self.try_lower_intrinsic_value(
                    IntrinsicKey {
                        module,
                        member: name,
                    },
                    value_type,
                    location,
                )? {
                    return Ok(inlined);
                }
                Ok(self.member_reference(MemberReference {
                    module,
                    name,
                    kind: MemberKind::Function,
                }))
            }
            ValueConstructorVariant::ModuleConstant { module, name, .. } => {
                if let Some(inlined) = self.try_lower_intrinsic_value(
                    IntrinsicKey {
                        module,
                        member: name,
                    },
                    value_type,
                    location,
                )? {
                    return Ok(inlined);
                }
                Ok(self.member_reference(MemberReference {
                    module,
                    name,
                    kind: MemberKind::Constant,
                }))
            }
            ValueConstructorVariant::Record {
                name,
                variant_index,
                arity,
                field_map,
                ..
            } => Ok(self.lower_variant_constructor(VariantConstructor {
                type_: &constructor.type_,
                name,
                index: *variant_index,
                arity: *arity,
                field_map: field_map.as_ref(),
            })),
        }
    }

    fn lower_module_member(
        &mut self,
        member: SelectedModuleMember<'module>,
    ) -> Result<String, CompileModuleError> {
        match member.constructor {
            ModuleValueConstructor::Fn { module, name, .. } => {
                if let Some(inlined) = self.try_lower_intrinsic_value(
                    IntrinsicKey {
                        module,
                        member: name,
                    },
                    member.value_type,
                    member.location,
                )? {
                    return Ok(inlined);
                }
                Ok(self.member_reference(MemberReference {
                    module,
                    name,
                    kind: MemberKind::Function,
                }))
            }
            ModuleValueConstructor::Record {
                name,
                variant_index,
                arity,
                type_,
                field_map,
                ..
            } => Ok(self.lower_variant_constructor(VariantConstructor {
                type_,
                name,
                index: *variant_index,
                arity: *arity,
                field_map: field_map.as_ref(),
            })),
            ModuleValueConstructor::Constant { .. } => {
                if let Some(inlined) = self.try_lower_intrinsic_value(
                    IntrinsicKey {
                        module: member.module,
                        member: member.name,
                    },
                    member.value_type,
                    member.location,
                )? {
                    return Ok(inlined);
                }
                Ok(self.member_reference(MemberReference {
                    module: member.module,
                    name: member.name,
                    kind: MemberKind::Constant,
                }))
            }
        }
    }
}

fn render_call_arguments_for_form(form: CallArgumentForm, arguments: &[String]) -> String {
    match form {
        CallArgumentForm::Direct => arguments.join(", "),
        CallArgumentForm::UnpackedTable => format!(
            "table.unpack({{ {} }}, 1, {})",
            arguments.join(", "),
            arguments.len(),
        ),
    }
}

const fn positional_field_position(index: u64) -> u64 {
    index.saturating_add(1)
}

fn direct_record_constructor<'module>(
    function: &'module TypedExpr,
    return_type: &Type,
    argument_count: usize,
) -> Option<VariantConstructor<'module>> {
    let constructor = variant_constructor(function)?;
    if argument_count != usize::from(constructor.arity) {
        return None;
    }
    match (
        native_variant(constructor.type_, constructor.name),
        native_variant(return_type, constructor.name),
    ) {
        (None, None) => Some(constructor),
        (Some(_), Some(_) | None) | (None, Some(_)) => None,
    }
}
