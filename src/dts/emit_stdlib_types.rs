use std::collections::BTreeSet;

use gleam_core::type_::is_prelude_module;

use super::ts_identifiers::{NamedTypeReference, claim_unique_name};
use crate::{
    luau::RuntimeDeclarationExport,
    variant_layout::{StandardVariant, VARIANT_NAME_KEY},
};

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub(super) enum BuiltinHelperKind {
    BitArray,
    UtfCodepoint,
    List,
    GleamResult,
    GleamOption,
    Dict,
    Set,
}

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub(super) struct BuiltinHelper {
    pub(super) kind: BuiltinHelperKind,
    pub(super) arity: usize,
    pub(super) default_name: &'static str,
    pub(super) runtime_export: Option<RuntimeDeclarationExport>,
}

#[derive(Clone, Copy)]
pub(super) struct DeclarationVisibility {
    pub(super) export_prefix: &'static str,
}

impl DeclarationVisibility {
    pub(super) const EXPORTED: Self = Self {
        export_prefix: "export ",
    };
    pub(super) const LOCAL: Self = Self { export_prefix: "" };
}

pub(super) struct ResolvedHelper {
    pub(super) ts_name: String,
    pub(super) visibility: DeclarationVisibility,
}

#[derive(Clone, Copy)]
pub(super) enum PreludeOrStdlibType {
    Primitive(&'static str),
    Nil,
    Helper(BuiltinHelper),
    SetHelper,
}

const HELPER_BIT_ARRAY: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::BitArray,
    arity: 0,
    default_name: "GleamBitArray",
    runtime_export: None,
};
const HELPER_UTF_CODEPOINT: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::UtfCodepoint,
    arity: 0,
    default_name: "GleamUtfCodepoint",
    runtime_export: None,
};
pub(super) const HELPER_LIST: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::List,
    arity: 1,
    default_name: "GleamList",
    runtime_export: Some(RuntimeDeclarationExport::EmptyList),
};
pub(super) const HELPER_RESULT: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::GleamResult,
    arity: 2,
    default_name: "GleamResult",
    runtime_export: Some(RuntimeDeclarationExport::Result),
};
pub(super) const HELPER_OPTION: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::GleamOption,
    arity: 1,
    default_name: "GleamOption",
    runtime_export: Some(RuntimeDeclarationExport::Option),
};
pub(super) const HELPER_DICT: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::Dict,
    arity: 2,
    default_name: "GleamDict",
    runtime_export: None,
};
pub(super) const HELPER_SET: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::Set,
    arity: 1,
    default_name: "GleamSet",
    runtime_export: None,
};
pub(super) const ALL_BUILTIN_HELPERS: [BuiltinHelper; 7] = [
    HELPER_BIT_ARRAY,
    HELPER_UTF_CODEPOINT,
    HELPER_LIST,
    HELPER_RESULT,
    HELPER_OPTION,
    HELPER_DICT,
    HELPER_SET,
];

pub(super) const EMPTY_LIST_TS_TYPE: &str =
    "{ readonly _gleam_empty_list: never; readonly rest?: undefined }";
/// The label of the dictionary inside `gleam/set.Set`, as `gleam_stdlib` declares it.
const SET_DICT_LABEL: &str = "dict";

/// The type of one `Option` or `Result` variant. `brand` keeps the two types apart, and
/// `payload` is the type of the variant's one unlabelled field when it has one.
fn format_standard_variant(brand: &str, variant: StandardVariant, payload: Option<&str>) -> String {
    let name = <&'static str>::from(variant);
    match payload {
        Some(payload) => format!(
            "{{ readonly {brand}: never; readonly {VARIANT_NAME_KEY}: \"{name}\"; readonly [1]: {payload} }}"
        ),
        None => format!("{{ readonly {brand}: never; readonly {VARIANT_NAME_KEY}: \"{name}\" }}"),
    }
}

/// The prelude types the declaration emitter maps to a TypeScript type, by their Gleam names.
#[derive(Clone, Copy, strum::EnumString)]
enum PreludeTypeName {
    Int,
    Float,
    #[strum(serialize = "String")]
    GleamString,
    Bool,
    Nil,
    BitArray,
    UtfCodepoint,
    List,
    #[strum(serialize = "Result")]
    GleamResult,
}

/// The stdlib modules holding a type the declaration emitter maps, by their Gleam module paths,
/// each named for the [`StdlibTypeName`] it holds.
#[derive(Clone, Copy, strum::EnumString)]
enum StdlibModule {
    #[strum(serialize = "gleam/dynamic")]
    Dynamic,
    #[strum(serialize = "gleam/option")]
    GleamOption,
    #[strum(serialize = "gleam/dict")]
    Dict,
    #[strum(serialize = "gleam/set")]
    Set,
}

/// The stdlib types the declaration emitter maps, by their Gleam names. Each maps only in its
/// own [`StdlibModule`].
#[derive(Clone, Copy, strum::EnumString)]
enum StdlibTypeName {
    Dynamic,
    #[strum(serialize = "Option")]
    GleamOption,
    Dict,
    Set,
}

pub(super) fn classify_prelude_or_stdlib_type(
    named: &NamedTypeReference<'_>,
) -> Option<PreludeOrStdlibType> {
    if named.package.is_empty() && is_prelude_module(named.module) {
        return match named.name.parse::<PreludeTypeName>() {
            Ok(PreludeTypeName::Int | PreludeTypeName::Float) => {
                Some(PreludeOrStdlibType::Primitive("number"))
            }
            Ok(PreludeTypeName::GleamString) => Some(PreludeOrStdlibType::Primitive("string")),
            Ok(PreludeTypeName::Bool) => Some(PreludeOrStdlibType::Primitive("boolean")),
            Ok(PreludeTypeName::Nil) => Some(PreludeOrStdlibType::Nil),
            Ok(PreludeTypeName::BitArray) => Some(PreludeOrStdlibType::Helper(HELPER_BIT_ARRAY)),
            Ok(PreludeTypeName::UtfCodepoint) => {
                Some(PreludeOrStdlibType::Helper(HELPER_UTF_CODEPOINT))
            }
            Ok(PreludeTypeName::List) => Some(PreludeOrStdlibType::Helper(HELPER_LIST)),
            Ok(PreludeTypeName::GleamResult) => Some(PreludeOrStdlibType::Helper(HELPER_RESULT)),
            // strum's parse error carries nothing: the name is simply not a prelude type this
            // emitter maps.
            Err(_) => None,
        };
    }
    match (
        named.module.parse::<StdlibModule>(),
        named.name.parse::<StdlibTypeName>(),
    ) {
        (Ok(StdlibModule::Dynamic), Ok(StdlibTypeName::Dynamic)) => {
            Some(PreludeOrStdlibType::Primitive("unknown"))
        }
        (Ok(StdlibModule::GleamOption), Ok(StdlibTypeName::GleamOption)) => {
            Some(PreludeOrStdlibType::Helper(HELPER_OPTION))
        }
        (Ok(StdlibModule::Dict), Ok(StdlibTypeName::Dict)) => {
            Some(PreludeOrStdlibType::Helper(HELPER_DICT))
        }
        (Ok(StdlibModule::Set), Ok(StdlibTypeName::Set)) => Some(PreludeOrStdlibType::SetHelper),
        // A mapped name under another mapped module, such as `gleam/dict.Set`, is not the stdlib
        // type of that name. strum's parse error carries nothing: an `Err` is simply a module or
        // name this emitter does not map.
        (
            Ok(
                StdlibModule::Dynamic
                | StdlibModule::GleamOption
                | StdlibModule::Dict
                | StdlibModule::Set,
            ),
            Ok(
                StdlibTypeName::Dynamic
                | StdlibTypeName::GleamOption
                | StdlibTypeName::Dict
                | StdlibTypeName::Set,
            ),
        )
        | (Err(_), _)
        | (_, Err(_)) => None,
    }
}

pub(super) fn is_handled_prelude_or_stdlib_type(named: &NamedTypeReference<'_>) -> bool {
    match classify_prelude_or_stdlib_type(named) {
        Some(_prelude_or_stdlib_type) => true,
        None => false,
    }
}

pub(super) fn build_resolved_helper(
    default_name: &str,
    local_declared_names: &BTreeSet<&str>,
    used_aliases: &mut BTreeSet<String>,
) -> ResolvedHelper {
    if local_declared_names.contains(default_name) {
        return ResolvedHelper {
            ts_name: claim_unique_name(used_aliases, format!("_{default_name}")),
            visibility: DeclarationVisibility::LOCAL,
        };
    }
    ResolvedHelper {
        ts_name: default_name.to_owned(),
        visibility: DeclarationVisibility::EXPORTED,
    }
}

pub(super) fn render_option_type_alias(visibility: DeclarationVisibility, name: &str) -> String {
    format!(
        "{}type {name}<T> = {} | {};",
        visibility.export_prefix,
        format_option_some_variant("T"),
        format_option_none_variant(),
    )
}

pub(super) fn render_result_type_alias(visibility: DeclarationVisibility, name: &str) -> String {
    format!(
        "{}type {name}<T, E> = {} | {};",
        visibility.export_prefix,
        format_result_variant(StandardVariant::ResultOk, "T"),
        format_result_variant(StandardVariant::ResultError, "E"),
    )
}

/// The type of `Some` holding `rendered_payload`.
pub(super) fn format_option_some_variant(rendered_payload: &str) -> String {
    format_standard_variant(
        "_gleam_option",
        StandardVariant::OptionSome,
        Some(rendered_payload),
    )
}

/// The type of `None`.
pub(super) fn format_option_none_variant() -> String {
    format_standard_variant("_gleam_option", StandardVariant::OptionNone, None)
}

/// The type of `Ok` or `Error` holding `rendered_payload`.
pub(super) fn format_result_variant(variant: StandardVariant, rendered_payload: &str) -> String {
    format_standard_variant("_gleam_result", variant, Some(rendered_payload))
}

pub(super) fn render_helper_declaration(
    kind: BuiltinHelperKind,
    resolved: &ResolvedHelper,
    dict_name: &str,
) -> String {
    let export_prefix = resolved.visibility.export_prefix;
    let name = resolved.ts_name.as_str();
    match kind {
        BuiltinHelperKind::BitArray => format!(
            "{export_prefix}interface {name} {{ readonly _gleam_bit_array: never; readonly buf: buffer; readonly bit_size: number; readonly bit_offset: number; }}"
        ),
        BuiltinHelperKind::UtfCodepoint => format!(
            "{export_prefix}interface {name} {{ readonly _gleam_utf_codepoint: never; readonly value: number; }}"
        ),
        BuiltinHelperKind::List => format!(
            "{export_prefix}type {name}<T> = {{ readonly first: T; readonly rest: {name}<T> }} | {EMPTY_LIST_TS_TYPE};"
        ),
        BuiltinHelperKind::GleamResult => render_result_type_alias(resolved.visibility, name),
        BuiltinHelperKind::GleamOption => render_option_type_alias(resolved.visibility, name),
        BuiltinHelperKind::Dict => format!(
            "{export_prefix}interface {name}<K, V> {{ readonly _gleam_dict: never; readonly _gleam_params: readonly [K, V]; }}"
        ),
        BuiltinHelperKind::Set => format!(
            "{export_prefix}type {name}<T> = {{ readonly _gleam_set: never; readonly {VARIANT_NAME_KEY}: \"Set\"; readonly {SET_DICT_LABEL}: {dict_name}<T, undefined> }};"
        ),
    }
}
