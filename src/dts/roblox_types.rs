use std::sync::Arc;

use ecow::EcoString;
use gleam_core::type_::{ModuleInterface, Type, TypeVar};

use super::{
    generic_scope::{SubstitutedType, TypeSubstitution},
    ts_identifiers::{ModuleIdentity, NamedTypeReference, QualifiedTypeName, is_roblox_module},
};
use crate::{
    roblox_bindings::{CLASS_TOKEN_NAME_LABEL, FoundationPreludeType},
    variant_layout::VARIANT_NAME_KEY,
};

/// The members every `ClassToken` type carries: its brand, its variant name and its class name.
/// `ClassToken`'s one constructor shares the type's name.
pub(super) fn class_token_fields() -> String {
    let variant_name = <&'static str>::from(FoundationPreludeType::ClassToken);
    format!(
        "readonly _gleam_class_token: never; readonly {VARIANT_NAME_KEY}: \"{variant_name}\"; readonly {CLASS_TOKEN_NAME_LABEL}: string"
    )
}

#[derive(Clone, PartialEq, Eq)]
pub(super) struct RobloxGlobalAlias {
    pub(super) type_parameters: &'static str,
    pub(super) target: String,
}

#[derive(Clone, Copy)]
pub(super) struct RobloxGlobalReference<'a> {
    pub(super) global_root: &'a str,
    pub(super) rendered: &'a str,
}

pub(super) enum RobloxTypeMapping<'a> {
    Enum {
        name: &'a str,
    },
    Instance {
        target: Option<&'a Type>,
    },
    Connection,
    Signal {
        payload: Option<&'a Type>,
    },
    Thread,
    Yield,
    Variant,
    LuauBuffer,
    LuauFunction,
    ClassToken {
        target: Option<&'a Type>,
    },
    /// A frozen Luau array, which TypeScript may read but not change.
    Array {
        element: Option<&'a Type>,
    },
    GlobalType {
        name: &'a str,
    },
}

/// The `roblox/types` types the declaration emitter maps to a TypeScript type of their own, by
/// their Gleam names.
#[derive(Clone, Copy, strum::EnumString)]
enum RobloxTypesName {
    Instance,
    Connection,
    Signal,
    Thread,
    Yield,
    Variant,
    LuauBuffer,
    LuauFunction,
    ClassToken,
    Array,
}

#[derive(Clone, Copy)]
pub(super) struct TrailingYieldStart(usize);

#[derive(Clone, Copy)]
pub(super) enum ParameterOptionality {
    Required,
    Optional,
}

pub(super) struct TsParameter<'a> {
    pub(super) name: &'a str,
    pub(super) rendered_type: &'a str,
    pub(super) optionality: ParameterOptionality,
}

pub(super) fn classify_roblox_type<'a>(
    module_interfaces: &imbl::HashMap<EcoString, ModuleInterface>,
    named: &NamedTypeReference<'a>,
) -> Option<RobloxTypeMapping<'a>> {
    if !is_roblox_module(ModuleIdentity {
        package: named.package,
        module: named.module,
    }) {
        return None;
    }
    if named.module.starts_with("roblox/enums/") {
        return Some(RobloxTypeMapping::Enum { name: named.name });
    }
    if named.module != "roblox/types" {
        return None;
    }
    match named.name.parse::<RobloxTypesName>() {
        Ok(RobloxTypesName::Instance) => Some(RobloxTypeMapping::Instance {
            target: named.arguments.first().map(Arc::as_ref),
        }),
        Ok(RobloxTypesName::Connection) => Some(RobloxTypeMapping::Connection),
        Ok(RobloxTypesName::Signal) => Some(RobloxTypeMapping::Signal {
            payload: named.arguments.first().map(Arc::as_ref),
        }),
        Ok(RobloxTypesName::Thread) => Some(RobloxTypeMapping::Thread),
        Ok(RobloxTypesName::Yield) => Some(RobloxTypeMapping::Yield),
        Ok(RobloxTypesName::Variant) => Some(RobloxTypeMapping::Variant),
        Ok(RobloxTypesName::LuauBuffer) => Some(RobloxTypeMapping::LuauBuffer),
        Ok(RobloxTypesName::LuauFunction) => Some(RobloxTypeMapping::LuauFunction),
        Ok(RobloxTypesName::ClassToken) => Some(RobloxTypeMapping::ClassToken {
            target: named.arguments.first().map(Arc::as_ref),
        }),
        Ok(RobloxTypesName::Array) => Some(RobloxTypeMapping::Array {
            element: named.arguments.first().map(Arc::as_ref),
        }),
        // strum's parse error carries nothing: the name is simply not one of the types above, so
        // the global-type rule decides it.
        Err(_)
            if !is_foundation_prelude_type(named.name)
                && named.arguments.is_empty()
                && !has_non_empty_variants(
                    module_interfaces,
                    QualifiedTypeName {
                        module: named.module,
                        name: named.name,
                    },
                ) =>
        {
            Some(RobloxTypeMapping::GlobalType { name: named.name })
        }
        // strum's parse error carries nothing: the name is neither one of the types above nor a
        // global type.
        Err(_) => None,
    }
}

/// Whether `name` is one of the foundation types declared in `roblox/types.gleam`.
fn is_foundation_prelude_type(name: &str) -> bool {
    // strum's parse error carries nothing: the name is simply not a foundation type.
    name.parse::<FoundationPreludeType>().is_ok()
}

fn has_non_empty_variants(
    module_interfaces: &imbl::HashMap<EcoString, ModuleInterface>,
    qualified: QualifiedTypeName<'_>,
) -> bool {
    match module_interfaces
        .get(qualified.module)
        .and_then(|interface| interface.types_value_constructors.get(qualified.name))
    {
        Some(constructors) => !constructors.variants.is_empty(),
        None => false,
    }
}

pub(super) fn resolve_roblox_instance_class(
    target: Option<&Type>,
    substitution: TypeSubstitution<'_>,
) -> String {
    match target {
        Some(inner) => resolve_roblox_instance_class_inner(
            SubstitutedType {
                type_: inner,
                substitution,
            },
            "Instance",
        ),
        None => "Instance".to_owned(),
    }
}

fn resolve_roblox_instance_class_inner(target: SubstitutedType<'_>, best: &str) -> String {
    match target.type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => {
                resolve_roblox_instance_class_inner(target.with_type(type_), best)
            }
            TypeVar::Generic { id } => match target.substitution.get(*id) {
                Some(bound) => resolve_roblox_instance_class_inner(bound, best),
                None => best.to_owned(),
            },
            TypeVar::Unbound { .. } => best.to_owned(),
        },
        Type::Named {
            package,
            module,
            name,
            arguments,
            ..
        } => {
            if !is_roblox_module(ModuleIdentity { package, module })
                || module != "roblox/types"
                || is_foundation_prelude_type(name)
            {
                return best.to_owned();
            }
            match arguments.first() {
                Some(next) => resolve_roblox_instance_class_inner(target.with_type(next), name),
                None => name.as_str().to_owned(),
            }
        }
        Type::Fn { .. } | Type::Tuple { .. } => best.to_owned(),
    }
}

pub(super) fn is_roblox_yield_type(type_: &Type) -> bool {
    is_roblox_yield_type_in(SubstitutedType::unsubstituted(type_))
}

fn is_roblox_yield_type_in(target: SubstitutedType<'_>) -> bool {
    match target.type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => is_roblox_yield_type_in(target.with_type(type_)),
            TypeVar::Generic { id } => match target.substitution.get(*id) {
                Some(bound) => is_roblox_yield_type_in(bound),
                None => false,
            },
            TypeVar::Unbound { .. } => false,
        },
        Type::Named {
            package,
            module,
            name,
            ..
        } => {
            is_roblox_module(ModuleIdentity { package, module })
                && module == "roblox/types"
                && name == "Yield"
        }
        Type::Fn { .. } | Type::Tuple { .. } => false,
    }
}

pub(super) fn trailing_yield_start(types: &[&Type]) -> TrailingYieldStart {
    trailing_yield_start_in(types, TypeSubstitution::Empty)
}

pub(super) fn trailing_yield_start_in(
    types: &[&Type],
    substitution: TypeSubstitution<'_>,
) -> TrailingYieldStart {
    let trailing = types
        .iter()
        .rev()
        .take_while(|&&type_| {
            is_roblox_yield_type_in(SubstitutedType {
                type_,
                substitution,
            })
        })
        .count();
    TrailingYieldStart(types.len() - trailing)
}

pub(super) fn parameter_optionality(
    index: usize,
    optional_yield_start: TrailingYieldStart,
) -> ParameterOptionality {
    if index >= optional_yield_start.0 {
        return ParameterOptionality::Optional;
    }
    ParameterOptionality::Required
}

pub(super) fn format_ts_parameter(parameter: &TsParameter<'_>) -> String {
    match parameter.optionality {
        ParameterOptionality::Optional => {
            format!("{}?: {}", parameter.name, parameter.rendered_type)
        }
        ParameterOptionality::Required => {
            format!("{}: {}", parameter.name, parameter.rendered_type)
        }
    }
}
