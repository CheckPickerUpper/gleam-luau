use std::{borrow::Cow, sync::Arc};

use gleam_core::{
    ast::TypedExpr,
    type_::{Type, collapse_links},
};

use super::runtime::{RobloxRuntimeHelper, roblox_runtime_helper_name};
use crate::luau::{
    lower::ModuleEmitter,
    shared_runtime::RuntimeFunction,
    syntax::{FunctionLiteral, render_function_literal, render_tuple_literal},
    variant_representation::{
        render_standard_variant_value, render_standard_variant_without_fields, variant_constructor,
    },
};
use crate::{
    roblox_bindings::{FoundationPreludeType, TYPES_MODULE_PATH},
    variant_layout::StandardVariant,
};

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum NativeValueConversion {
    Direct,
    Optional,
    List,
    OptionList,
    /// A `roblox/types.Array`: the Luau array itself, frozen when Roblox hands it over.
    Array,
    OptionArray,
}

/// The Gleam type that holds a Luau array.
#[derive(Clone, Copy)]
enum ArrayHolder {
    /// A Gleam list, built by copying the array.
    List,
    /// A `roblox/types.Array`, the array itself.
    Array,
}

pub(super) enum ParsedArgument<'module> {
    Expression(&'module TypedExpr),
    LiteralOptionNone,
    LiteralOptionSome(&'module TypedExpr),
}

pub(super) enum LoweredArgumentValue {
    Expression(String),
    LiteralOptionNone,
    LiteralOptionSome(String),
}

pub(super) struct LoweredArgument {
    pub(super) value: LoweredArgumentValue,
    pub(super) value_type: Arc<Type>,
}

#[must_use]
pub(super) fn parse_argument(expression: &TypedExpr) -> ParsedArgument<'_> {
    match classify_native_value(expression.type_()) {
        NativeValueConversion::Optional
        | NativeValueConversion::OptionList
        | NativeValueConversion::OptionArray => {}
        NativeValueConversion::Direct
        | NativeValueConversion::List
        | NativeValueConversion::Array => {
            return ParsedArgument::Expression(expression);
        }
    }
    if let Some(constructor) = variant_constructor(expression)
        && constructor.name == "None"
        && constructor.index == 1
        && constructor.arity == 0
    {
        return ParsedArgument::LiteralOptionNone;
    }
    if let TypedExpr::Call { fun, arguments, .. } = expression
        && let [inner] = arguments.as_slice()
        && let Some(constructor) = variant_constructor(fun)
        && constructor.name == "Some"
        && constructor.index == 0
        && constructor.arity == 1
    {
        return ParsedArgument::LiteralOptionSome(&inner.value);
    }
    ParsedArgument::Expression(expression)
}

#[must_use]
fn gleam_argument_expression(value: &LoweredArgumentValue) -> Cow<'_, str> {
    match value {
        LoweredArgumentValue::Expression(expression) => Cow::Borrowed(expression.as_str()),
        LoweredArgumentValue::LiteralOptionNone => Cow::Owned(
            render_standard_variant_without_fields(StandardVariant::OptionNone),
        ),
        LoweredArgumentValue::LiteralOptionSome(inner) => Cow::Owned(
            render_standard_variant_value(StandardVariant::OptionSome, inner),
        ),
    }
}

#[derive(PartialEq, Eq)]
enum CallbackReturnConversion {
    Value(NativeValueConversion),
    Tuple(Vec<NativeValueConversion>),
}

#[derive(PartialEq, Eq)]
pub(super) struct CallbackSignature {
    parameters: Vec<NativeValueConversion>,
    return_conversion: CallbackReturnConversion,
}

#[derive(PartialEq, Eq)]
pub(super) enum TupleReturnPlan {
    Dynamic,
    Direct { arity: usize },
    Converted(Vec<NativeValueConversion>),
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
fn find_array_holder(value_type: &Type) -> Option<ArrayHolder> {
    match (value_type.list_type(), value_type) {
        (Some(_), _) => Some(ArrayHolder::List),
        (None, Type::Named { module, name, .. })
            if module == TYPES_MODULE_PATH
                && name == <&'static str>::from(FoundationPreludeType::Array) =>
        {
            Some(ArrayHolder::Array)
        }
        (None, Type::Named { .. } | Type::Fn { .. } | Type::Tuple { .. } | Type::Var { .. }) => {
            None
        }
    }
}

#[must_use]
pub(super) fn classify_native_value(value_type: Arc<Type>) -> NativeValueConversion {
    let resolved = collapse_links(value_type);
    match find_array_holder(&resolved) {
        Some(ArrayHolder::List) => NativeValueConversion::List,
        Some(ArrayHolder::Array) => NativeValueConversion::Array,
        None => match resolved.as_ref() {
            Type::Named {
                module,
                name,
                arguments,
                ..
            } if module == "gleam/option" && name == "Option" => match arguments.as_slice() {
                [inner] => match find_array_holder(&collapse_links(inner.clone())) {
                    Some(ArrayHolder::List) => NativeValueConversion::OptionList,
                    Some(ArrayHolder::Array) => NativeValueConversion::OptionArray,
                    None => NativeValueConversion::Optional,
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
        NativeValueConversion::Optional
        | NativeValueConversion::List
        | NativeValueConversion::OptionList
        | NativeValueConversion::Array
        | NativeValueConversion::OptionArray => true,
    }
}

#[must_use]
pub(super) fn classify_tuple_return(return_type: Arc<Type>) -> TupleReturnPlan {
    let resolved = collapse_links(return_type);
    let elements = match resolved.as_ref() {
        Type::Tuple { elements } => elements.as_slice(),
        Type::Named { .. } | Type::Fn { .. } | Type::Var { .. } => {
            return TupleReturnPlan::Dynamic;
        }
    };
    let conversions = elements
        .iter()
        .cloned()
        .map(classify_native_value)
        .collect::<Vec<_>>();
    if conversions.iter().copied().any(needs_native_conversion) {
        return TupleReturnPlan::Converted(conversions);
    }
    TupleReturnPlan::Direct {
        arity: elements.len(),
    }
}

#[must_use]
pub(super) fn option_from_luau_helper(value_type: Arc<Type>) -> RobloxRuntimeHelper {
    match classify_native_value(value_type) {
        NativeValueConversion::OptionList => RobloxRuntimeHelper::OptionArrayToList,
        NativeValueConversion::OptionArray => RobloxRuntimeHelper::OptionFreezeArray,
        NativeValueConversion::Direct
        | NativeValueConversion::Optional
        | NativeValueConversion::List
        | NativeValueConversion::Array => RobloxRuntimeHelper::ToOption,
    }
}

#[must_use]
pub(super) fn option_to_luau_helper(value_type: Arc<Type>) -> RobloxRuntimeHelper {
    match classify_native_value(value_type) {
        NativeValueConversion::OptionList => RobloxRuntimeHelper::FromOptionListToArray,
        NativeValueConversion::Direct
        | NativeValueConversion::Optional
        | NativeValueConversion::List
        | NativeValueConversion::Array
        | NativeValueConversion::OptionArray => RobloxRuntimeHelper::FromOption,
    }
}

#[must_use]
pub(super) fn property_set_conversion(value_type: Arc<Type>) -> NativeValueConversion {
    match classify_native_value(value_type) {
        NativeValueConversion::List => NativeValueConversion::List,
        NativeValueConversion::Direct
        | NativeValueConversion::Optional
        | NativeValueConversion::OptionList
        | NativeValueConversion::Array
        | NativeValueConversion::OptionArray => NativeValueConversion::Direct,
    }
}

impl ModuleEmitter<'_, '_> {
    pub(super) fn materialize_gleam_argument<'value>(
        &mut self,
        value: &'value LoweredArgumentValue,
    ) -> Cow<'value, str> {
        match value {
            LoweredArgumentValue::Expression(_) => {}
            LoweredArgumentValue::LiteralOptionNone
            | LoweredArgumentValue::LiteralOptionSome(_) => {
                self.runtime_functions.insert(RuntimeFunction::VariantMeta);
            }
        }
        gleam_argument_expression(value)
    }

    pub(super) fn convert_native_arguments(
        &mut self,
        arguments: &[LoweredArgument],
    ) -> Vec<String> {
        arguments
            .iter()
            .map(|argument| {
                let conversion = classify_native_value(argument.value_type.clone());
                match conversion {
                    NativeValueConversion::Direct | NativeValueConversion::Array => self
                        .materialize_gleam_argument(&argument.value)
                        .into_owned(),
                    NativeValueConversion::List => {
                        let expression = self.materialize_gleam_argument(&argument.value);
                        self.call_runtime_one(RobloxRuntimeHelper::ListToArray, &expression)
                    }
                    NativeValueConversion::Optional
                    | NativeValueConversion::OptionList
                    | NativeValueConversion::OptionArray => self.render_option_argument(argument),
                }
            })
            .collect()
    }

    pub(super) fn convert_option_argument(&mut self, argument: &LoweredArgument) -> String {
        self.render_option_argument(argument)
    }

    fn render_option_argument(&mut self, argument: &LoweredArgument) -> String {
        match &argument.value {
            LoweredArgumentValue::LiteralOptionNone => "nil".to_owned(),
            LoweredArgumentValue::LiteralOptionSome(inner) => {
                match classify_native_value(argument.value_type.clone()) {
                    NativeValueConversion::OptionList => {
                        self.call_runtime_one(RobloxRuntimeHelper::ListToArray, inner)
                    }
                    NativeValueConversion::Direct
                    | NativeValueConversion::Optional
                    | NativeValueConversion::List
                    | NativeValueConversion::Array
                    | NativeValueConversion::OptionArray => inner.clone(),
                }
            }
            LoweredArgumentValue::Expression(expression) => {
                let helper = option_to_luau_helper(argument.value_type.clone());
                self.call_runtime_one(helper, expression)
            }
        }
    }

    pub(super) fn convert_property_value(&mut self, argument: &LoweredArgument) -> String {
        let expression = self.materialize_gleam_argument(&argument.value);
        match property_set_conversion(argument.value_type.clone()) {
            NativeValueConversion::List => {
                self.call_runtime_one(RobloxRuntimeHelper::ListToArray, &expression)
            }
            NativeValueConversion::Direct
            | NativeValueConversion::Optional
            | NativeValueConversion::OptionList
            | NativeValueConversion::Array
            | NativeValueConversion::OptionArray => expression.into_owned(),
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
        let conversions = match classify_tuple_return(return_type) {
            TupleReturnPlan::Dynamic => {
                let helper = self.insert_roblox_runtime(RobloxRuntimeHelper::PackTuple);
                return format!("{helper}(nil, {raw_call})");
            }
            TupleReturnPlan::Direct { arity } => {
                let helper = self.insert_roblox_runtime(RobloxRuntimeHelper::PackTuple);
                return format!("{helper}({arity}, {raw_call})");
            }
            TupleReturnPlan::Converted(conversions) => conversions,
        };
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
        self.runtime_functions.insert(RuntimeFunction::Tuple);
        let tuple_value = render_tuple_literal(conversions.len(), &converted_slots);
        let body = format!("return {tuple_value}");
        let function = render_function_literal(FunctionLiteral {
            parameters: &parameters,
            body: &body,
        });
        format!("({function})({raw_call})")
    }

    pub(super) fn render_wrapped_callback(
        &mut self,
        callback_name: &str,
        conversions: &[NativeValueConversion],
    ) -> String {
        let wrapped = self.render_wrapped_callback_call(callback_name, conversions);
        let body = format!("return {}", wrapped.call);
        render_function_literal(FunctionLiteral {
            parameters: &wrapped.parameters,
            body: &body,
        })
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
        render_function_literal(FunctionLiteral {
            parameters: &wrapped.parameters,
            body: &body,
        })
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
            NativeValueConversion::Optional => {
                self.call_runtime_one(RobloxRuntimeHelper::ToOption, value)
            }
            NativeValueConversion::List => {
                self.call_runtime_one(RobloxRuntimeHelper::ArrayToList, value)
            }
            NativeValueConversion::OptionList => {
                self.call_runtime_one(RobloxRuntimeHelper::OptionArrayToList, value)
            }
            NativeValueConversion::Array => {
                self.call_runtime_one(RobloxRuntimeHelper::FreezeArray, value)
            }
            NativeValueConversion::OptionArray => {
                self.call_runtime_one(RobloxRuntimeHelper::OptionFreezeArray, value)
            }
        }
    }

    fn render_gleam_to_luau_value(
        &mut self,
        value: &str,
        conversion: NativeValueConversion,
    ) -> String {
        match conversion {
            NativeValueConversion::Direct | NativeValueConversion::Array => value.to_owned(),
            NativeValueConversion::Optional | NativeValueConversion::OptionArray => {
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
        roblox_runtime_helper_name(helper)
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
