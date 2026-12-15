use std::sync::Arc;

use gleam_core::{
    ast::{CallArg, TypedExpr, TypedFunction},
    type_::{Type, ValueConstructor, ValueConstructorVariant},
};
use src_span::SrcSpan;

use super::{
    IntrinsicKey,
    marshal::{
        CallbackSignature, LoweredArgument, NativeValueConversion, classify_callback_parameters,
        classify_callback_signature, needs_native_conversion, option_from_luau_helper,
        option_to_luau_helper,
    },
    runtime::RobloxRuntimeHelper,
    spec::{
        CellIntrinsic, EventWaitReturn, GlobalCallTarget, IndexedIntrinsic, IntrinsicStatementForm,
        MethodReturn, NarrowingIntrinsic, OperatorIntrinsic, PropertyIntrinsic, RobloxIntrinsic,
        TaskSpawnFunction, YieldPosition, ZeroArityIntrinsic, is_luau_identifier, statement_form,
        yield_position,
    },
};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{
        ModuleEmitter, ValueDestination, indent_lines, lower_parameter_names, quote_string,
        render_function_literal, render_positional_field,
    },
};

#[derive(Clone, Copy)]
enum EmitPosition {
    Expression,
    Statement,
}

#[derive(Clone, Copy)]
enum EvaluatedYieldSide {
    Leading,
    Trailing,
}

#[derive(Clone, Copy)]
enum ConnectionKind {
    Connect,
    Once,
}

impl ConnectionKind {
    #[must_use]
    fn method_name(self) -> &'static str {
        match self {
            Self::Connect => "Connect",
            Self::Once => "Once",
        }
    }
}

struct ThreeArguments<'a> {
    first: &'a LoweredArgument,
    second: &'a LoweredArgument,
    third: &'a LoweredArgument,
}

struct IntrinsicCall<'module> {
    entry: IndexedIntrinsic<'module>,
    arguments: &'module [CallArg<TypedExpr>],
    location: SrcSpan,
    return_type: Arc<Type>,
}

struct CallSite<'module> {
    directive: &'module str,
    position: EmitPosition,
    location: SrcSpan,
    return_type: Arc<Type>,
}

#[derive(Clone, Copy)]
struct ArityMismatch<'a> {
    location: SrcSpan,
    directive: &'a str,
    expected: &'a str,
    actual: usize,
}

#[derive(Clone, Copy)]
struct MemberAccess<'a> {
    receiver: &'a str,
    name: &'a str,
}

#[derive(Clone, Copy)]
struct AssignmentTarget<'a> {
    receiver: &'a str,
    member_suffix: &'a str,
    value: &'a str,
}

#[derive(Clone, Copy)]
struct ReceiverCall<'a> {
    receiver: &'a str,
    call_suffix: &'a str,
}

#[derive(Clone, Copy)]
enum CallbackWrapper<'a> {
    Parameters(&'a [NativeValueConversion]),
    Signature(&'a CallbackSignature),
}

#[derive(Clone, Copy)]
enum ReceiverCallbackAction<'a> {
    PropertyAssign {
        member_suffix: &'a str,
    },
    EventConnect {
        event_suffix: &'a str,
        connect_method: &'static str,
    },
    PropertyChanged {
        helper: &'static str,
        quoted_property: &'a str,
    },
}

struct ReceiverCallbackBinding<'a> {
    receiver: &'a str,
    callback: &'a str,
    wrapper: Option<CallbackWrapper<'a>>,
    action: ReceiverCallbackAction<'a>,
    position: EmitPosition,
}

#[must_use]
fn callback_signature_wrapper(signature: &CallbackSignature) -> Option<CallbackWrapper<'_>> {
    if signature.needs_wrapping() {
        return Some(CallbackWrapper::Signature(signature));
    }
    None
}

#[must_use]
fn callback_parameters_wrapper(
    conversions: &[NativeValueConversion],
) -> Option<CallbackWrapper<'_>> {
    if conversions.iter().copied().any(needs_native_conversion) {
        return Some(CallbackWrapper::Parameters(conversions));
    }
    None
}

#[must_use]
fn is_local_variable(expression: &TypedExpr) -> bool {
    matches!(
        expression,
        TypedExpr::Var {
            constructor: ValueConstructor {
                variant: ValueConstructorVariant::LocalVariable { .. },
                ..
            },
            ..
        }
    )
}

#[must_use]
fn strip_yield_slice(
    parameters: &[LoweredArgument],
    position: YieldPosition,
) -> Option<&[LoweredArgument]> {
    match position {
        YieldPosition::None => Some(parameters),
        YieldPosition::Leading => parameters.split_first().map(|(_, rest)| rest),
        YieldPosition::Trailing => parameters.split_last().map(|(_, rest)| rest),
    }
}

#[must_use]
fn render_receiver(expression: &str) -> String {
    if is_luau_identifier(expression) {
        return expression.to_owned();
    }
    format!("({expression})")
}

#[must_use]
fn render_member_suffix(name: &str) -> String {
    if is_luau_identifier(name) {
        return format!(".{name}");
    }
    format!("[{}]", quote_string(name))
}

#[must_use]
fn render_member_access(access: MemberAccess<'_>) -> String {
    format!(
        "{}{}",
        render_receiver(access.receiver),
        render_member_suffix(access.name),
    )
}

#[must_use]
fn render_assignment_statement(assignment: AssignmentTarget<'_>) -> String {
    if is_luau_identifier(assignment.receiver) {
        return format!(
            "{}{} = {}",
            assignment.receiver, assignment.member_suffix, assignment.value
        );
    }
    let body = format!(
        "local gleam_target = {}\ngleam_target{} = {}",
        assignment.receiver, assignment.member_suffix, assignment.value
    );
    format!("do\n{}\nend", indent_lines(&body))
}

#[must_use]
fn render_assignment_expression(assignment: AssignmentTarget<'_>) -> String {
    let body = format!(
        "gleam_target{} = gleam_value\nreturn nil",
        assignment.member_suffix
    );
    let function = render_function_literal("gleam_target, gleam_value", &body);
    format!(
        "({function})({}, {})",
        assignment.receiver, assignment.value
    )
}

#[must_use]
fn render_assignment(assignment: AssignmentTarget<'_>, position: EmitPosition) -> String {
    match position {
        EmitPosition::Statement => render_assignment_statement(assignment),
        EmitPosition::Expression => render_assignment_expression(assignment),
    }
}

#[must_use]
fn render_receiver_call_statement(call: ReceiverCall<'_>) -> String {
    if is_luau_identifier(call.receiver) {
        return format!("{}{}", call.receiver, call.call_suffix);
    }
    let body = format!(
        "local gleam_target = {}\ngleam_target{}",
        call.receiver, call.call_suffix
    );
    format!("do\n{}\nend", indent_lines(&body))
}

#[must_use]
fn render_receiver_callback_action(
    action: ReceiverCallbackAction<'_>,
    receiver: &str,
    callback_value: &str,
    position: EmitPosition,
) -> String {
    match action {
        ReceiverCallbackAction::PropertyAssign { member_suffix } => render_assignment(
            AssignmentTarget {
                receiver,
                member_suffix,
                value: callback_value,
            },
            position,
        ),
        ReceiverCallbackAction::EventConnect {
            event_suffix,
            connect_method,
        } => {
            let call_suffix = format!("{event_suffix}:{connect_method}({callback_value})");
            match position {
                EmitPosition::Statement => render_receiver_call_statement(ReceiverCall {
                    receiver,
                    call_suffix: &call_suffix,
                }),
                EmitPosition::Expression => {
                    format!("({}{call_suffix})", render_receiver(receiver))
                }
            }
        }
        ReceiverCallbackAction::PropertyChanged {
            helper,
            quoted_property,
        } => format!("{helper}({receiver}, {quoted_property}, {callback_value})"),
    }
}

#[must_use]
fn render_receiver_callback_bound_statement(
    action: ReceiverCallbackAction<'_>,
    target: &str,
    callback_value: &str,
) -> String {
    match action {
        ReceiverCallbackAction::PropertyAssign { member_suffix } => {
            format!("{target}{member_suffix} = {callback_value}")
        }
        ReceiverCallbackAction::EventConnect {
            event_suffix,
            connect_method,
        } => format!("{target}{event_suffix}:{connect_method}({callback_value})"),
        ReceiverCallbackAction::PropertyChanged {
            helper,
            quoted_property,
        } => format!("{helper}({target}, {quoted_property}, {callback_value})"),
    }
}

#[must_use]
fn render_receiver_callback_bound_return(
    action: ReceiverCallbackAction<'_>,
    target: &str,
    callback_value: &str,
) -> String {
    match action {
        ReceiverCallbackAction::PropertyAssign { member_suffix } => {
            format!("{target}{member_suffix} = {callback_value}\nreturn nil")
        }
        ReceiverCallbackAction::EventConnect {
            event_suffix,
            connect_method,
        } => format!("return ({target}{event_suffix}:{connect_method}({callback_value}))"),
        ReceiverCallbackAction::PropertyChanged {
            helper,
            quoted_property,
        } => format!("return ({helper}({target}, {quoted_property}, {callback_value}))"),
    }
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(in crate::luau) fn try_lower_intrinsic_call(
        &mut self,
        function: &'module TypedExpr,
        arguments: &'module [CallArg<TypedExpr>],
        location: SrcSpan,
        return_type: Arc<Type>,
    ) -> Result<Option<String>, CompileModuleError> {
        let Some((module, function_name)) = function.module_function_name() else {
            return Ok(None);
        };
        let Some(entry) = self.source.intrinsics.find(IntrinsicKey {
            module,
            function: function_name,
        }) else {
            return Ok(None);
        };
        let site = CallSite {
            directive: entry.directive,
            position: EmitPosition::Expression,
            location,
            return_type,
        };
        self.lower_intrinsic_call_in_position(entry.intrinsic, arguments, &site)
            .map(Some)
    }

    pub(in crate::luau) fn try_lower_intrinsic_statement(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<Option<String>, CompileModuleError> {
        let Some(call) = self.lookup_intrinsic_call(expression) else {
            return Ok(None);
        };
        match statement_form(call.entry.intrinsic) {
            IntrinsicStatementForm::ExpressionOnly => return Ok(None),
            IntrinsicStatementForm::Statement | IntrinsicStatementForm::NilMutation => {}
        }
        let site = CallSite {
            directive: call.entry.directive,
            position: EmitPosition::Statement,
            location: call.location,
            return_type: call.return_type,
        };
        self.lower_intrinsic_call_in_position(call.entry.intrinsic, call.arguments, &site)
            .map(Some)
    }

    pub(in crate::luau) fn try_lower_intrinsic_nil_statement(
        &mut self,
        expression: &'module TypedExpr,
        destination: &ValueDestination<'_, 'module>,
    ) -> Result<Option<String>, CompileModuleError> {
        let Some(call) = self.lookup_intrinsic_call(expression) else {
            return Ok(None);
        };
        match statement_form(call.entry.intrinsic) {
            IntrinsicStatementForm::NilMutation => {}
            IntrinsicStatementForm::ExpressionOnly | IntrinsicStatementForm::Statement => {
                return Ok(None);
            }
        }
        let site = CallSite {
            directive: call.entry.directive,
            position: EmitPosition::Statement,
            location: call.location,
            return_type: call.return_type,
        };
        let statement =
            self.lower_intrinsic_call_in_position(call.entry.intrinsic, call.arguments, &site)?;
        Ok(Some(format!("{statement}\n{}", destination.render("nil"))))
    }

    fn lookup_intrinsic_call(
        &self,
        expression: &'module TypedExpr,
    ) -> Option<IntrinsicCall<'module>> {
        let TypedExpr::Call {
            fun,
            arguments,
            location,
            ..
        } = expression
        else {
            return None;
        };
        let (module, function_name) = fun.module_function_name()?;
        let entry = self.source.intrinsics.find(IntrinsicKey {
            module,
            function: function_name,
        })?;
        Some(IntrinsicCall {
            entry,
            arguments,
            location: *location,
            return_type: expression.type_(),
        })
    }

    pub(in crate::luau) fn lower_intrinsic_function_body(
        &mut self,
        entry: IndexedIntrinsic<'module>,
        function: &'module TypedFunction,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let parameters = lower_parameter_names(&function.arguments)
            .into_iter()
            .zip(&function.arguments)
            .map(|(expression, argument)| LoweredArgument {
                expression,
                value_type: argument.type_.clone(),
            })
            .collect::<Vec<_>>();
        let yield_slot = yield_position(entry.intrinsic);
        let Some(effective) = strip_yield_slice(&parameters, yield_slot) else {
            return Err(self.refuse_arity(ArityMismatch {
                location,
                directive: entry.directive,
                expected: "at least 1",
                actual: 0,
            }));
        };
        match statement_form(entry.intrinsic) {
            IntrinsicStatementForm::NilMutation => {
                let site = CallSite {
                    directive: entry.directive,
                    position: EmitPosition::Statement,
                    location,
                    return_type: function.return_type.clone(),
                };
                let statement =
                    self.render_intrinsic_without_yield(entry.intrinsic, effective, &site)?;
                Ok(format!("{statement}\nreturn nil"))
            }
            IntrinsicStatementForm::ExpressionOnly | IntrinsicStatementForm::Statement => {
                let site = CallSite {
                    directive: entry.directive,
                    position: EmitPosition::Expression,
                    location,
                    return_type: function.return_type.clone(),
                };
                let expression =
                    self.render_intrinsic_without_yield(entry.intrinsic, effective, &site)?;
                Ok(format!("return {expression}"))
            }
        }
    }

    fn lower_intrinsic_call_in_position(
        &mut self,
        intrinsic: RobloxIntrinsic<'module>,
        arguments: &'module [CallArg<TypedExpr>],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let yield_placement = match yield_position(intrinsic) {
            YieldPosition::None => {
                let lowered = self.lower_arguments(arguments)?;
                return self.render_intrinsic_without_yield(intrinsic, &lowered, site);
            }
            YieldPosition::Leading => EvaluatedYieldSide::Leading,
            YieldPosition::Trailing => EvaluatedYieldSide::Trailing,
        };
        self.lower_yielding_intrinsic_call(intrinsic, arguments, yield_placement, site)
    }

    fn lower_yielding_intrinsic_call(
        &mut self,
        intrinsic: RobloxIntrinsic<'module>,
        arguments: &'module [CallArg<TypedExpr>],
        yield_placement: EvaluatedYieldSide,
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let split = match yield_placement {
            EvaluatedYieldSide::Leading => arguments.split_first(),
            EvaluatedYieldSide::Trailing => arguments.split_last(),
        };
        let Some((yield_argument, rest)) = split else {
            return Err(self.refuse_arity(ArityMismatch {
                location: site.location,
                directive: site.directive,
                expected: "at least 1",
                actual: 0,
            }));
        };
        if is_local_variable(&yield_argument.value) {
            let lowered = self.lower_arguments(rest)?;
            return self.render_intrinsic_without_yield(intrinsic, &lowered, site);
        }
        self.lower_with_evaluated_yield(intrinsic, yield_argument, rest, yield_placement, site)
    }

    fn lower_with_evaluated_yield(
        &mut self,
        intrinsic: RobloxIntrinsic<'module>,
        yield_argument: &'module CallArg<TypedExpr>,
        other_arguments: &'module [CallArg<TypedExpr>],
        yield_side: EvaluatedYieldSide,
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let mut evaluated_pairs = Vec::with_capacity(other_arguments.len() + 1);
        let mut synthetic = Vec::with_capacity(other_arguments.len());
        match yield_side {
            EvaluatedYieldSide::Leading => {
                evaluated_pairs.push((
                    "_gleam_yield".to_owned(),
                    self.lower_expression(&yield_argument.value)?,
                ));
                self.push_synthetic_arguments(
                    other_arguments,
                    &mut evaluated_pairs,
                    &mut synthetic,
                )?;
            }
            EvaluatedYieldSide::Trailing => {
                self.push_synthetic_arguments(
                    other_arguments,
                    &mut evaluated_pairs,
                    &mut synthetic,
                )?;
                evaluated_pairs.push((
                    "_gleam_yield".to_owned(),
                    self.lower_expression(&yield_argument.value)?,
                ));
            }
        }
        let body = self.render_intrinsic_without_yield(intrinsic, &synthetic, site)?;
        match site.position {
            EmitPosition::Statement => {
                let mut lines = evaluated_pairs
                    .into_iter()
                    .map(|(name, value)| format!("local {name} = {value}"))
                    .collect::<Vec<_>>();
                lines.push(body);
                Ok(format!("do\n{}\nend", indent_lines(&lines.join("\n"))))
            }
            EmitPosition::Expression => {
                let parameters = evaluated_pairs
                    .iter()
                    .map(|(name, _)| name.as_str())
                    .collect::<Vec<_>>()
                    .join(", ");
                let values = evaluated_pairs
                    .iter()
                    .map(|(_, value)| value.as_str())
                    .collect::<Vec<_>>()
                    .join(", ");
                let function = render_function_literal(&parameters, &format!("return {body}"));
                Ok(format!("({function})({values})"))
            }
        }
    }

    fn push_synthetic_arguments(
        &mut self,
        arguments: &'module [CallArg<TypedExpr>],
        evaluated_pairs: &mut Vec<(String, String)>,
        synthetic: &mut Vec<LoweredArgument>,
    ) -> Result<(), CompileModuleError> {
        for (index, argument) in arguments.iter().enumerate() {
            let parameter = format!("gleam_arg_{index}");
            evaluated_pairs.push((parameter.clone(), self.lower_expression(&argument.value)?));
            synthetic.push(LoweredArgument {
                expression: parameter,
                value_type: argument.value.type_(),
            });
        }
        Ok(())
    }

    fn lower_arguments(
        &mut self,
        arguments: &'module [CallArg<TypedExpr>],
    ) -> Result<Vec<LoweredArgument>, CompileModuleError> {
        arguments
            .iter()
            .map(|argument| {
                let expression = self.lower_expression(&argument.value)?;
                Ok(LoweredArgument {
                    expression,
                    value_type: argument.value.type_(),
                })
            })
            .collect()
    }

    fn render_intrinsic_without_yield(
        &mut self,
        intrinsic: RobloxIntrinsic<'module>,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        match intrinsic {
            RobloxIntrinsic::Property(property) => {
                self.render_property_intrinsic(property, arguments, site)
            }
            RobloxIntrinsic::Method {
                name, return_kind, ..
            } => self.render_method(name, return_kind, arguments, site),
            RobloxIntrinsic::ZeroArity(zero_arity) => {
                self.render_zero_arity_intrinsic(zero_arity, arguments, site)
            }
            RobloxIntrinsic::GlobalCall { target, .. } => {
                Ok(self.render_global_call(target, arguments, site.position))
            }
            RobloxIntrinsic::TaskSpawn { function } => {
                self.render_task_spawn(function, arguments, site)
            }
            RobloxIntrinsic::TaskDelay => self.render_task_delay(arguments, site),
            RobloxIntrinsic::EventConnect { name } => self.render_event_connection(
                &render_member_suffix(name),
                ConnectionKind::Connect,
                arguments,
                site,
            ),
            RobloxIntrinsic::EventOnce { name } => self.render_event_connection(
                &render_member_suffix(name),
                ConnectionKind::Once,
                arguments,
                site,
            ),
            RobloxIntrinsic::EventWait { name, return_kind } => {
                self.render_event_wait(name, return_kind, arguments, site)
            }
            RobloxIntrinsic::PropertyChangedConnect { name } => {
                self.render_property_changed_connect(name, arguments, site)
            }
            RobloxIntrinsic::SignalConnect => {
                self.render_event_connection("", ConnectionKind::Connect, arguments, site)
            }
            RobloxIntrinsic::SignalOnce => {
                self.render_event_connection("", ConnectionKind::Once, arguments, site)
            }
            RobloxIntrinsic::SignalWait => self.render_signal_wait(arguments, site),
            RobloxIntrinsic::Narrowing(narrowing) => {
                self.render_narrowing_intrinsic(narrowing, arguments, site)
            }
            RobloxIntrinsic::Cell(cell) => self.render_cell_intrinsic(cell, arguments, site),
            RobloxIntrinsic::Operator(operator) => {
                self.render_operator_intrinsic(operator, arguments, site)
            }
        }
    }

    fn render_zero_arity_intrinsic(
        &self,
        zero_arity: ZeroArityIntrinsic<'module>,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let [] = arguments else {
            return Err(self.refuse_arity(ArityMismatch {
                location: site.location,
                directive: site.directive,
                expected: "0",
                actual: arguments.len(),
            }));
        };
        match zero_arity {
            ZeroArityIntrinsic::InstanceNew { class_name } => {
                Ok(format!("Instance.new({})", quote_string(class_name)))
            }
            ZeroArityIntrinsic::GetService { service_name } => {
                Ok(format!("game:GetService({})", quote_string(service_name)))
            }
            ZeroArityIntrinsic::Global { name } => Ok(name.to_owned()),
            ZeroArityIntrinsic::EnumItem {
                enum_name,
                item_name,
            } => Ok(format!(
                "Enum{}{}",
                render_member_suffix(enum_name),
                render_member_suffix(item_name),
            )),
        }
    }

    fn render_property_intrinsic(
        &mut self,
        property: PropertyIntrinsic<'module>,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        match property {
            PropertyIntrinsic::Get { name } => {
                let receiver = self.expect_one_argument(arguments, site)?;
                Ok(render_member_access(MemberAccess {
                    receiver: &receiver.expression,
                    name,
                }))
            }
            PropertyIntrinsic::GetOption { name } => {
                let receiver = self.expect_one_argument(arguments, site)?;
                let access = render_member_access(MemberAccess {
                    receiver: &receiver.expression,
                    name,
                });
                let helper = option_from_luau_helper(site.return_type.clone());
                Ok(self.call_runtime_one(helper, &access))
            }
            PropertyIntrinsic::GetList { name } => {
                let receiver = self.expect_one_argument(arguments, site)?;
                let access = render_member_access(MemberAccess {
                    receiver: &receiver.expression,
                    name,
                });
                Ok(self.call_runtime_one(RobloxRuntimeHelper::ArrayToList, &access))
            }
            PropertyIntrinsic::Set { name } => {
                let (receiver, value) = self.expect_two_arguments(arguments, site)?;
                let converted_value = self.convert_property_value(value);
                let suffix = render_member_suffix(name);
                Ok(render_assignment(
                    AssignmentTarget {
                        receiver: &receiver.expression,
                        member_suffix: &suffix,
                        value: &converted_value,
                    },
                    site.position,
                ))
            }
            PropertyIntrinsic::SetOption { name } => {
                let (receiver, option_value) = self.expect_two_arguments(arguments, site)?;
                let helper = option_to_luau_helper(option_value.value_type.clone());
                let unwrapped = self.call_runtime_one(helper, &option_value.expression);
                let suffix = render_member_suffix(name);
                Ok(render_assignment(
                    AssignmentTarget {
                        receiver: &receiver.expression,
                        member_suffix: &suffix,
                        value: &unwrapped,
                    },
                    site.position,
                ))
            }
            PropertyIntrinsic::CallbackSet { name } => {
                self.render_callback_set(name, arguments, site)
            }
        }
    }

    fn render_callback_set(
        &mut self,
        callback_property: &str,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let (receiver, callback) = self.expect_two_arguments(arguments, site)?;
        let suffix = render_member_suffix(callback_property);
        let signature = classify_callback_signature(callback.value_type.clone());
        Ok(
            self.render_receiver_callback_binding(&ReceiverCallbackBinding {
                receiver: &receiver.expression,
                callback: &callback.expression,
                wrapper: callback_signature_wrapper(&signature),
                action: ReceiverCallbackAction::PropertyAssign {
                    member_suffix: &suffix,
                },
                position: site.position,
            }),
        )
    }

    fn render_receiver_callback_binding(
        &mut self,
        binding: &ReceiverCallbackBinding<'_>,
    ) -> String {
        let ReceiverCallbackBinding {
            receiver,
            callback,
            wrapper,
            action,
            position,
        } = binding;
        let Some(wrapper) = *wrapper else {
            return render_receiver_callback_action(*action, receiver, callback, *position);
        };
        if is_luau_identifier(callback) {
            let marshalled_callback = self.wrap_callback(callback, wrapper);
            return render_receiver_callback_action(
                *action,
                receiver,
                &marshalled_callback,
                *position,
            );
        }
        let marshalled_callback = self.wrap_callback("gleam_callback", wrapper);
        match *position {
            EmitPosition::Statement => {
                let statement = render_receiver_callback_bound_statement(
                    *action,
                    "gleam_target",
                    &marshalled_callback,
                );
                let body = format!(
                    "local gleam_target = {receiver}\nlocal gleam_callback = {callback}\n{statement}"
                );
                format!("do\n{}\nend", indent_lines(&body))
            }
            EmitPosition::Expression => {
                let return_body = render_receiver_callback_bound_return(
                    *action,
                    "gleam_target",
                    &marshalled_callback,
                );
                let invoker = render_function_literal("gleam_target, gleam_callback", &return_body);
                format!("({invoker})({receiver}, {callback})")
            }
        }
    }

    fn wrap_callback(&mut self, callback_name: &str, wrapper: CallbackWrapper<'_>) -> String {
        match wrapper {
            CallbackWrapper::Parameters(conversions) => {
                self.render_wrapped_callback(callback_name, conversions)
            }
            CallbackWrapper::Signature(signature) => {
                self.render_wrapped_callback_with_return(callback_name, signature)
            }
        }
    }

    fn render_narrowing_intrinsic(
        &mut self,
        narrowing: NarrowingIntrinsic,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        match narrowing {
            NarrowingIntrinsic::Narrow => {
                let (instance, class_token) = self.expect_two_arguments(arguments, site)?;
                let helper = self.insert_roblox_runtime(RobloxRuntimeHelper::Narrow);
                Ok(format!(
                    "{helper}({}, {})",
                    instance.expression,
                    render_positional_field(&class_token.expression, 0),
                ))
            }
            NarrowingIntrinsic::FindChildAs => {
                let ThreeArguments {
                    first: parent,
                    second: name,
                    third: class_token,
                } = self.expect_three_arguments(arguments, site)?;
                let helper = self.insert_roblox_runtime(RobloxRuntimeHelper::FindChildAs);
                Ok(format!(
                    "{helper}({}, {}, {})",
                    parent.expression,
                    name.expression,
                    render_positional_field(&class_token.expression, 0),
                ))
            }
            NarrowingIntrinsic::WaitChildAs => {
                let ThreeArguments {
                    first: parent,
                    second: name,
                    third: class_token,
                } = self.expect_three_arguments(arguments, site)?;
                let helper = self.insert_roblox_runtime(RobloxRuntimeHelper::WaitChildAs);
                Ok(format!(
                    "{helper}({}, {}, {})",
                    parent.expression,
                    name.expression,
                    render_positional_field(&class_token.expression, 0),
                ))
            }
            NarrowingIntrinsic::FindChildWhichIsA => {
                let ThreeArguments {
                    first: parent,
                    second: class_token,
                    third: recursive,
                } = self.expect_three_arguments(arguments, site)?;
                let call_suffix = format!(
                    ":FindFirstChildWhichIsA({}, {})",
                    render_positional_field(&class_token.expression, 0),
                    recursive.expression,
                );
                match site.position {
                    EmitPosition::Statement => Ok(render_receiver_call_statement(ReceiverCall {
                        receiver: &parent.expression,
                        call_suffix: &call_suffix,
                    })),
                    EmitPosition::Expression => {
                        let call =
                            format!("({}{call_suffix})", render_receiver(&parent.expression));
                        Ok(self.call_runtime_one(RobloxRuntimeHelper::Option, &call))
                    }
                }
            }
            NarrowingIntrinsic::FindAncestorWhichIsA => {
                let (child, class_token) = self.expect_two_arguments(arguments, site)?;
                let call_suffix = format!(
                    ":FindFirstAncestorWhichIsA({})",
                    render_positional_field(&class_token.expression, 0),
                );
                match site.position {
                    EmitPosition::Statement => Ok(render_receiver_call_statement(ReceiverCall {
                        receiver: &child.expression,
                        call_suffix: &call_suffix,
                    })),
                    EmitPosition::Expression => {
                        let call = format!("({}{call_suffix})", render_receiver(&child.expression));
                        Ok(self.call_runtime_one(RobloxRuntimeHelper::Option, &call))
                    }
                }
            }
        }
    }

    fn render_cell_intrinsic(
        &self,
        cell: CellIntrinsic,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        match cell {
            CellIntrinsic::New => {
                let initial = self.expect_one_argument(arguments, site)?;
                Ok(format!("{{ value = {} }}", initial.expression))
            }
            CellIntrinsic::Get => {
                let target = self.expect_one_argument(arguments, site)?;
                Ok(format!("{}.value", render_receiver(&target.expression)))
            }
            CellIntrinsic::Set => {
                let (target, next) = self.expect_two_arguments(arguments, site)?;
                Ok(render_assignment(
                    AssignmentTarget {
                        receiver: &target.expression,
                        member_suffix: ".value",
                        value: &next.expression,
                    },
                    site.position,
                ))
            }
        }
    }

    fn render_operator_intrinsic(
        &self,
        operator: OperatorIntrinsic,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        match operator {
            OperatorIntrinsic::Add => self.render_infix_operator("+", arguments, site),
            OperatorIntrinsic::Subtract => self.render_infix_operator("-", arguments, site),
            OperatorIntrinsic::Multiply => self.render_infix_operator("*", arguments, site),
            OperatorIntrinsic::Divide => self.render_infix_operator("/", arguments, site),
            OperatorIntrinsic::Negate => {
                let operand = self.expect_one_argument(arguments, site)?;
                Ok(format!("(-({}))", operand.expression))
            }
        }
    }

    fn render_infix_operator(
        &self,
        symbol: &str,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let (left, right) = self.expect_two_arguments(arguments, site)?;
        Ok(format!(
            "(({}) {symbol} ({}))",
            left.expression, right.expression
        ))
    }

    fn render_method(
        &mut self,
        name: &str,
        return_kind: MethodReturn,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let Some((receiver, method_arguments)) = arguments.split_first() else {
            return Err(self.refuse_arity(ArityMismatch {
                location: site.location,
                directive: site.directive,
                expected: "at least 1",
                actual: 0,
            }));
        };
        let rendered_arguments = self.convert_native_arguments(method_arguments);
        let call_suffix = format!(":{name}({rendered_arguments})");
        match site.position {
            EmitPosition::Statement => Ok(render_receiver_call_statement(ReceiverCall {
                receiver: &receiver.expression,
                call_suffix: &call_suffix,
            })),
            EmitPosition::Expression => {
                let raw_call = format!("{}{call_suffix}", render_receiver(&receiver.expression));
                let single_call = format!("({raw_call})");
                match return_kind {
                    MethodReturn::Direct => Ok(single_call),
                    MethodReturn::Option => {
                        let helper = option_from_luau_helper(site.return_type.clone());
                        Ok(self.call_runtime_one(helper, &single_call))
                    }
                    MethodReturn::List => {
                        Ok(self.call_runtime_one(RobloxRuntimeHelper::ArrayToList, &single_call))
                    }
                    MethodReturn::Tuple => {
                        Ok(self.render_native_tuple_return(&raw_call, site.return_type.clone()))
                    }
                }
            }
        }
    }

    fn render_global_call(
        &mut self,
        target: GlobalCallTarget<'_>,
        arguments: &[LoweredArgument],
        position: EmitPosition,
    ) -> String {
        let path = target.render_path();
        let rendered_arguments = self.convert_native_arguments(arguments);
        match position {
            EmitPosition::Statement => format!("{path}({rendered_arguments})"),
            EmitPosition::Expression => format!("({path}({rendered_arguments}))"),
        }
    }

    fn render_task_spawn(
        &self,
        function: TaskSpawnFunction,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let run = self.expect_one_argument(arguments, site)?;
        let task_function = match function {
            TaskSpawnFunction::Spawn => "task.spawn",
            TaskSpawnFunction::Defer => "task.defer",
        };
        if is_luau_identifier(&run.expression) {
            let closure = render_function_literal("", &format!("return {}(nil)", run.expression));
            return Ok(match site.position {
                EmitPosition::Statement => format!("{task_function}({closure})"),
                EmitPosition::Expression => format!("({task_function}({closure}))"),
            });
        }
        let closure = render_function_literal("", "return gleam_run(nil)");
        Ok(match site.position {
            EmitPosition::Statement => {
                let body = format!(
                    "local gleam_run = {}\n{task_function}({closure})",
                    run.expression
                );
                format!("do\n{}\nend", indent_lines(&body))
            }
            EmitPosition::Expression => {
                let wrapper = render_function_literal(
                    "gleam_run",
                    &format!("return {task_function}({closure})"),
                );
                format!("({wrapper})({})", run.expression)
            }
        })
    }

    fn render_task_delay(
        &self,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let (seconds, run) = self.expect_two_arguments(arguments, site)?;
        if is_luau_identifier(&run.expression) {
            let closure = render_function_literal("", &format!("return {}(nil)", run.expression));
            return Ok(match site.position {
                EmitPosition::Statement => format!("task.delay({}, {closure})", seconds.expression),
                EmitPosition::Expression => {
                    format!("(task.delay({}, {closure}))", seconds.expression)
                }
            });
        }
        let closure = render_function_literal("", "return gleam_run(nil)");
        Ok(match site.position {
            EmitPosition::Statement => {
                let body = format!(
                    "local gleam_seconds = {}\nlocal gleam_run = {}\ntask.delay(gleam_seconds, {closure})",
                    seconds.expression, run.expression
                );
                format!("do\n{}\nend", indent_lines(&body))
            }
            EmitPosition::Expression => {
                let wrapper = render_function_literal(
                    "gleam_seconds, gleam_run",
                    &format!("return task.delay(gleam_seconds, {closure})"),
                );
                format!("({wrapper})({}, {})", seconds.expression, run.expression)
            }
        })
    }

    fn render_event_connection(
        &mut self,
        event_suffix: &str,
        kind: ConnectionKind,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let (receiver, callback) = self.expect_two_arguments(arguments, site)?;
        let conversions = classify_callback_parameters(callback.value_type.clone());
        Ok(
            self.render_receiver_callback_binding(&ReceiverCallbackBinding {
                receiver: &receiver.expression,
                callback: &callback.expression,
                wrapper: callback_parameters_wrapper(&conversions),
                action: ReceiverCallbackAction::EventConnect {
                    event_suffix,
                    connect_method: kind.method_name(),
                },
                position: site.position,
            }),
        )
    }

    fn render_event_wait(
        &mut self,
        event_name: &str,
        return_kind: EventWaitReturn,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let receiver = self.expect_one_argument(arguments, site)?;
        let call_suffix = format!("{}:Wait()", render_member_suffix(event_name));
        match site.position {
            EmitPosition::Statement => Ok(render_receiver_call_statement(ReceiverCall {
                receiver: &receiver.expression,
                call_suffix: &call_suffix,
            })),
            EmitPosition::Expression => {
                let raw_call = format!("{}{call_suffix}", render_receiver(&receiver.expression));
                match return_kind {
                    EventWaitReturn::Direct => {
                        Ok(self.render_native_return(&raw_call, site.return_type.clone()))
                    }
                    EventWaitReturn::Tuple => {
                        Ok(self.render_native_tuple_return(&raw_call, site.return_type.clone()))
                    }
                }
            }
        }
    }

    fn render_signal_wait(
        &mut self,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let signal = self.expect_one_argument(arguments, site)?;
        match site.position {
            EmitPosition::Statement => Ok(render_receiver_call_statement(ReceiverCall {
                receiver: &signal.expression,
                call_suffix: ":Wait()",
            })),
            EmitPosition::Expression => {
                let raw_call = format!("{}:Wait()", render_receiver(&signal.expression));
                Ok(self.render_native_return(&raw_call, site.return_type.clone()))
            }
        }
    }

    fn render_property_changed_connect(
        &mut self,
        property_name: &str,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let (receiver, callback) = self.expect_two_arguments(arguments, site)?;
        let helper = self.insert_roblox_runtime(RobloxRuntimeHelper::PropertyChanged);
        let quoted_property = quote_string(property_name);
        let conversions = classify_callback_parameters(callback.value_type.clone());
        Ok(
            self.render_receiver_callback_binding(&ReceiverCallbackBinding {
                receiver: &receiver.expression,
                callback: &callback.expression,
                wrapper: callback_parameters_wrapper(&conversions),
                action: ReceiverCallbackAction::PropertyChanged {
                    helper,
                    quoted_property: &quoted_property,
                },
                position: site.position,
            }),
        )
    }

    fn expect_one_argument<'a>(
        &self,
        arguments: &'a [LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<&'a LoweredArgument, CompileModuleError> {
        let [first] = arguments else {
            return Err(self.refuse_arity(ArityMismatch {
                location: site.location,
                directive: site.directive,
                expected: "1",
                actual: arguments.len(),
            }));
        };
        Ok(first)
    }

    fn expect_two_arguments<'a>(
        &self,
        arguments: &'a [LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<(&'a LoweredArgument, &'a LoweredArgument), CompileModuleError> {
        let [first, second] = arguments else {
            return Err(self.refuse_arity(ArityMismatch {
                location: site.location,
                directive: site.directive,
                expected: "2",
                actual: arguments.len(),
            }));
        };
        Ok((first, second))
    }

    fn expect_three_arguments<'a>(
        &self,
        arguments: &'a [LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<ThreeArguments<'a>, CompileModuleError> {
        let [first, second, third] = arguments else {
            return Err(self.refuse_arity(ArityMismatch {
                location: site.location,
                directive: site.directive,
                expected: "3",
                actual: arguments.len(),
            }));
        };
        Ok(ThreeArguments {
            first,
            second,
            third,
        })
    }

    fn refuse_arity(&self, mismatch: ArityMismatch<'_>) -> CompileModuleError {
        self.refuse(
            mismatch.location,
            LuauRefusal::InvalidRobloxIntrinsicArity {
                directive: mismatch.directive.to_owned(),
                expected: mismatch.expected.to_owned(),
                actual: mismatch.actual,
            },
        )
    }
}
