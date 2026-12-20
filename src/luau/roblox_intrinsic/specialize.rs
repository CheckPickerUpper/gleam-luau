use std::sync::Arc;

use gleam_core::{
    ast::TypedFunction,
    type_::{Type, collapse_links},
};
use src_span::SrcSpan;

use super::{
    IntrinsicKey,
    lower::{ArityMismatch, CallSite, EmitPosition},
    marshal::{
        CallbackSignature, LoweredArgument, LoweredArgumentValue, NativeValueConversion,
        TupleReturnPlan, classify_callback_parameters, classify_callback_signature,
        classify_native_value, classify_tuple_return, needs_native_conversion,
        option_from_luau_helper, option_to_luau_helper, property_set_conversion,
    },
    runtime::RobloxRuntimeHelper,
    spec::{
        EventWaitReturn, IndexedIntrinsic, IntrinsicLowering, IntrinsicStatementForm, MethodReturn,
        PropertyIntrinsic, RobloxIntrinsic, YieldPosition, statement_form, yield_position,
    },
};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{
        lower::ModuleEmitter,
        module_model::{FunctionParameterForm, MAX_DIRECT_FUNCTION_PARAMS},
        syntax::{FunctionLiteral, render_function_literal},
    },
};

#[derive(PartialEq, Eq)]
enum ReturnMarshallingPlan {
    Fixed,
    Single(NativeValueConversion),
    OptionHelper(RobloxRuntimeHelper),
    Tuple(TupleReturnPlan),
}

#[derive(PartialEq, Eq)]
enum PropertyMarshallingPlan {
    Fixed,
    GetOption(RobloxRuntimeHelper),
    GetArray(NativeValueConversion),
    Set(NativeValueConversion),
    SetOption(RobloxRuntimeHelper),
    CallbackSet(CallbackSignature),
}

#[derive(PartialEq, Eq)]
enum IntrinsicMarshallingPlan {
    Fixed,
    Property(PropertyMarshallingPlan),
    CallbackParameters(Vec<NativeValueConversion>),
    ArgumentsAndReturn {
        arguments: Vec<NativeValueConversion>,
        return_plan: ReturnMarshallingPlan,
    },
}

#[must_use]
fn strip_yield_slice<T>(parameters: &[T], position: YieldPosition) -> Option<&[T]> {
    match position {
        YieldPosition::NoYield => Some(parameters),
        YieldPosition::Leading => parameters.split_first().map(|(_, rest)| rest),
        YieldPosition::Trailing => parameters.split_last().map(|(_, rest)| rest),
    }
}

#[must_use]
fn synthetic_parameter_form(arity: usize) -> FunctionParameterForm {
    if arity > MAX_DIRECT_FUNCTION_PARAMS {
        return FunctionParameterForm::Varargs;
    }
    let names = (0..arity)
        .map(|index| format!("gleam_param_{index}"))
        .collect::<Vec<_>>();
    let header = names.join(", ");
    FunctionParameterForm::Direct { header, names }
}

#[must_use]
fn extract_fn_signature(value_type: Arc<Type>) -> Option<(Vec<Arc<Type>>, Arc<Type>)> {
    let collapsed = collapse_links(value_type);
    match collapsed.as_ref() {
        Type::Fn { arguments, return_ } => Some((arguments.clone(), return_.clone())),
        Type::Named { .. } | Type::Tuple { .. } | Type::Var { .. } => None,
    }
}

#[must_use]
fn is_function_named(function: &TypedFunction, member: &str) -> bool {
    match &function.name {
        Some((_, name)) => name.as_str() == member,
        None => false,
    }
}

#[must_use]
fn property_marshalling_plan(
    property: PropertyIntrinsic<'_>,
    effective: &[Arc<Type>],
    return_type: &Arc<Type>,
) -> PropertyMarshallingPlan {
    match property {
        PropertyIntrinsic::Get { .. } => PropertyMarshallingPlan::Fixed,
        PropertyIntrinsic::GetArray { .. } => {
            PropertyMarshallingPlan::GetArray(classify_native_value(return_type.clone()))
        }
        PropertyIntrinsic::GetOption { .. } => {
            PropertyMarshallingPlan::GetOption(option_from_luau_helper(return_type.clone()))
        }
        PropertyIntrinsic::Set { .. } => {
            let conversion = match effective.get(1) {
                Some(value_type) => property_set_conversion(value_type.clone()),
                None => NativeValueConversion::Direct,
            };
            PropertyMarshallingPlan::Set(conversion)
        }
        PropertyIntrinsic::SetOption { .. } => {
            let helper = match effective.get(1) {
                Some(value_type) => option_to_luau_helper(value_type.clone()),
                None => RobloxRuntimeHelper::FromOption,
            };
            PropertyMarshallingPlan::SetOption(helper)
        }
        PropertyIntrinsic::CallbackSet { .. } => {
            let Some(callback_type) = effective.get(1) else {
                return PropertyMarshallingPlan::Fixed;
            };
            let signature = classify_callback_signature(callback_type.clone());
            if signature.needs_wrapping() {
                return PropertyMarshallingPlan::CallbackSet(signature);
            }
            PropertyMarshallingPlan::Fixed
        }
    }
}

#[must_use]
fn intrinsic_marshalling_plan(
    intrinsic: RobloxIntrinsic<'_>,
    arguments: &[Arc<Type>],
    return_type: &Arc<Type>,
) -> IntrinsicMarshallingPlan {
    let Some(effective) = strip_yield_slice(arguments, yield_position(intrinsic)) else {
        return IntrinsicMarshallingPlan::Fixed;
    };
    match intrinsic {
        RobloxIntrinsic::Property(property) => IntrinsicMarshallingPlan::Property(
            property_marshalling_plan(property, effective, return_type),
        ),
        RobloxIntrinsic::Method { return_kind, .. } => {
            let method_args = match effective.split_first() {
                Some((_, rest)) => rest.iter().cloned().map(classify_native_value).collect(),
                None => Vec::new(),
            };
            let return_plan = match return_kind {
                MethodReturn::Direct => ReturnMarshallingPlan::Fixed,
                MethodReturn::Array => {
                    ReturnMarshallingPlan::Single(classify_native_value(return_type.clone()))
                }
                MethodReturn::Optional => ReturnMarshallingPlan::OptionHelper(
                    option_from_luau_helper(return_type.clone()),
                ),
                MethodReturn::Tuple => {
                    ReturnMarshallingPlan::Tuple(classify_tuple_return(return_type.clone()))
                }
            };
            IntrinsicMarshallingPlan::ArgumentsAndReturn {
                arguments: method_args,
                return_plan,
            }
        }
        RobloxIntrinsic::GlobalCall { .. } => IntrinsicMarshallingPlan::ArgumentsAndReturn {
            arguments: effective
                .iter()
                .cloned()
                .map(classify_native_value)
                .collect(),
            return_plan: ReturnMarshallingPlan::Fixed,
        },
        RobloxIntrinsic::EventConnect { .. }
        | RobloxIntrinsic::EventOnce { .. }
        | RobloxIntrinsic::PropertyChangedConnect { .. }
        | RobloxIntrinsic::SignalConnect
        | RobloxIntrinsic::SignalOnce => {
            let Some(callback_type) = effective.get(1) else {
                return IntrinsicMarshallingPlan::Fixed;
            };
            let conversions = classify_callback_parameters(callback_type.clone());
            if conversions.iter().copied().any(needs_native_conversion) {
                return IntrinsicMarshallingPlan::CallbackParameters(conversions);
            }
            IntrinsicMarshallingPlan::Fixed
        }
        RobloxIntrinsic::EventWait { return_kind, .. } => {
            let return_plan = match return_kind {
                EventWaitReturn::Direct => {
                    ReturnMarshallingPlan::Single(classify_native_value(return_type.clone()))
                }
                EventWaitReturn::Tuple => {
                    ReturnMarshallingPlan::Tuple(classify_tuple_return(return_type.clone()))
                }
            };
            IntrinsicMarshallingPlan::ArgumentsAndReturn {
                arguments: Vec::new(),
                return_plan,
            }
        }
        RobloxIntrinsic::SignalWait => IntrinsicMarshallingPlan::ArgumentsAndReturn {
            arguments: Vec::new(),
            return_plan: ReturnMarshallingPlan::Single(classify_native_value(return_type.clone())),
        },
        RobloxIntrinsic::ZeroArity(_)
        | RobloxIntrinsic::TaskSpawn { .. }
        | RobloxIntrinsic::TaskDelay
        | RobloxIntrinsic::Narrowing(_)
        | RobloxIntrinsic::Cell(_)
        | RobloxIntrinsic::Operator(_)
        | RobloxIntrinsic::InsertRecord(_)
        | RobloxIntrinsic::Pcall { .. }
        | RobloxIntrinsic::Identity
        | RobloxIntrinsic::Array(_) => IntrinsicMarshallingPlan::Fixed,
    }
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(in crate::luau) fn try_lower_intrinsic_value(
        &mut self,
        key: IntrinsicKey<'_>,
        value_type: Arc<Type>,
        location: SrcSpan,
    ) -> Result<Option<String>, CompileModuleError> {
        let Some(entry) = self.source.intrinsics.find(key) else {
            return Ok(None);
        };
        let intrinsic = match entry.lowering {
            IntrinsicLowering::Operands(intrinsic) => intrinsic,
            IntrinsicLowering::NativeReturns => {
                return Err(self.refuse(location, LuauRefusal::NativeReturnsRequiresLiteral));
            }
        };
        let instantiated_type = collapse_links(value_type);
        let Type::Fn {
            arguments: use_arguments,
            return_: use_return,
        } = instantiated_type.as_ref()
        else {
            return Ok(None);
        };
        let Some((declared_arguments, declared_return)) = self.find_declared_member_signature(key)
        else {
            return Ok(None);
        };
        let declared_plan =
            intrinsic_marshalling_plan(intrinsic, &declared_arguments, &declared_return);
        let use_plan = intrinsic_marshalling_plan(intrinsic, use_arguments, use_return);
        if declared_plan == use_plan {
            return Ok(None);
        }
        let parameter_form = synthetic_parameter_form(use_arguments.len());
        let body = self.lower_intrinsic_body_for_types(
            intrinsic,
            entry.directive,
            use_arguments,
            use_return.clone(),
            &parameter_form,
            location,
        )?;
        let parameters = match &parameter_form {
            FunctionParameterForm::Direct { header, .. } => header.as_str(),
            FunctionParameterForm::Varargs => "...",
        };
        Ok(Some(render_function_literal(FunctionLiteral {
            parameters,
            body: &body,
        })))
    }

    fn find_declared_member_signature(
        &self,
        key: IntrinsicKey<'_>,
    ) -> Option<(Vec<Arc<Type>>, Arc<Type>)> {
        if key.module == self.source.module.name.as_str() {
            if let Some(function) = self
                .source
                .module
                .ast
                .definitions
                .functions
                .iter()
                .find(|function| is_function_named(function, key.member))
            {
                let arguments = function
                    .arguments
                    .iter()
                    .map(|argument| argument.type_.clone())
                    .collect();
                return Some((arguments, function.return_type.clone()));
            }
            let constant = self
                .source
                .module
                .ast
                .definitions
                .constants
                .iter()
                .find(|constant| constant.name.as_str() == key.member)?;
            return extract_fn_signature(constant.type_.clone());
        }
        let interface = self.source.checked.module_interfaces.get(key.module)?;
        let constructor = interface.values.get(key.member)?;
        extract_fn_signature(constructor.type_.clone())
    }

    pub(in crate::luau) fn lower_intrinsic_function_body(
        &mut self,
        entry: IndexedIntrinsic<'module>,
        function: &'module TypedFunction,
        parameter_form: &FunctionParameterForm,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let intrinsic = match entry.lowering {
            IntrinsicLowering::Operands(intrinsic) => intrinsic,
            IntrinsicLowering::NativeReturns => {
                return Err(self.refuse(location, LuauRefusal::NativeReturnsRequiresLiteral));
            }
        };
        let argument_types = function
            .arguments
            .iter()
            .map(|argument| argument.type_.clone())
            .collect::<Vec<_>>();
        self.lower_intrinsic_body_for_types(
            intrinsic,
            entry.directive,
            &argument_types,
            function.return_type.clone(),
            parameter_form,
            location,
        )
    }

    fn lower_intrinsic_body_for_types(
        &mut self,
        intrinsic: RobloxIntrinsic<'module>,
        directive: &'module str,
        argument_types: &[Arc<Type>],
        return_type: Arc<Type>,
        parameter_form: &FunctionParameterForm,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let parameters = match parameter_form {
            FunctionParameterForm::Direct { names, .. } => names
                .iter()
                .cloned()
                .zip(argument_types)
                .map(|(expression, argument_type)| LoweredArgument {
                    value: LoweredArgumentValue::Expression(expression),
                    value_type: argument_type.clone(),
                })
                .collect::<Vec<_>>(),
            FunctionParameterForm::Varargs => argument_types
                .iter()
                .enumerate()
                .map(|(index, argument_type)| LoweredArgument {
                    value: LoweredArgumentValue::Expression(format!("gleam_args[{}]", index + 1)),
                    value_type: argument_type.clone(),
                })
                .collect::<Vec<_>>(),
        };
        let yield_slot = yield_position(intrinsic);
        let Some(effective) = strip_yield_slice(&parameters, yield_slot) else {
            return Err(self.refuse_arity(ArityMismatch {
                location,
                directive,
                expected: "at least 1",
                actual: 0,
            }));
        };
        let body = match statement_form(intrinsic) {
            IntrinsicStatementForm::NilMutation => {
                let site = CallSite {
                    directive,
                    position: EmitPosition::Statement,
                    location,
                    return_type,
                };
                let statement = self.render_intrinsic_without_yield(intrinsic, effective, &site)?;
                format!("{statement}\nreturn nil")
            }
            IntrinsicStatementForm::ExpressionOnly | IntrinsicStatementForm::Statement => {
                let site = CallSite {
                    directive,
                    position: EmitPosition::Expression,
                    location,
                    return_type,
                };
                let expression =
                    self.render_intrinsic_without_yield(intrinsic, effective, &site)?;
                format!("return {expression}")
            }
        };
        match parameter_form {
            FunctionParameterForm::Direct { .. } => Ok(body),
            FunctionParameterForm::Varargs => Ok(format!("local gleam_args = {{ ... }}\n{body}")),
        }
    }
}
