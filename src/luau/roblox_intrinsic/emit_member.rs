use super::{
    lower::{
        ArityMismatch, AssignmentSlot, AssignmentTarget, CallSite, EmitPosition, ReceiverCall,
        ThreeArguments, render_assignment, render_member_suffix, render_receiver,
        render_receiver_call_statement,
    },
    marshal::{LoweredArgument, option_from_luau_helper},
    runtime::{ArrayOperation, RobloxRuntimeHelper},
    spec::{
        CellIntrinsic, GlobalCallTarget, MethodReturn, NarrowingIntrinsic, OperatorIntrinsic,
        PropertyIntrinsic, YieldMode, ZeroArityIntrinsic, render_global_call_target,
    },
};
use crate::{
    CompileModuleError,
    luau::{
        lower::ModuleEmitter, syntax::quote_string,
        variant_representation::render_variant_field_access,
    },
    roblox_bindings::CLASS_TOKEN_NAME_LABEL,
    variant_layout::VariantFieldKey,
};

fn render_class_name(class_token: &str) -> String {
    render_variant_field_access(
        class_token,
        VariantFieldKey::Labelled {
            label: CLASS_TOKEN_NAME_LABEL,
        },
    )
}

#[derive(Clone, Copy)]
struct MemberAccess<'a> {
    receiver: &'a str,
    name: &'a str,
}

#[must_use]
fn render_member_access(access: MemberAccess<'_>) -> String {
    format!(
        "{}{}",
        render_receiver(access.receiver),
        render_member_suffix(access.name),
    )
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) fn render_zero_arity_intrinsic(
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
            ZeroArityIntrinsic::EmptyTable => Ok("({})".to_owned()),
        }
    }

    pub(super) fn render_property_intrinsic(
        &mut self,
        property: PropertyIntrinsic<'module>,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        match property {
            PropertyIntrinsic::Get { name } => {
                let receiver = self.expect_one_argument(arguments, site)?;
                let receiver_expression = self.materialize_gleam_argument(&receiver.value);
                Ok(render_member_access(MemberAccess {
                    receiver: &receiver_expression,
                    name,
                }))
            }
            PropertyIntrinsic::GetOption { name } => {
                let receiver = self.expect_one_argument(arguments, site)?;
                let receiver_expression = self.materialize_gleam_argument(&receiver.value);
                let access = render_member_access(MemberAccess {
                    receiver: &receiver_expression,
                    name,
                });
                let helper = option_from_luau_helper(site.return_type.clone());
                Ok(self.call_runtime_one(helper, &access))
            }
            PropertyIntrinsic::GetArray { name } => {
                let receiver = self.expect_one_argument(arguments, site)?;
                let receiver_expression = self.materialize_gleam_argument(&receiver.value);
                let access = render_member_access(MemberAccess {
                    receiver: &receiver_expression,
                    name,
                });
                Ok(self.render_native_return(&access, site.return_type.clone()))
            }
            PropertyIntrinsic::Set { name } => {
                let (receiver, value) = self.expect_two_arguments(arguments, site)?;
                let receiver_expression = self.materialize_gleam_argument(&receiver.value);
                let converted_value = self.convert_property_value(value);
                let suffix = render_member_suffix(name);
                Ok(render_assignment(
                    AssignmentTarget {
                        receiver: &receiver_expression,
                        slot: AssignmentSlot::MemberSuffix(&suffix),
                        value: &converted_value,
                    },
                    site.position,
                ))
            }
            PropertyIntrinsic::SetOption { name } => {
                let (receiver, option_value) = self.expect_two_arguments(arguments, site)?;
                let receiver_expression = self.materialize_gleam_argument(&receiver.value);
                let unwrapped = self.convert_option_argument(option_value);
                let suffix = render_member_suffix(name);
                Ok(render_assignment(
                    AssignmentTarget {
                        receiver: &receiver_expression,
                        slot: AssignmentSlot::MemberSuffix(&suffix),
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

    pub(super) fn render_narrowing_intrinsic(
        &mut self,
        narrowing: NarrowingIntrinsic,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        match narrowing {
            NarrowingIntrinsic::Narrow => {
                let (instance, class_token) = self.expect_two_arguments(arguments, site)?;
                let helper = self.insert_roblox_runtime(RobloxRuntimeHelper::Narrow);
                let instance_expression = self.materialize_gleam_argument(&instance.value);
                let class_token_expression = self.materialize_gleam_argument(&class_token.value);
                Ok(format!(
                    "{helper}({instance_expression}, {})",
                    render_class_name(&class_token_expression),
                ))
            }
            NarrowingIntrinsic::FindChildAs => {
                let ThreeArguments {
                    first: parent,
                    second: name,
                    third: class_token,
                } = self.expect_three_arguments(arguments, site)?;
                let helper = self.insert_roblox_runtime(RobloxRuntimeHelper::FindChildAs);
                let parent_expression = self.materialize_gleam_argument(&parent.value);
                let name_expression = self.materialize_gleam_argument(&name.value);
                let class_token_expression = self.materialize_gleam_argument(&class_token.value);
                Ok(format!(
                    "{helper}({parent_expression}, {name_expression}, {})",
                    render_class_name(&class_token_expression),
                ))
            }
            NarrowingIntrinsic::WaitChildAs => {
                let ThreeArguments {
                    first: parent,
                    second: name,
                    third: class_token,
                } = self.expect_three_arguments(arguments, site)?;
                let helper = self.insert_roblox_runtime(RobloxRuntimeHelper::WaitChildAs);
                let parent_expression = self.materialize_gleam_argument(&parent.value);
                let name_expression = self.materialize_gleam_argument(&name.value);
                let class_token_expression = self.materialize_gleam_argument(&class_token.value);
                Ok(format!(
                    "{helper}({parent_expression}, {name_expression}, {})",
                    render_class_name(&class_token_expression),
                ))
            }
            NarrowingIntrinsic::FindChildWhichIsA => {
                let ThreeArguments {
                    first: parent,
                    second: class_token,
                    third: recursive,
                } = self.expect_three_arguments(arguments, site)?;
                let parent_expression = self.materialize_gleam_argument(&parent.value);
                let class_token_expression = self.materialize_gleam_argument(&class_token.value);
                let recursive_expression = self.materialize_gleam_argument(&recursive.value);
                let call_suffix = format!(
                    ":FindFirstChildWhichIsA({}, {recursive_expression})",
                    render_class_name(&class_token_expression),
                );
                match site.position {
                    EmitPosition::Statement => Ok(render_receiver_call_statement(ReceiverCall {
                        receiver: &parent_expression,
                        call_suffix: &call_suffix,
                    })),
                    EmitPosition::Expression => {
                        let call =
                            format!("({}{call_suffix})", render_receiver(&parent_expression));
                        Ok(self.call_runtime_one(RobloxRuntimeHelper::ToOption, &call))
                    }
                }
            }
            NarrowingIntrinsic::FindAncestorWhichIsA => {
                let (child, class_token) = self.expect_two_arguments(arguments, site)?;
                let child_expression = self.materialize_gleam_argument(&child.value);
                let class_token_expression = self.materialize_gleam_argument(&class_token.value);
                let call_suffix = format!(
                    ":FindFirstAncestorWhichIsA({})",
                    render_class_name(&class_token_expression),
                );
                match site.position {
                    EmitPosition::Statement => Ok(render_receiver_call_statement(ReceiverCall {
                        receiver: &child_expression,
                        call_suffix: &call_suffix,
                    })),
                    EmitPosition::Expression => {
                        let call = format!("({}{call_suffix})", render_receiver(&child_expression));
                        Ok(self.call_runtime_one(RobloxRuntimeHelper::ToOption, &call))
                    }
                }
            }
        }
    }

    pub(super) fn render_cell_intrinsic(
        &mut self,
        cell: CellIntrinsic,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        match cell {
            CellIntrinsic::New => {
                let initial = self.expect_one_argument(arguments, site)?;
                let initial_expression = self.materialize_gleam_argument(&initial.value);
                Ok(format!(
                    "{{ value = {initial_expression}, state = \"idle\" }}"
                ))
            }
            CellIntrinsic::Get => {
                let target = self.expect_one_argument(arguments, site)?;
                let target_expression = self.materialize_gleam_argument(&target.value);
                Ok(format!("{}.value", render_receiver(&target_expression)))
            }
            CellIntrinsic::Update => {
                self.render_cell_step(RobloxRuntimeHelper::CellUpdate, arguments, site)
            }
            CellIntrinsic::UpdateWith => {
                self.render_cell_with_event(RobloxRuntimeHelper::CellUpdate, arguments, site)
            }
            CellIntrinsic::Transition => {
                self.render_cell_step(RobloxRuntimeHelper::CellTransition, arguments, site)
            }
            CellIntrinsic::TransitionWith => {
                self.render_cell_with_event(RobloxRuntimeHelper::CellTransition, arguments, site)
            }
        }
    }

    fn render_cell_step(
        &mut self,
        helper: RobloxRuntimeHelper,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let (target, callback) = self.expect_two_arguments(arguments, site)?;
        let name = self.insert_roblox_runtime(helper);
        let target_expression = self.materialize_gleam_argument(&target.value);
        let callback_expression = self.materialize_gleam_argument(&callback.value);
        Ok(format!(
            "{name}({target_expression}, {callback_expression})"
        ))
    }

    fn render_cell_with_event(
        &mut self,
        helper: RobloxRuntimeHelper,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let ThreeArguments {
            first: target,
            second: reducer,
            third: event,
        } = self.expect_three_arguments(arguments, site)?;
        let name = self.insert_roblox_runtime(helper);
        let target_expression = self.materialize_gleam_argument(&target.value);
        let reducer_expression = self.materialize_gleam_argument(&reducer.value);
        let event_expression = self.materialize_gleam_argument(&event.value);
        Ok(format!(
            "{name}({target_expression}, {reducer_expression}, {event_expression})"
        ))
    }

    pub(super) fn render_operator_intrinsic(
        &mut self,
        operator: OperatorIntrinsic,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        match operator {
            OperatorIntrinsic::Add => self.render_infix_operator("+", arguments, site),
            OperatorIntrinsic::Subtract => self.render_infix_operator("-", arguments, site),
            OperatorIntrinsic::Multiply => self.render_infix_operator("*", arguments, site),
            OperatorIntrinsic::Divide => self.render_infix_operator("/", arguments, site),
            OperatorIntrinsic::Index => {
                let (table, key) = self.expect_two_arguments(arguments, site)?;
                let table_expression = self.materialize_gleam_argument(&table.value);
                let key_expression = self.materialize_gleam_argument(&key.value);
                Ok(format!(
                    "({}[{key_expression}])",
                    render_receiver(&table_expression)
                ))
            }
            OperatorIntrinsic::Negate => self.render_prefix_operator("-", arguments, site),
            OperatorIntrinsic::Truthy => self.render_prefix_operator("not not ", arguments, site),
            OperatorIntrinsic::Invert => self.render_prefix_operator("not ", arguments, site),
        }
    }

    fn render_prefix_operator(
        &mut self,
        prefix: &str,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let operand = self.expect_one_argument(arguments, site)?;
        let operand_expression = self.materialize_gleam_argument(&operand.value);
        Ok(format!("({prefix}({operand_expression}))"))
    }

    fn render_infix_operator(
        &mut self,
        symbol: &str,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let (left, right) = self.expect_two_arguments(arguments, site)?;
        let left_expression = self.materialize_gleam_argument(&left.value);
        let right_expression = self.materialize_gleam_argument(&right.value);
        Ok(format!(
            "(({left_expression}) {symbol} ({right_expression}))"
        ))
    }

    pub(super) fn render_pcall(
        &mut self,
        yield_mode: YieldMode,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let run = self.expect_one_argument(arguments, site)?;
        let run_expression = self.materialize_gleam_argument(&run.value);
        let helper = match yield_mode {
            YieldMode::Synchronous => RobloxRuntimeHelper::Pcall,
            YieldMode::Yielding => RobloxRuntimeHelper::PcallYield,
        };
        Ok(self.call_runtime_one(helper, &run_expression))
    }

    pub(super) fn render_method(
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
        let receiver_expression = self.materialize_gleam_argument(&receiver.value);
        let converted_arguments = self.convert_native_arguments(method_arguments);
        let rendered_arguments = self.render_call_arguments(&converted_arguments);
        let call_suffix = format!(":{name}({rendered_arguments})");
        match site.position {
            EmitPosition::Statement => Ok(render_receiver_call_statement(ReceiverCall {
                receiver: &receiver_expression,
                call_suffix: &call_suffix,
            })),
            EmitPosition::Expression => {
                let raw_call = format!("{}{call_suffix}", render_receiver(&receiver_expression));
                let single_call = format!("({raw_call})");
                match return_kind {
                    MethodReturn::Direct => Ok(single_call),
                    MethodReturn::Optional => {
                        let helper = option_from_luau_helper(site.return_type.clone());
                        Ok(self.call_runtime_one(helper, &single_call))
                    }
                    MethodReturn::Array => {
                        Ok(self.render_native_return(&raw_call, site.return_type.clone()))
                    }
                    MethodReturn::Tuple => {
                        Ok(self.render_native_tuple_return(&raw_call, site.return_type.clone()))
                    }
                }
            }
        }
    }

    pub(super) fn render_global_call(
        &mut self,
        target: GlobalCallTarget<'_>,
        arguments: &[LoweredArgument],
        position: EmitPosition,
    ) -> String {
        let path = render_global_call_target(target);
        let converted_arguments = self.convert_native_arguments(arguments);
        let rendered_arguments = self.render_call_arguments(&converted_arguments);
        match position {
            EmitPosition::Statement => format!("{path}({rendered_arguments})"),
            EmitPosition::Expression => format!("({path}({rendered_arguments}))"),
        }
    }

    pub(super) fn render_array_operation(
        &mut self,
        operation: ArrayOperation,
        arguments: &[LoweredArgument],
        position: EmitPosition,
    ) -> String {
        let helper = self.insert_roblox_runtime(RobloxRuntimeHelper::Array(operation));
        let gleam_arguments = arguments
            .iter()
            .map(|argument| {
                self.materialize_gleam_argument(&argument.value)
                    .into_owned()
            })
            .collect::<Vec<_>>();
        let rendered_arguments = self.render_call_arguments(&gleam_arguments);
        match position {
            EmitPosition::Statement => format!("{helper}({rendered_arguments})"),
            EmitPosition::Expression => format!("({helper}({rendered_arguments}))"),
        }
    }

    pub(super) fn render_identity(
        &mut self,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let value = self.expect_one_argument(arguments, site)?;
        Ok(self.materialize_gleam_argument(&value.value).into_owned())
    }
}
