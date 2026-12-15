use std::sync::Arc;

use gleam_core::type_::{Type, collapse_links};

use super::runtime::RobloxRuntimeHelper;
use crate::luau::{ModuleEmitter, RuntimeFunction, render_function_literal};

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum NativeValueConversion {
    Direct,
    Option,
    List,
    OptionList,
}

pub(super) struct LoweredArgument {
    pub(super) expression: String,
    pub(super) value_type: Arc<Type>,
}

enum CallbackReturnConversion {
    Value(NativeValueConversion),
    Tuple(Vec<NativeValueConversion>),
}

pub(super) struct CallbackSignature {
    parameters: Vec<NativeValueConversion>,
    return_conversion: CallbackReturnConversion,
}

struct WrappedCallbackCall {
    parameters: String,
    call: String,
}

impl CallbackSignature {
    #[must_use]
    pub(super) fn needs_wrapping(&self) -> bool {
        let parameters_need_wrapping = self.parameters.iter().copied().any(needs_native_conversion);
        let return_needs_wrapping = match &self.return_conversion {
            CallbackReturnConversion::Value(conversion) => needs_native_conversion(*conversion),
            CallbackReturnConversion::Tuple(_) => true,
        };
        parameters_need_wrapping || return_needs_wrapping
    }
}

#[must_use]
fn classify_native_value(value_type: Arc<Type>) -> NativeValueConversion {
    let resolved = collapse_links(value_type);
    match resolved.list_type() {
        Some(_) => NativeValueConversion::List,
        None => match resolved.as_ref() {
            Type::Named {
                module,
                name,
                arguments,
                ..
            } if module == "gleam/option" && name == "Option" => match arguments.as_slice() {
                [inner] => match collapse_links(inner.clone()).list_type() {
                    Some(_) => NativeValueConversion::OptionList,
                    None => NativeValueConversion::Option,
                },
                [] | [_, _, ..] => NativeValueConversion::Direct,
            },
            Type::Named { .. } | Type::Fn { .. } | Type::Tuple { .. } | Type::Var { .. } => {
                NativeValueConversion::Direct
            }
        },
    }
}

#[must_use]
pub(super) fn classify_callback_parameters(callback_type: Arc<Type>) -> Vec<NativeValueConversion> {
    let resolved = collapse_links(callback_type);
    match resolved.as_ref() {
        Type::Fn { arguments, .. } => arguments
            .iter()
            .cloned()
            .map(classify_native_value)
            .collect(),
        Type::Named { .. } | Type::Tuple { .. } | Type::Var { .. } => Vec::new(),
    }
}

#[must_use]
fn classify_callback_return(return_type: Arc<Type>) -> CallbackReturnConversion {
    let resolved = collapse_links(return_type);
    match resolved.as_ref() {
        Type::Tuple { elements } => CallbackReturnConversion::Tuple(
            elements
                .iter()
                .cloned()
                .map(classify_native_value)
                .collect(),
        ),
        Type::Named { .. } | Type::Fn { .. } | Type::Var { .. } => {
            CallbackReturnConversion::Value(classify_native_value(resolved))
        }
    }
}

#[must_use]
pub(super) fn classify_callback_signature(callback_type: Arc<Type>) -> CallbackSignature {
    let resolved = collapse_links(callback_type);
    match resolved.as_ref() {
        Type::Fn {
            arguments,
            return_: return_type,
        } => CallbackSignature {
            parameters: arguments
                .iter()
                .cloned()
                .map(classify_native_value)
                .collect(),
            return_conversion: classify_callback_return(return_type.clone()),
        },
        Type::Named { .. } | Type::Tuple { .. } | Type::Var { .. } => CallbackSignature {
            parameters: Vec::new(),
            return_conversion: CallbackReturnConversion::Value(NativeValueConversion::Direct),
        },
    }
}

#[must_use]
pub(super) fn needs_native_conversion(conversion: NativeValueConversion) -> bool {
    match conversion {
        NativeValueConversion::Direct => false,
        NativeValueConversion::Option
        | NativeValueConversion::List
        | NativeValueConversion::OptionList => true,
    }
}

#[must_use]
pub(super) fn option_from_luau_helper(value_type: Arc<Type>) -> RobloxRuntimeHelper {
    match classify_native_value(value_type) {
        NativeValueConversion::OptionList => RobloxRuntimeHelper::OptionArrayToList,
        NativeValueConversion::Direct
        | NativeValueConversion::Option
        | NativeValueConversion::List => RobloxRuntimeHelper::Option,
    }
}

#[must_use]
pub(super) fn option_to_luau_helper(value_type: Arc<Type>) -> RobloxRuntimeHelper {
    match classify_native_value(value_type) {
        NativeValueConversion::OptionList => RobloxRuntimeHelper::FromOptionListToArray,
        NativeValueConversion::Direct
        | NativeValueConversion::Option
        | NativeValueConversion::List => RobloxRuntimeHelper::FromOption,
    }
}

impl ModuleEmitter<'_, '_> {
    pub(super) fn convert_native_arguments(&mut self, arguments: &[LoweredArgument]) -> String {
        arguments
            .iter()
            .map(|argument| {
                let conversion = classify_native_value(argument.value_type.clone());
                self.render_gleam_to_luau_value(&argument.expression, conversion)
            })
            .collect::<Vec<_>>()
            .join(", ")
    }

    pub(super) fn convert_property_value(&mut self, argument: &LoweredArgument) -> String {
        match classify_native_value(argument.value_type.clone()) {
            NativeValueConversion::List => {
                self.call_runtime_one(RobloxRuntimeHelper::ListToArray, &argument.expression)
            }
            NativeValueConversion::Direct
            | NativeValueConversion::Option
            | NativeValueConversion::OptionList => argument.expression.clone(),
        }
    }

    pub(super) fn render_native_return(
        &mut self,
        raw_call: &str,
        return_type: Arc<Type>,
    ) -> String {
        let single_call = format!("({raw_call})");
        self.render_luau_to_gleam_value(&single_call, classify_native_value(return_type))
    }

    pub(super) fn render_native_tuple_return(
        &mut self,
        raw_call: &str,
        return_type: Arc<Type>,
    ) -> String {
        let resolved = collapse_links(return_type);
        let conversions = match resolved.as_ref() {
            Type::Tuple { elements } => elements
                .iter()
                .cloned()
                .map(classify_native_value)
                .collect::<Vec<_>>(),
            Type::Named { .. } | Type::Fn { .. } | Type::Var { .. } => Vec::new(),
        };
        if !conversions.iter().copied().any(needs_native_conversion) {
            return self.call_runtime_one(RobloxRuntimeHelper::PackTuple, raw_call);
        }
        let parameters = (0..conversions.len())
            .map(|index| format!("gleam_r_{index}"))
            .collect::<Vec<_>>()
            .join(", ");
        let converted_slots = conversions
            .iter()
            .enumerate()
            .map(|(index, conversion)| {
                let slot = format!("gleam_r_{index}");
                self.render_luau_to_gleam_value(&slot, *conversion)
            })
            .collect::<Vec<_>>()
            .join(", ");
        let function =
            render_function_literal(&parameters, &format!("return {{ {converted_slots} }}"));
        format!("({function})({raw_call})")
    }

    pub(super) fn render_wrapped_callback(
        &mut self,
        callback_name: &str,
        conversions: &[NativeValueConversion],
    ) -> String {
        let wrapped = self.render_wrapped_callback_call(callback_name, conversions);
        render_function_literal(&wrapped.parameters, &format!("return {}", wrapped.call))
    }

    pub(super) fn render_wrapped_callback_with_return(
        &mut self,
        callback_name: &str,
        signature: &CallbackSignature,
    ) -> String {
        let wrapped = self.render_wrapped_callback_call(callback_name, &signature.parameters);
        let body = match &signature.return_conversion {
            CallbackReturnConversion::Value(conversion) => {
                let converted = self.render_gleam_to_luau_value(&wrapped.call, *conversion);
                format!("return {converted}")
            }
            CallbackReturnConversion::Tuple(elements) if elements.is_empty() => {
                format!("local _ = {}\nreturn", wrapped.call)
            }
            CallbackReturnConversion::Tuple(elements) => {
                let return_values = elements
                    .iter()
                    .enumerate()
                    .map(|(index, conversion)| {
                        let slot = format!("gleam_result[{}]", index + 1);
                        self.render_gleam_to_luau_value(&slot, *conversion)
                    })
                    .collect::<Vec<_>>()
                    .join(", ");
                format!(
                    "local gleam_result = {}\nreturn {return_values}",
                    wrapped.call
                )
            }
        };
        render_function_literal(&wrapped.parameters, &body)
    }

    fn render_wrapped_callback_call(
        &mut self,
        callback_name: &str,
        conversions: &[NativeValueConversion],
    ) -> WrappedCallbackCall {
        let parameters = (0..conversions.len())
            .map(|index| format!("gleam_arg_{index}"))
            .collect::<Vec<_>>()
            .join(", ");
        let converted_arguments = conversions
            .iter()
            .enumerate()
            .map(|(index, conversion)| {
                let parameter = format!("gleam_arg_{index}");
                self.render_luau_to_gleam_value(&parameter, *conversion)
            })
            .collect::<Vec<_>>()
            .join(", ");
        WrappedCallbackCall {
            parameters,
            call: format!("{callback_name}({converted_arguments})"),
        }
    }

    fn render_luau_to_gleam_value(
        &mut self,
        value: &str,
        conversion: NativeValueConversion,
    ) -> String {
        match conversion {
            NativeValueConversion::Direct => value.to_owned(),
            NativeValueConversion::Option => {
                self.call_runtime_one(RobloxRuntimeHelper::Option, value)
            }
            NativeValueConversion::List => {
                self.call_runtime_one(RobloxRuntimeHelper::ArrayToList, value)
            }
            NativeValueConversion::OptionList => {
                self.call_runtime_one(RobloxRuntimeHelper::OptionArrayToList, value)
            }
        }
    }

    fn render_gleam_to_luau_value(
        &mut self,
        value: &str,
        conversion: NativeValueConversion,
    ) -> String {
        match conversion {
            NativeValueConversion::Direct => value.to_owned(),
            NativeValueConversion::Option => {
                self.call_runtime_one(RobloxRuntimeHelper::FromOption, value)
            }
            NativeValueConversion::List => {
                self.call_runtime_one(RobloxRuntimeHelper::ListToArray, value)
            }
            NativeValueConversion::OptionList => {
                self.call_runtime_one(RobloxRuntimeHelper::FromOptionListToArray, value)
            }
        }
    }

    pub(super) fn insert_roblox_runtime(&mut self, helper: RobloxRuntimeHelper) -> &'static str {
        self.runtime_functions
            .insert(RuntimeFunction::Roblox(helper));
        helper.name()
    }

    pub(super) fn call_runtime_one(
        &mut self,
        helper: RobloxRuntimeHelper,
        argument: &str,
    ) -> String {
        let name = self.insert_roblox_runtime(helper);
        format!("{name}({argument})")
    }
}
