use std::collections::BTreeMap;

use ecow::EcoString;
use gleam_core::{
    ast::{CallArg, Constant, TypedConstant, TypedModuleConstant},
    type_::{Opaque, Type, TypeVar, ValueConstructor, ValueConstructorVariant, is_prelude_module},
};

use super::{
    emit_module::{VariantArmContext, format_variant_arm, pair_rendered_fields},
    emit_stdlib_types::{
        EMPTY_LIST_TS_TYPE, format_option_none_variant, format_option_some_variant,
        format_result_variant,
    },
    emit_types::{TypeEmitter, TypeRenderMode},
    generic_scope::{
        FreeGenericFallback, SubstitutedType, TypeSubstitution, VariantArmScopes,
        VariantArmWitnesses, classify_variant_arm_witnesses, collect_function_generics_in,
        collect_union_visible_generics, has_visible_generic_in, render_free_generic,
        scope_from_optional_ids,
    },
    roblox_types::classify_roblox_type,
    ts_identifiers::{NamedTypeReference, QualifiedTypeName, is_ts_reserved_keyword},
};
use crate::variant_layout::{StandardVariant, variant_field_keys};

struct ConstantVariantWitnesses {
    phantom_types: Vec<String>,
    invariant_types: Vec<String>,
}

struct ConstantVariantWitnessInput<'a, 'b> {
    named: &'b NamedTypeReference<'a>,
    target: SubstitutedType<'a>,
    witnesses: &'b VariantArmWitnesses<'b>,
}

pub(super) fn emit_constant(
    emitter: &mut TypeEmitter<'_>,
    constant: &TypedModuleConstant,
) -> String {
    let rendered_type = render_constant_type(
        emitter,
        SubstitutedType::unsubstituted(&constant.type_),
        &constant.value,
    );
    let name = constant.name.as_str();
    if is_ts_reserved_keyword(name) {
        return format!(
            "declare const _gleam_{name}: {rendered_type};\nexport {{ _gleam_{name} as {name} }};"
        );
    }
    format!("export const {name}: {rendered_type};")
}

fn render_constant_type(
    emitter: &mut TypeEmitter<'_>,
    target: SubstitutedType<'_>,
    constant_value: &TypedConstant,
) -> String {
    match target.type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => {
                render_constant_type(emitter, target.with_type(type_), constant_value)
            }
            TypeVar::Generic { id } => match target.substitution.get(*id) {
                Some(bound) => render_constant_type(emitter, bound, constant_value),
                None => "unknown".to_owned(),
            },
            TypeVar::Unbound { .. } => "unknown".to_owned(),
        },
        Type::Fn { arguments, return_ } => {
            let scope = collect_function_generics_in(
                arguments.iter().map(|argument| target.with_type(argument)),
                Some(target.with_type(return_)),
                emitter.reserved_type_names(),
            );
            let rendered = emitter.render_type_with_substituted_scope(
                target,
                TypeRenderMode::SIGNATURE_VALUE,
                &scope,
            );
            format!("{}{rendered}", scope.format_header())
        }
        Type::Named { .. } | Type::Tuple { .. } => {
            render_non_function_constant_type(emitter, target, constant_value)
        }
    }
}

fn render_non_function_constant_type(
    emitter: &mut TypeEmitter<'_>,
    target: SubstitutedType<'_>,
    constant_value: &TypedConstant,
) -> String {
    if !has_visible_generic_in(target) {
        return emitter.render_type_with_substitution(
            target,
            TypeRenderMode::SIGNATURE_VALUE,
            FreeGenericFallback::Unknown,
        );
    }
    match constant_value {
        Constant::List {
            elements,
            tail: None,
            ..
        } if elements.is_empty() => {
            emitter.register_list_helper();
            return EMPTY_LIST_TS_TYPE.to_owned();
        }
        Constant::Record {
            arguments,
            record_constructor: Some(constructor),
            ..
        } => {
            if let Some(rendered) = try_render_constant_record_variant(
                emitter,
                target,
                arguments.as_deref(),
                constructor,
            ) {
                return rendered;
            }
        }
        Constant::Tuple { elements, .. } => {
            if let Some(rendered) = try_render_constant_tuple(emitter, target, elements) {
                return rendered;
            }
        }
        Constant::Var {
            constructor: Some(constructor),
            ..
        } => match &constructor.variant {
            ValueConstructorVariant::ModuleConstant { literal, .. } => {
                return render_constant_type(emitter, target, literal);
            }
            ValueConstructorVariant::LocalVariable { .. }
            | ValueConstructorVariant::ModuleFn { .. }
            | ValueConstructorVariant::Record { .. } => {}
        },
        Constant::Int { .. }
        | Constant::Float { .. }
        | Constant::String { .. }
        | Constant::List { .. }
        | Constant::Record {
            record_constructor: None,
            ..
        }
        | Constant::RecordUpdate { .. }
        | Constant::BitArray { .. }
        | Constant::Var {
            constructor: None, ..
        }
        | Constant::BinaryOperator { .. }
        | Constant::Invalid { .. }
        | Constant::Todo { .. } => {}
    }
    emitter.render_type_with_substitution(
        target,
        TypeRenderMode::SIGNATURE_VALUE,
        FreeGenericFallback::CovariantNever,
    )
}

fn try_render_constant_tuple(
    emitter: &mut TypeEmitter<'_>,
    target: SubstitutedType<'_>,
    elements: &[TypedConstant],
) -> Option<String> {
    let type_elements = match target.type_ {
        Type::Tuple { elements } => elements,
        Type::Named { .. } | Type::Fn { .. } | Type::Var { .. } => return None,
    };
    if elements.len() != type_elements.len() {
        return None;
    }
    let rendered = type_elements
        .iter()
        .zip(elements)
        .map(|(element_type, element_value)| {
            render_constant_type(emitter, target.with_type(element_type), element_value)
        })
        .collect::<Vec<_>>();
    Some(format!("readonly [{}]", rendered.join(", ")))
}

fn try_render_constant_record_variant(
    emitter: &mut TypeEmitter<'_>,
    target: SubstitutedType<'_>,
    record_arguments: Option<&[CallArg<TypedConstant>]>,
    constructor: &ValueConstructor,
) -> Option<String> {
    let variant_index = match &constructor.variant {
        ValueConstructorVariant::Record { variant_index, .. } => usize::from(*variant_index),
        ValueConstructorVariant::LocalVariable { .. }
        | ValueConstructorVariant::ModuleConstant { .. }
        | ValueConstructorVariant::ModuleFn { .. } => return None,
    };
    let named = match target.type_ {
        Type::Named {
            publicity,
            package,
            module,
            name,
            arguments,
            inferred_variant: _,
        } => NamedTypeReference {
            package: package.as_str(),
            module: module.as_str(),
            name: name.as_str(),
            publicity: *publicity,
            arguments,
        },
        Type::Fn { .. } | Type::Var { .. } | Type::Tuple { .. } => return None,
    };
    if named.package.is_empty() && is_prelude_module(named.module) && named.name == "Result" {
        let (variant, payload_type) = match variant_index {
            0 => (StandardVariant::ResultOk, named.arguments.first()?.as_ref()),
            1 => (
                StandardVariant::ResultError,
                named.arguments.get(1)?.as_ref(),
            ),
            _ => return None,
        };
        emitter.register_result_helper();
        let rendered_payload =
            render_constant_payload(emitter, target.with_type(payload_type), record_arguments);
        return Some(format_result_variant(variant, &rendered_payload));
    }
    if named.module == "gleam/option" && named.name == "Option" {
        return match variant_index {
            0 => {
                let payload_type = named.arguments.first()?.as_ref();
                emitter.register_option_helper();
                let rendered_payload = render_constant_payload(
                    emitter,
                    target.with_type(payload_type),
                    record_arguments,
                );
                Some(format_option_some_variant(&rendered_payload))
            }
            1 => {
                emitter.register_option_helper();
                Some(format_option_none_variant())
            }
            _ => None,
        };
    }
    match classify_roblox_type(emitter.module_interfaces(), &named) {
        // A Roblox type renders as its mapped TypeScript type, never as one of its variants.
        Some(_roblox_type) => None,
        None => render_constant_custom_type_variant(
            emitter,
            &named,
            target,
            variant_index,
            record_arguments,
        ),
    }
}

fn render_constant_payload(
    emitter: &mut TypeEmitter<'_>,
    payload: SubstitutedType<'_>,
    record_arguments: Option<&[CallArg<TypedConstant>]>,
) -> String {
    match record_arguments.and_then(|arguments| arguments.first()) {
        Some(argument) => render_constant_type(emitter, payload, &argument.value),
        None => emitter.render_type_with_substitution(
            payload,
            TypeRenderMode::SIGNATURE_VALUE,
            FreeGenericFallback::CovariantNever,
        ),
    }
}

fn render_constant_variant_witnesses(
    emitter: &mut TypeEmitter<'_>,
    input: &ConstantVariantWitnessInput<'_, '_>,
) -> ConstantVariantWitnesses {
    let phantom_types = input
        .witnesses
        .phantom_parameters
        .iter()
        .map(
            |witness| match input.named.arguments.get(witness.parameter_index) {
                Some(argument) => emitter.render_type_with_substitution(
                    input.target.with_type(argument),
                    TypeRenderMode::SIGNATURE_VALUE,
                    witness.fallback,
                ),
                None => render_free_generic(witness.fallback).to_owned(),
            },
        )
        .collect();
    let invariant_types = input
        .witnesses
        .invariant_parameters
        .iter()
        .map(
            |witness| match input.named.arguments.get(witness.parameter_index) {
                Some(argument) => emitter.render_type_with_substitution(
                    input.target.with_type(argument),
                    TypeRenderMode::SIGNATURE_VALUE,
                    FreeGenericFallback::Unknown,
                ),
                None => "unknown".to_owned(),
            },
        )
        .collect();
    ConstantVariantWitnesses {
        phantom_types,
        invariant_types,
    }
}

fn render_constant_custom_type_variant<'a>(
    emitter: &mut TypeEmitter<'_>,
    named: &NamedTypeReference<'a>,
    target: SubstitutedType<'a>,
    variant_index: usize,
    record_arguments: Option<&[CallArg<TypedConstant>]>,
) -> Option<String> {
    let constructors = emitter
        .module_interfaces()
        .get(named.module)
        .and_then(|interface| interface.types_value_constructors.get(named.name))?;
    match constructors.opaque {
        Opaque::Opaque => return None,
        Opaque::NotOpaque => {}
    }
    if constructors.variants.is_empty() {
        return None;
    }
    let variant = constructors.variants.get(variant_index)?;
    let bindings = constructors
        .type_parameters_ids
        .iter()
        .copied()
        .zip(
            named
                .arguments
                .iter()
                .map(|argument| target.with_type(argument)),
        )
        .collect::<BTreeMap<_, _>>();
    let field_substitution = TypeSubstitution::Frame(&bindings);
    let type_scope = scope_from_optional_ids(
        constructors.type_parameters_ids.iter().copied().map(Some),
        emitter.reserved_type_names(),
    );
    let union_visible = collect_union_visible_generics(
        QualifiedTypeName {
            module: named.module,
            name: named.name,
        },
        constructors
            .variants
            .iter()
            .flat_map(|item| item.parameters.iter().map(|field| field.type_.as_ref())),
        emitter.reserved_type_names(),
    );
    let arm_witnesses = classify_variant_arm_witnesses(
        VariantArmScopes {
            type_scope: &type_scope,
            union_visible: &union_visible,
        },
        variant.parameters.iter().map(|field| field.type_.as_ref()),
    );
    let witnesses = render_constant_variant_witnesses(
        emitter,
        &ConstantVariantWitnessInput {
            named,
            target,
            witnesses: &arm_witnesses,
        },
    );
    let rendered_types = variant
        .parameters
        .iter()
        .enumerate()
        .map(|(field_index, field)| {
            let field_target = SubstitutedType {
                type_: field.type_.as_ref(),
                substitution: field_substitution,
            };
            match record_arguments.and_then(|arguments| arguments.get(field_index)) {
                Some(argument) => render_constant_type(emitter, field_target, &argument.value),
                None => emitter.render_type_with_substitution(
                    field_target,
                    TypeRenderMode::SIGNATURE_VALUE,
                    FreeGenericFallback::CovariantNever,
                ),
            }
        })
        .collect::<Vec<_>>();
    let phantom_refs = witnesses
        .phantom_types
        .iter()
        .map(String::as_str)
        .collect::<Vec<_>>();
    let invariant_refs = witnesses
        .invariant_types
        .iter()
        .map(String::as_str)
        .collect::<Vec<_>>();
    let field_keys = variant_field_keys(
        variant
            .parameters
            .iter()
            .map(|field| field.label.as_ref().map(EcoString::as_str)),
    );
    Some(format_variant_arm(
        &VariantArmContext {
            module_name: named.module,
            gleam_name: named.name,
            variant_name: variant.name.as_str(),
            phantom_types: &phantom_refs,
            invariant_types: &invariant_refs,
        },
        &pair_rendered_fields(field_keys, rendered_types),
    ))
}
