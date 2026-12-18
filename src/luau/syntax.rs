pub(super) const EMPTY_LIST: &str = "gleam_empty_list";
pub(super) const TUPLE_HELPER: &str = "gleam_tuple";
pub(super) const LIST_FIRST: &str = "first";
pub(super) const LIST_REST: &str = "rest";
pub(super) const INLINE_LIST_MAX_ELEMENTS: usize = 16;
pub(super) const LIST_FROM_ARRAY_HELPER: &str = "gleam_list_from_array";
pub(super) const VARIANT_META: &str = "gleam_variant_meta";

const LUAU_KEYWORDS: &[&str] = &[
    "and", "break", "do", "else", "elseif", "end", "false", "for", "function", "if", "in", "local",
    "nil", "not", "or", "repeat", "return", "then", "true", "until", "while",
];

/// Returns whether `name` is a valid non-keyword Luau identifier.
#[must_use]
pub(crate) fn is_luau_identifier(name: &str) -> bool {
    let mut bytes = name.bytes();
    let Some(first) = bytes.next() else {
        return false;
    };
    if !(first.is_ascii_alphabetic() || first == b'_') {
        return false;
    }
    if !bytes.all(|byte| byte.is_ascii_alphanumeric() || byte == b'_') {
        return false;
    }
    !LUAU_KEYWORDS.contains(&name)
}

#[must_use]
pub(super) fn quote_string(value: &str) -> String {
    format!("\"{}\"", value.escape_default())
}

#[must_use]
pub(super) fn local_name(name: &str) -> String {
    format!("gleam_local_{name}")
}

#[must_use]
pub(super) fn indent_lines(source: &str) -> String {
    source
        .lines()
        .map(|line| format!("    {line}"))
        .collect::<Vec<_>>()
        .join("\n")
}

#[derive(Clone, Copy)]
pub(super) struct PropertyAccess<'a> {
    pub(super) receiver: &'a str,
    pub(super) name: &'a str,
}

#[derive(Clone, Copy)]
pub(super) struct LuauCall<'a> {
    pub(super) function: &'a str,
    pub(super) arguments: &'a str,
}

#[derive(Clone, Copy)]
pub(super) struct FunctionLiteral<'a> {
    pub(super) parameters: &'a str,
    pub(super) body: &'a str,
}

#[must_use]
pub(super) fn render_property_access(access: PropertyAccess<'_>) -> String {
    if is_luau_identifier(access.name) {
        return format!("{}.{}", access.receiver, access.name);
    }
    format!("{}[{}]", access.receiver, quote_string(access.name))
}

#[must_use]
pub(super) fn render_tuple_literal(len: usize, values: &str) -> String {
    if values.is_empty() {
        return format!("{TUPLE_HELPER}({len}, {{}})");
    }
    format!("{TUPLE_HELPER}({len}, {{ {values} }})")
}

#[must_use]
pub(super) fn render_list_values(elements: &[String], tail: Option<&str>) -> String {
    if elements.len() > INLINE_LIST_MAX_ELEMENTS {
        let tail = match tail {
            Some(tail) => tail,
            None => EMPTY_LIST,
        };
        return format!(
            "{LIST_FROM_ARRAY_HELPER}({{ {} }}, {}, {tail})",
            elements.join(", "),
            elements.len(),
        );
    }
    let mut source = String::new();
    for element in elements {
        source.push_str("{ ");
        source.push_str(LIST_FIRST);
        source.push_str(" = ");
        source.push_str(element);
        source.push_str(", ");
        source.push_str(LIST_REST);
        source.push_str(" = ");
    }
    match tail {
        Some(tail) => source.push_str(tail),
        None => source.push_str(EMPTY_LIST),
    }
    for _ in elements {
        source.push_str(" }");
    }
    source
}

#[must_use]
pub(super) fn render_positional_field(value: &str, index: u64) -> String {
    format!("({value})[{}]", index + 1)
}

#[must_use]
pub(super) fn render_single_value_call(call: LuauCall<'_>) -> String {
    // A Gleam expression has one value even when Luau returns several.
    format!("(({})({}))", call.function, call.arguments)
}

#[must_use]
pub(super) fn render_function_literal(literal: FunctionLiteral<'_>) -> String {
    let body = indent_lines(literal.body);
    format!("function({})\n{body}\nend", literal.parameters)
}
