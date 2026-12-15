use gleam_core::type_::Type;

use super::render_function_literal;

pub(super) const VARIANT_TAG: &str = "gleam_tag";

#[derive(Clone, Copy)]
pub(super) struct VariantConstructor<'module> {
    pub(super) type_: &'module Type,
    pub(super) name: &'module str,
    pub(super) index: u16,
    pub(super) arity: u16,
}

pub(super) fn native_variant(type_: &Type, name: &str) -> Option<&'static str> {
    if type_.is_nil() {
        return Some("nil");
    }
    match (type_.is_bool(), name) {
        (true, "True") => Some("true"),
        (true, "False") => Some("false"),
        _ => None,
    }
}

pub(super) fn render_variant_value(index: u16, fields: &str) -> String {
    if fields.is_empty() {
        return format!("{{ {VARIANT_TAG} = {index} }}");
    }
    format!("{{ {VARIANT_TAG} = {index}, {fields} }}")
}

pub(super) fn render_constructor(constructor: VariantConstructor<'_>) -> String {
    let VariantConstructor {
        type_,
        name,
        index,
        arity,
    } = constructor;
    if let Some(value) = native_variant(type_, name) {
        return value.to_owned();
    }
    if arity == 0 {
        return render_variant_value(index, "");
    }
    let parameters = (0..arity)
        .map(|field| format!("gleam_field_{field}"))
        .collect::<Vec<_>>()
        .join(", ");
    render_function_literal(
        &parameters,
        &format!("return {}", render_variant_value(index, &parameters)),
    )
}
