use super::{
    lower::{
        AssignmentSlot, AssignmentTarget, CallSite, EmitPosition, ReceiverCall, render_assignment,
        render_member_suffix, render_receiver, render_receiver_call_statement,
    },
    marshal::{
        CallbackSignature, LoweredArgument, NativeValueConversion, classify_callback_parameters,
        classify_callback_signature, needs_native_conversion,
    },
    runtime::RobloxRuntimeHelper,
    spec::{ConnectionMethod, EventWaitReturn, TaskSpawnFunction},
};
use crate::{
    CompileModuleError,
    luau::{
        lower::ModuleEmitter,
        syntax::{
            FunctionLiteral, indent_lines, is_luau_identifier, quote_string,
            render_function_literal,
        },
    },
};

#[derive(Clone, Copy)]
struct CallbackTarget<'a> {
    receiver: &'a str,
    callback_value: &'a str,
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
fn render_receiver_callback_action(
    action: ReceiverCallbackAction<'_>,
    target: CallbackTarget<'_>,
    position: EmitPosition,
) -> String {
    let receiver = target.receiver;
    let callback_value = target.callback_value;
    match action {
        ReceiverCallbackAction::PropertyAssign { member_suffix } => render_assignment(
            AssignmentTarget {
                receiver,
                slot: AssignmentSlot::MemberSuffix(member_suffix),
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
    target: CallbackTarget<'_>,
) -> String {
    let receiver = target.receiver;
    let callback_value = target.callback_value;
    match action {
        ReceiverCallbackAction::PropertyAssign { member_suffix } => {
            format!("{receiver}{member_suffix} = {callback_value}")
        }
        ReceiverCallbackAction::EventConnect {
            event_suffix,
            connect_method,
        } => format!("{receiver}{event_suffix}:{connect_method}({callback_value})"),
        ReceiverCallbackAction::PropertyChanged {
            helper,
            quoted_property,
        } => format!("{helper}({receiver}, {quoted_property}, {callback_value})"),
    }
}

#[must_use]
fn render_receiver_callback_bound_return(
    action: ReceiverCallbackAction<'_>,
    target: CallbackTarget<'_>,
) -> String {
    let receiver = target.receiver;
    let callback_value = target.callback_value;
    match action {
        ReceiverCallbackAction::PropertyAssign { member_suffix } => {
            format!("{receiver}{member_suffix} = {callback_value}\nreturn nil")
        }
        ReceiverCallbackAction::EventConnect {
            event_suffix,
            connect_method,
        } => format!("return ({receiver}{event_suffix}:{connect_method}({callback_value}))"),
        ReceiverCallbackAction::PropertyChanged {
            helper,
            quoted_property,
        } => format!("return ({helper}({receiver}, {quoted_property}, {callback_value}))"),
    }
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) fn render_callback_set(
        &mut self,
        callback_property: &str,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let (receiver, callback) = self.expect_two_arguments(arguments, site)?;
        let receiver_expression = self.materialize_gleam_argument(&receiver.value);
        let callback_expression = self.materialize_gleam_argument(&callback.value);
        let suffix = render_member_suffix(callback_property);
        let signature = classify_callback_signature(callback.value_type.clone());
        Ok(
            self.render_receiver_callback_binding(&ReceiverCallbackBinding {
                receiver: &receiver_expression,
                callback: &callback_expression,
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
            return render_receiver_callback_action(
                *action,
                CallbackTarget {
                    receiver,
                    callback_value: callback,
                },
                *position,
            );
        };
        if is_luau_identifier(callback) {
            let marshalled_callback = self.wrap_callback(callback, wrapper);
            return render_receiver_callback_action(
                *action,
                CallbackTarget {
                    receiver,
                    callback_value: &marshalled_callback,
                },
                *position,
            );
        }
        let marshalled_callback = self.wrap_callback("gleam_callback", wrapper);
        match *position {
            EmitPosition::Statement => {
                let statement = render_receiver_callback_bound_statement(
                    *action,
                    CallbackTarget {
                        receiver: "gleam_target",
                        callback_value: &marshalled_callback,
                    },
                );
                let body = format!(
                    "local gleam_target = {receiver}\nlocal gleam_callback = {callback}\n{statement}"
                );
                format!("do\n{}\nend", indent_lines(&body))
            }
            EmitPosition::Expression => {
                let return_body = render_receiver_callback_bound_return(
                    *action,
                    CallbackTarget {
                        receiver: "gleam_target",
                        callback_value: &marshalled_callback,
                    },
                );
                let invoker = render_function_literal(FunctionLiteral {
                    parameters: "gleam_target, gleam_callback",
                    body: &return_body,
                });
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

    pub(super) fn render_task_spawn(
        &mut self,
        function: TaskSpawnFunction,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let run = self.expect_one_argument(arguments, site)?;
        let run_expression = self.materialize_gleam_argument(&run.value);
        let task_function = format!("task.{}", <&'static str>::from(function));
        if is_luau_identifier(&run_expression) {
            let closure_body = format!("return {run_expression}(nil)");
            let closure = render_function_literal(FunctionLiteral {
                parameters: "",
                body: &closure_body,
            });
            return Ok(match site.position {
                EmitPosition::Statement => format!("{task_function}({closure})"),
                EmitPosition::Expression => format!("({task_function}({closure}))"),
            });
        }
        let closure = render_function_literal(FunctionLiteral {
            parameters: "",
            body: "return gleam_run(nil)",
        });
        Ok(match site.position {
            EmitPosition::Statement => {
                let body =
                    format!("local gleam_run = {run_expression}\n{task_function}({closure})");
                format!("do\n{}\nend", indent_lines(&body))
            }
            EmitPosition::Expression => {
                let wrapper_body = format!("return {task_function}({closure})");
                let wrapper = render_function_literal(FunctionLiteral {
                    parameters: "gleam_run",
                    body: &wrapper_body,
                });
                format!("({wrapper})({run_expression})")
            }
        })
    }

    pub(super) fn render_task_delay(
        &mut self,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let (seconds, run) = self.expect_two_arguments(arguments, site)?;
        let seconds_expression = self.materialize_gleam_argument(&seconds.value);
        let run_expression = self.materialize_gleam_argument(&run.value);
        if is_luau_identifier(&run_expression) {
            let closure_body = format!("return {run_expression}(nil)");
            let closure = render_function_literal(FunctionLiteral {
                parameters: "",
                body: &closure_body,
            });
            return Ok(match site.position {
                EmitPosition::Statement => format!("task.delay({seconds_expression}, {closure})"),
                EmitPosition::Expression => {
                    format!("(task.delay({seconds_expression}, {closure}))")
                }
            });
        }
        let closure = render_function_literal(FunctionLiteral {
            parameters: "",
            body: "return gleam_run(nil)",
        });
        Ok(match site.position {
            EmitPosition::Statement => {
                let body = format!(
                    "local gleam_seconds = {seconds_expression}\nlocal gleam_run = {run_expression}\ntask.delay(gleam_seconds, {closure})"
                );
                format!("do\n{}\nend", indent_lines(&body))
            }
            EmitPosition::Expression => {
                let wrapper_body = format!("return task.delay(gleam_seconds, {closure})");
                let wrapper = render_function_literal(FunctionLiteral {
                    parameters: "gleam_seconds, gleam_run",
                    body: &wrapper_body,
                });
                format!("({wrapper})({seconds_expression}, {run_expression})")
            }
        })
    }

    pub(super) fn render_event_connection(
        &mut self,
        event_suffix: &str,
        method: ConnectionMethod,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let (receiver, callback) = self.expect_two_arguments(arguments, site)?;
        let receiver_expression = self.materialize_gleam_argument(&receiver.value);
        let callback_expression = self.materialize_gleam_argument(&callback.value);
        let conversions = classify_callback_parameters(callback.value_type.clone());
        Ok(
            self.render_receiver_callback_binding(&ReceiverCallbackBinding {
                receiver: &receiver_expression,
                callback: &callback_expression,
                wrapper: callback_parameters_wrapper(&conversions),
                action: ReceiverCallbackAction::EventConnect {
                    event_suffix,
                    connect_method: method.name,
                },
                position: site.position,
            }),
        )
    }

    pub(super) fn render_event_wait(
        &mut self,
        event_name: &str,
        return_kind: EventWaitReturn,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let receiver = self.expect_one_argument(arguments, site)?;
        let receiver_expression = self.materialize_gleam_argument(&receiver.value);
        let call_suffix = format!("{}:Wait()", render_member_suffix(event_name));
        match site.position {
            EmitPosition::Statement => Ok(render_receiver_call_statement(ReceiverCall {
                receiver: &receiver_expression,
                call_suffix: &call_suffix,
            })),
            EmitPosition::Expression => {
                let raw_call = format!("{}{call_suffix}", render_receiver(&receiver_expression));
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

    pub(super) fn render_signal_wait(
        &mut self,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let signal = self.expect_one_argument(arguments, site)?;
        let signal_expression = self.materialize_gleam_argument(&signal.value);
        match site.position {
            EmitPosition::Statement => Ok(render_receiver_call_statement(ReceiverCall {
                receiver: &signal_expression,
                call_suffix: ":Wait()",
            })),
            EmitPosition::Expression => {
                let raw_call = format!("{}:Wait()", render_receiver(&signal_expression));
                Ok(self.render_native_return(&raw_call, site.return_type.clone()))
            }
        }
    }

    pub(super) fn render_property_changed_connect(
        &mut self,
        property_name: &str,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let (receiver, callback) = self.expect_two_arguments(arguments, site)?;
        let receiver_expression = self.materialize_gleam_argument(&receiver.value);
        let callback_expression = self.materialize_gleam_argument(&callback.value);
        let helper = self.insert_roblox_runtime(RobloxRuntimeHelper::PropertyChanged);
        let quoted_property = quote_string(property_name);
        let conversions = classify_callback_parameters(callback.value_type.clone());
        Ok(
            self.render_receiver_callback_binding(&ReceiverCallbackBinding {
                receiver: &receiver_expression,
                callback: &callback_expression,
                wrapper: callback_parameters_wrapper(&conversions),
                action: ReceiverCallbackAction::PropertyChanged {
                    helper,
                    quoted_property: &quoted_property,
                },
                position: site.position,
            }),
        )
    }
}
