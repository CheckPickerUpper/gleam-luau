use std::collections::BTreeSet;

use crate::variant_layout::{VARIANT_NAME_KEY, VariantFieldKey, variant_field_keys};

use ecow::EcoString;
use gleam_core::{
    ast::{TypedCustomType, TypedFunction, TypedTypeAlias},
    build::Module,
    type_::{ModuleInterface, Opaque, Type, TypeVariantConstructors},
};

use super::{
    emit_stdlib_types::DeclarationVisibility,
    emit_types::{PendingInline, TypeEmitter, TypeRenderMode},
    generic_scope::{
        GenericScope, PhantomWitness, SubstitutedType, TypeParameterCoverage, VariantArmScopes,
        classify_variant_arm_witnesses, collect_function_generics_in, collect_generics,
        collect_union_visible_generics, format_generic_list, render_free_generic,
        scope_from_optional_ids, scope_from_type_parameters,
    },
    roblox_types::{
        TsParameter, format_ts_parameter, is_roblox_yield_type, parameter_optionality,
        trailing_yield_start,
    },
    ts_identifiers::{
        ParameterKind, QualifiedTypeName, allocate_parameter_name, claim_unique_name,
        is_ts_reserved_keyword, sanitize_parameter_identifier,
    },
};

struct VariantField<'a> {
    label: Option<&'a str>,
    type_: &'a Type,
}

struct VariantDeclaration<'a> {
    name: &'a str,
    fields: Vec<VariantField<'a>>,
}

pub(super) struct VariantArmContext<'a> {
    pub(super) module_name: &'a str,
    pub(super) gleam_name: &'a str,
    pub(super) variant_name: &'a str,
    pub(super) phantom_types: &'a [&'a str],
    pub(super) invariant_types: &'a [&'a str],
}

struct DiscriminatedUnionDeclaration<'a> {
    visibility: DeclarationVisibility,
    ts_name: &'a str,
    module_name: &'a str,
    gleam_name: &'a str,
    doc_title: &'a str,
    scope: &'a GenericScope,
    variants: &'a [VariantDeclaration<'a>],
    union_visible: &'a GenericScope,
}

struct OpaqueInterfaceDeclaration<'a> {
    visibility: DeclarationVisibility,
    ts_name: &'a str,
    module_name: &'a str,
    gleam_name: &'a str,
    parameter_names: &'a [String],
}

struct CustomTypeDeclarationInput<'a> {
    module_name: &'a str,
    gleam_name: &'a str,
    scope: &'a GenericScope,
    variants: &'a [VariantDeclaration<'a>],
}

pub(super) struct EmittedCustomType {
    pub(super) type_declaration: String,
    pub(super) constructor_declarations: Vec<String>,
}

struct ConstructorDeclarationContext<'a> {
    module_name: &'a str,
    gleam_name: &'a str,
    type_scope: &'a GenericScope,
    union_visible: &'a GenericScope,
}

pub(super) fn emit_custom_type(
    emitter: &mut TypeEmitter<'_>,
    module_name: &str,
    custom_type: &TypedCustomType,
) -> EmittedCustomType {
    let scope =
        scope_from_type_parameters(&custom_type.typed_parameters, emitter.reserved_type_names());
    if custom_type.opaque || custom_type.constructors.is_empty() {
        let gleam_name = custom_type.name.as_str();
        let parameter_names = scope.into_parameter_names();
        let type_declaration = render_opaque_interface(&OpaqueInterfaceDeclaration {
            visibility: DeclarationVisibility::EXPORTED,
            ts_name: gleam_name,
            module_name,
            gleam_name,
            parameter_names: &parameter_names,
        });
        return EmittedCustomType {
            type_declaration,
            constructor_declarations: Vec::new(),
        };
    }
    let variants = custom_type
        .constructors
        .iter()
        .map(|constructor| VariantDeclaration {
            name: constructor.name.as_str(),
            fields: constructor
                .arguments
                .iter()
                .map(|argument| VariantField {
                    label: argument.label.as_ref().map(|(_, label)| label.as_str()),
                    type_: argument.type_.as_ref(),
                })
                .collect(),
        })
        .collect::<Vec<_>>();
    emit_non_opaque_custom_type(
        emitter,
        &CustomTypeDeclarationInput {
            module_name,
            gleam_name: custom_type.name.as_str(),
            scope: &scope,
            variants: &variants,
        },
    )
}

pub(super) fn emit_dependency_custom_type(
    emitter: &mut TypeEmitter<'_>,
    qualified: QualifiedTypeName<'_>,
) -> Option<EmittedCustomType> {
    let constructors = emitter
        .module_interfaces()
        .get(qualified.module)
        .and_then(|interface| interface.types_value_constructors.get(qualified.name))?;
    let scope = scope_from_optional_ids(
        constructors.type_parameters_ids.iter().copied().map(Some),
        emitter.reserved_type_names(),
    );
    let variants = variants_from_constructors(constructors);
    Some(emit_non_opaque_custom_type(
        emitter,
        &CustomTypeDeclarationInput {
            module_name: qualified.module,
            gleam_name: qualified.name,
            scope: &scope,
            variants: &variants,
        },
    ))
}

pub(super) fn emit_inlined_type(
    emitter: &mut TypeEmitter<'_>,
    module_interfaces: &imbl::HashMap<EcoString, ModuleInterface>,
    pending: &PendingInline,
) -> String {
    let interface = module_interfaces.get(pending.module.as_str());
    let constructors = interface.and_then(|module_interface| {
        module_interface
            .types_value_constructors
            .get(pending.name.as_str())
    });
    let opaque_arity = match constructors {
        Some(constructors) => match constructors.opaque {
            Opaque::NotOpaque if !constructors.variants.is_empty() => {
                let scope = scope_from_optional_ids(
                    constructors.type_parameters_ids.iter().copied().map(Some),
                    emitter.reserved_type_names(),
                );
                let variants = variants_from_constructors(constructors);
                let union_visible = collect_union_visible_generics(
                    QualifiedTypeName {
                        module: pending.module.as_str(),
                        name: pending.name.as_str(),
                    },
                    variant_field_types(&variants),
                    emitter.reserved_type_names(),
                );
                let doc_title = format!("{}.{}", pending.module, pending.name);
                return render_discriminated_union(
                    emitter,
                    &DiscriminatedUnionDeclaration {
                        visibility: DeclarationVisibility::LOCAL,
                        ts_name: &pending.alias,
                        module_name: &pending.module,
                        gleam_name: &pending.name,
                        doc_title: &doc_title,
                        scope: &scope,
                        variants: &variants,
                        union_visible: &union_visible,
                    },
                );
            }
            Opaque::Opaque | Opaque::NotOpaque => constructors.type_parameters_ids.len(),
        },
        None => interface
            .and_then(|module_interface| module_interface.types.get(pending.name.as_str()))
            .map_or(pending.observed_arity, |constructor| {
                constructor.parameters.len()
            }),
    };
    let parameter_names = indexed_type_parameters(opaque_arity, emitter.reserved_type_names());
    render_opaque_interface(&OpaqueInterfaceDeclaration {
        visibility: DeclarationVisibility::LOCAL,
        ts_name: &pending.alias,
        module_name: &pending.module,
        gleam_name: &pending.name,
        parameter_names: &parameter_names,
    })
}

pub(super) fn emit_type_alias(
    emitter: &mut TypeEmitter<'_>,
    module: &Module,
    type_alias: &TypedTypeAlias,
) -> String {
    let (scope, target_type) = match module.ast.type_info.type_aliases.get(&type_alias.alias) {
        Some(alias_constructor) => (
            scope_from_type_parameters(
                &alias_constructor.parameters,
                emitter.reserved_type_names(),
            ),
            alias_constructor.type_.as_ref(),
        ),
        None => (
            collect_generics(
                std::iter::once(type_alias.type_.as_ref()),
                emitter.reserved_type_names(),
            ),
            type_alias.type_.as_ref(),
        ),
    };
    let rendered = emitter.render_type(target_type, TypeRenderMode::GENERIC_DEFINITION, &scope);
    format!(
        "export type {}{} = {rendered};",
        type_alias.alias,
        scope.format_header()
    )
}

pub(super) fn emit_function(
    emitter: &mut TypeEmitter<'_>,
    function: &TypedFunction,
) -> Option<String> {
    let Some((_, name)) = &function.name else {
        return None;
    };
    let scope = collect_function_generics_in(
        function
            .arguments
            .iter()
            .map(|argument| SubstitutedType::unsubstituted(argument.type_.as_ref())),
        Some(SubstitutedType::unsubstituted(
            function.return_type.as_ref(),
        )),
        emitter.reserved_type_names(),
    );
    let argument_types = function
        .arguments
        .iter()
        .map(|argument| argument.type_.as_ref())
        .collect::<Vec<_>>();
    let optional_yield_start = trailing_yield_start(&argument_types);

    let mut used_parameter_names = BTreeSet::new();
    let rendered_parameters = function
        .arguments
        .iter()
        .enumerate()
        .map(|(index, argument)| {
            let kind = parameter_kind(&argument.type_);
            let parameter_name =
                allocate_parameter_name(&mut used_parameter_names, &argument.names, index, kind);
            let parameter_type =
                emitter.render_type(&argument.type_, TypeRenderMode::FUNCTION_PARAMETER, &scope);
            let optionality = parameter_optionality(index, optional_yield_start);
            format_ts_parameter(&TsParameter {
                name: &parameter_name,
                rendered_type: &parameter_type,
                optionality,
            })
        })
        .collect::<Vec<_>>();

    let rendered_return = emitter.render_type(
        &function.return_type,
        TypeRenderMode::FUNCTION_RETURN,
        &scope,
    );
    let generics = scope.format_header();
    let parameters = rendered_parameters.join(", ");
    let name = name.as_str();
    if is_ts_reserved_keyword(name) {
        return Some(format!(
            "declare function _gleam_{name}{generics}({parameters}): {rendered_return};\nexport {{ _gleam_{name} as {name} }};"
        ));
    }
    Some(format!(
        "export function {name}{generics}({parameters}): {rendered_return};"
    ))
}

fn variants_from_constructors(
    constructors: &TypeVariantConstructors,
) -> Vec<VariantDeclaration<'_>> {
    constructors
        .variants
        .iter()
        .map(|variant| VariantDeclaration {
            name: variant.name.as_str(),
            fields: variant
                .parameters
                .iter()
                .map(|field| VariantField {
                    label: field.label.as_deref(),
                    type_: field.type_.as_ref(),
                })
                .collect(),
        })
        .collect()
}

fn variant_field_types<'a>(
    variants: &'a [VariantDeclaration<'a>],
) -> impl Iterator<Item = &'a Type> {
    variants
        .iter()
        .flat_map(|variant| variant.fields.iter().map(|field| field.type_))
}

fn emit_non_opaque_custom_type(
    emitter: &mut TypeEmitter<'_>,
    input: &CustomTypeDeclarationInput<'_>,
) -> EmittedCustomType {
    let union_visible = collect_union_visible_generics(
        QualifiedTypeName {
            module: input.module_name,
            name: input.gleam_name,
        },
        variant_field_types(input.variants),
        emitter.reserved_type_names(),
    );
    let type_declaration = render_discriminated_union(
        emitter,
        &DiscriminatedUnionDeclaration {
            visibility: DeclarationVisibility::EXPORTED,
            ts_name: input.gleam_name,
            module_name: input.module_name,
            gleam_name: input.gleam_name,
            doc_title: input.gleam_name,
            scope: input.scope,
            variants: input.variants,
            union_visible: &union_visible,
        },
    );
    let constructor_declarations = input
        .variants
        .iter()
        .map(|variant| {
            emit_constructor_declaration(
                emitter,
                &ConstructorDeclarationContext {
                    module_name: input.module_name,
                    gleam_name: input.gleam_name,
                    type_scope: input.scope,
                    union_visible: &union_visible,
                },
                variant,
            )
        })
        .collect();
    EmittedCustomType {
        type_declaration,
        constructor_declarations,
    }
}

fn resolve_constructor_phantom_parameter<'a>(
    constructor_scope: &'a GenericScope,
    witness: &PhantomWitness<'_>,
) -> &'a str {
    let Some(name) = witness.id.and_then(|id| constructor_scope.name_for_id(id)) else {
        return render_free_generic(witness.fallback);
    };
    name
}

fn resolve_constructor_invariant_parameter(constructor_scope: &GenericScope, id: u64) -> &str {
    let Some(name) = constructor_scope.name_for_id(id) else {
        return "unknown";
    };
    name
}

fn render_partial_constructor_return(
    emitter: &mut TypeEmitter<'_>,
    context: &ConstructorDeclarationContext<'_>,
    variant: &VariantDeclaration<'_>,
    field_types: &[&Type],
    constructor_scope: &GenericScope,
) -> String {
    let witnesses = classify_variant_arm_witnesses(
        VariantArmScopes {
            type_scope: context.type_scope,
            union_visible: context.union_visible,
        },
        field_types.iter().copied(),
    );
    let phantom_types = witnesses
        .phantom_parameters
        .iter()
        .map(|witness| resolve_constructor_phantom_parameter(constructor_scope, witness))
        .collect::<Vec<_>>();
    let invariant_types = witnesses
        .invariant_parameters
        .iter()
        .map(|witness| resolve_constructor_invariant_parameter(constructor_scope, witness.id))
        .collect::<Vec<_>>();
    render_variant_arm(
        emitter,
        &VariantArmContext {
            module_name: context.module_name,
            gleam_name: context.gleam_name,
            variant_name: variant.name,
            phantom_types: &phantom_types,
            invariant_types: &invariant_types,
        },
        &variant.fields,
        TypeRenderMode::SIGNATURE_VALUE,
        constructor_scope,
    )
}

fn render_constructor_parameters(
    emitter: &mut TypeEmitter<'_>,
    fields: &[VariantField<'_>],
    field_types: &[&Type],
    scope: &GenericScope,
) -> String {
    let optional_yield_start = trailing_yield_start(field_types);
    let mut used_parameter_names = BTreeSet::new();
    fields
        .iter()
        .enumerate()
        .map(|(index, field)| {
            let kind = parameter_kind(field.type_);
            let base_name = match field.label {
                Some(label) => sanitize_parameter_identifier(label),
                None => match kind {
                    ParameterKind::Yield => "yield_".to_owned(),
                    ParameterKind::Regular => format!("arg{index}"),
                },
            };
            let parameter_name = claim_unique_name(&mut used_parameter_names, base_name);
            let parameter_type =
                emitter.render_type(field.type_, TypeRenderMode::FUNCTION_PARAMETER, scope);
            let optionality = parameter_optionality(index, optional_yield_start);
            format_ts_parameter(&TsParameter {
                name: &parameter_name,
                rendered_type: &parameter_type,
                optionality,
            })
        })
        .collect::<Vec<_>>()
        .join(", ")
}

fn emit_constructor_declaration(
    emitter: &mut TypeEmitter<'_>,
    context: &ConstructorDeclarationContext<'_>,
    variant: &VariantDeclaration<'_>,
) -> String {
    let field_types = variant
        .fields
        .iter()
        .map(|field| field.type_)
        .collect::<Vec<_>>();
    let constructor_scope = collect_function_generics_in(
        field_types
            .iter()
            .copied()
            .map(SubstitutedType::unsubstituted),
        None,
        emitter.reserved_type_names(),
    );
    let (active_scope, return_type) =
        match context.type_scope.parameter_coverage(&constructor_scope) {
            TypeParameterCoverage::AllPresent => {
                let type_header = context.type_scope.format_header();
                (
                    context.type_scope,
                    format!("{}{type_header}", context.gleam_name),
                )
            }
            TypeParameterCoverage::Partial => (
                &constructor_scope,
                render_partial_constructor_return(
                    emitter,
                    context,
                    variant,
                    &field_types,
                    &constructor_scope,
                ),
            ),
        };
    if variant.fields.is_empty() {
        return format!("export const {}: {return_type};", variant.name);
    }
    let rendered_parameters =
        render_constructor_parameters(emitter, &variant.fields, &field_types, active_scope);
    let generics = active_scope.format_header();
    format!(
        "export function {}{generics}({rendered_parameters}): {return_type};",
        variant.name
    )
}

/// One field of a variant arm: the key it sits under and its rendered TypeScript type.
pub(super) struct RenderedVariantField<'a> {
    pub(super) key: VariantFieldKey<'a>,
    pub(super) rendered_type: String,
}

/// Pairs each field's key with its rendered type.
pub(super) fn pair_rendered_fields(
    keys: Vec<VariantFieldKey<'_>>,
    rendered_types: Vec<String>,
) -> Vec<RenderedVariantField<'_>> {
    keys.into_iter()
        .zip(rendered_types)
        .map(|(key, rendered_type)| RenderedVariantField { key, rendered_type })
        .collect()
}

pub(super) fn format_variant_arm(
    context: &VariantArmContext<'_>,
    fields: &[RenderedVariantField<'_>],
) -> String {
    let mut parts = vec![
        "readonly _gleam_variant: never".to_owned(),
        format!(
            "readonly _gleam_type: \"{}.{}\"",
            context.module_name, context.gleam_name
        ),
    ];
    if !context.phantom_types.is_empty() {
        parts.push(format!(
            "readonly _gleam_params: readonly [{}]",
            context.phantom_types.join(", ")
        ));
    }
    if !context.invariant_types.is_empty() {
        let tuple = context.invariant_types.join(", ");
        parts.push(format!(
            "readonly _gleam_invariant_params: (params: readonly [{tuple}]) => readonly [{tuple}]"
        ));
    }
    parts.push(format!(
        "readonly {VARIANT_NAME_KEY}: \"{}\"",
        context.variant_name
    ));
    parts.extend(fields.iter().map(|field| match field.key {
        VariantFieldKey::Labelled { label } => {
            format!("readonly {label}: {}", field.rendered_type)
        }
        VariantFieldKey::Positional { position } => {
            format!("readonly [{position}]: {}", field.rendered_type)
        }
    }));
    format!("{{ {} }}", parts.join("; "))
}

fn render_variant_arm(
    emitter: &mut TypeEmitter<'_>,
    context: &VariantArmContext<'_>,
    fields: &[VariantField<'_>],
    mode: TypeRenderMode,
    scope: &GenericScope,
) -> String {
    let rendered_types = fields
        .iter()
        .map(|field| emitter.render_type(field.type_, mode, scope))
        .collect::<Vec<_>>();
    let keys = variant_field_keys(fields.iter().map(|field| field.label));
    format_variant_arm(context, &pair_rendered_fields(keys, rendered_types))
}

fn render_discriminated_union(
    emitter: &mut TypeEmitter<'_>,
    declaration: &DiscriminatedUnionDeclaration<'_>,
) -> String {
    let rendered_variants = declaration
        .variants
        .iter()
        .map(|variant| {
            let witnesses = classify_variant_arm_witnesses(
                VariantArmScopes {
                    type_scope: declaration.scope,
                    union_visible: declaration.union_visible,
                },
                variant.fields.iter().map(|field| field.type_),
            );
            let phantom_types = witnesses
                .phantom_parameters
                .iter()
                .map(|witness| witness.name)
                .collect::<Vec<_>>();
            let invariant_types = witnesses
                .invariant_parameters
                .iter()
                .map(|witness| witness.name)
                .collect::<Vec<_>>();
            let comment = format_variant_comment(variant);
            let arm = render_variant_arm(
                emitter,
                &VariantArmContext {
                    module_name: declaration.module_name,
                    gleam_name: declaration.gleam_name,
                    variant_name: variant.name,
                    phantom_types: &phantom_types,
                    invariant_types: &invariant_types,
                },
                &variant.fields,
                TypeRenderMode::GENERIC_DEFINITION,
                declaration.scope,
            );
            format!("    /** `{comment}` */\n    | {arm}")
        })
        .collect::<Vec<_>>()
        .join("\n");
    format!(
        "/** Gleam custom type `{}`. */\n{}type {}{} =\n{rendered_variants};",
        declaration.doc_title,
        declaration.visibility.export_prefix,
        declaration.ts_name,
        declaration.scope.format_header(),
    )
}

fn render_opaque_interface(declaration: &OpaqueInterfaceDeclaration<'_>) -> String {
    let generics = format_generic_list(declaration.parameter_names);
    let header = format!(
        "{}interface {}{generics} {{ readonly _gleam_brand: never; readonly _gleam_opaque: \"{}.{}\";",
        declaration.visibility.export_prefix,
        declaration.ts_name,
        declaration.module_name,
        declaration.gleam_name,
    );
    if declaration.parameter_names.is_empty() {
        return format!("{header} }}");
    }
    let tuple = declaration.parameter_names.join(", ");
    format!(
        "{header} readonly _gleam_params: (params: readonly [{tuple}]) => readonly [{tuple}]; }}"
    )
}

fn format_variant_comment(variant: &VariantDeclaration<'_>) -> String {
    if variant.fields.is_empty() {
        return variant.name.to_owned();
    }
    let labels = variant
        .fields
        .iter()
        .enumerate()
        .map(|(index, field)| match field.label {
            Some(label) => label.to_owned(),
            None => format!("arg{index}"),
        })
        .collect::<Vec<_>>()
        .join(", ");
    format!("{}({labels})", variant.name)
}

fn parameter_kind(type_: &Type) -> ParameterKind {
    if is_roblox_yield_type(type_) {
        return ParameterKind::Yield;
    }
    ParameterKind::Regular
}

fn indexed_type_parameters(count: usize, reserved: &BTreeSet<String>) -> Vec<String> {
    scope_from_optional_ids(std::iter::repeat_n(None, count), reserved).into_parameter_names()
}
