use gleam_core::type_::Type;

use super::{
    stdlib_runtime::{StdlibRuntimeModule, runtime_file},
    syntax::indent_lines,
};

#[derive(Clone, Copy)]
pub(super) enum EqualityOperator {
    Equal,
    NotEqual,
}

pub(super) const fn equality_operator_token(operator: EqualityOperator) -> &'static str {
    match operator {
        EqualityOperator::Equal => "==",
        EqualityOperator::NotEqual => "~=",
    }
}

pub(super) fn render_equality_comparison(operator: EqualityOperator, call: String) -> String {
    match operator {
        EqualityOperator::Equal => call,
        EqualityOperator::NotEqual => format!("(not {call})"),
    }
}

pub(super) fn has_scalar_equality(type_: &Type) -> bool {
    type_.is_int() || type_.is_float() || type_.is_bool() || type_.is_string() || type_.is_nil()
}

pub(super) fn render_value_equality(name: &str) -> String {
    let source = runtime_file(StdlibRuntimeModule::StructuralEqual).source;
    let body_source = match source.strip_prefix("--!strict") {
        Some(rest) => rest.trim_start(),
        None => source.trim_start(),
    };
    let body = indent_lines(body_source);
    format!("local {name} = (function()\n{body}\nend)().structuralEqual\n\n")
}
