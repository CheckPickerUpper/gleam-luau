use std::collections::BTreeSet;
use std::sync::Arc;

use gleam_core::{
    ast::{ArgNames, Publicity},
    type_::Type,
};

const TS_RESERVED_KEYWORDS: &[&str] = &[
    "arguments",
    "await",
    "break",
    "case",
    "catch",
    "class",
    "const",
    "continue",
    "debugger",
    "default",
    "delete",
    "do",
    "else",
    "enum",
    "eval",
    "export",
    "extends",
    "false",
    "finally",
    "for",
    "function",
    "if",
    "implements",
    "import",
    "in",
    "instanceof",
    "interface",
    "let",
    "new",
    "null",
    "package",
    "private",
    "protected",
    "public",
    "return",
    "static",
    "super",
    "switch",
    "this",
    "throw",
    "true",
    "try",
    "typeof",
    "var",
    "void",
    "while",
    "with",
    "yield",
];

#[derive(Clone, Copy)]
pub(super) enum ParameterKind {
    Regular,
    Yield,
}

pub(super) struct NamedTypeReference<'a> {
    pub(super) package: &'a str,
    pub(super) module: &'a str,
    pub(super) name: &'a str,
    pub(super) publicity: Publicity,
    pub(super) arguments: &'a [Arc<Type>],
}

#[derive(Clone, Copy)]
pub(super) struct QualifiedTypeName<'a> {
    pub(super) module: &'a str,
    pub(super) name: &'a str,
}

#[derive(Clone, Copy)]
pub(super) struct ModuleIdentity<'a> {
    pub(super) package: &'a str,
    pub(super) module: &'a str,
}

pub(super) fn is_roblox_module(identity: ModuleIdentity<'_>) -> bool {
    identity.package == "gleam_roblox" || identity.module.starts_with("roblox/")
}

pub(super) fn is_roblox_instance_type(identity: ModuleIdentity<'_>, name: &str) -> bool {
    is_roblox_module(identity) && identity.module == "roblox/types" && name == "Instance"
}

pub(super) fn is_ts_reserved_keyword(name: &str) -> bool {
    TS_RESERVED_KEYWORDS.binary_search(&name).is_ok()
}

pub(super) fn sanitize_parameter_identifier(raw: &str) -> String {
    if is_ts_reserved_keyword(raw) {
        return format!("{raw}_");
    }
    raw.to_owned()
}

fn base_parameter_name(names: &ArgNames, index: usize, kind: ParameterKind) -> String {
    match names {
        ArgNames::Named { name, .. } | ArgNames::NamedLabelled { name, .. } => {
            sanitize_parameter_identifier(name)
        }
        ArgNames::LabelledDiscard { label, .. } => sanitize_parameter_identifier(label),
        ArgNames::Discard { name, .. } if name == "_" => match kind {
            ParameterKind::Yield => "yield_".to_owned(),
            ParameterKind::Regular => format!("arg{index}"),
        },
        ArgNames::Discard { name, .. } => sanitize_parameter_identifier(name),
    }
}

pub(super) fn allocate_parameter_name(
    used_names: &mut BTreeSet<String>,
    names: &ArgNames,
    index: usize,
    kind: ParameterKind,
) -> String {
    let base = base_parameter_name(names, index, kind);
    claim_unique_name(used_names, base)
}

pub(super) fn claim_unique_name(used_names: &mut BTreeSet<String>, base: String) -> String {
    if used_names.insert(base.clone()) {
        return base;
    }
    for suffix in 2_usize.. {
        let candidate = format!("{base}_{suffix}");
        if used_names.insert(candidate.clone()) {
            return candidate;
        }
    }
    base
}
