use std::collections::BTreeSet;

use strum::IntoEnumIterator;

use super::foundation::FoundationPreludeType;

/// Gleam prelude type names that generated Roblox types must not shadow.
const RESERVED_GLEAM_TYPES: &[&str] = &[
    "Int",
    "Float",
    "String",
    "Bool",
    "Nil",
    "List",
    "Result",
    "BitArray",
    "UtfCodepoint",
];

/// Reserved Gleam keywords escaped with a trailing underscore when used as identifiers.
const GLEAM_KEYWORDS: &[&str] = &[
    "as",
    "assert",
    "auto",
    "case",
    "const",
    "delegate",
    "derive",
    "echo",
    "else",
    "fn",
    "if",
    "implement",
    "import",
    "in",
    "let",
    "macro",
    "opaque",
    "panic",
    "pub",
    "test",
    "todo",
    "try",
    "type",
    "use",
];

/// Category of Gleam identifier being sanitized, governing the prefix for leading digits.
#[derive(Clone, Copy, Debug)]
pub(super) struct IdentifierKind {
    digit_prefix: &'static str,
}

impl IdentifierKind {
    /// A Gleam module path segment.
    pub(super) const MODULE: Self = Self {
        digit_prefix: "roblox",
    };
    /// A class member function name.
    pub(super) const MEMBER: Self = Self {
        digit_prefix: "member",
    };
    /// A function parameter name or label.
    pub(super) const PARAMETER: Self = Self {
        digit_prefix: "argument",
    };
    /// An enum constructor function name.
    pub(super) const ENUM_ITEM: Self = Self {
        digit_prefix: "value",
    };
}

/// Suffix policy when two Roblox type names collide in `roblox/types.gleam`.
#[derive(Clone, Copy)]
pub(super) struct TypeCollisionKind {
    collision_suffix: &'static str,
}

impl TypeCollisionKind {
    /// A Roblox class type name.
    pub(super) const CLASS: Self = Self {
        collision_suffix: "Class",
    };
    /// A Roblox `DataType` name.
    pub(super) const DATA: Self = Self {
        collision_suffix: "Data",
    };
}

/// Suffix policy when two generated module basenames collide.
#[derive(Clone, Copy)]
pub(super) struct ModuleCollisionKind {
    collision_suffix: &'static str,
}

impl ModuleCollisionKind {
    /// A generated class module under `roblox/`.
    pub(super) const CLASS: Self = Self {
        collision_suffix: "class",
    };
    /// A generated enum module under `roblox/enums/`.
    pub(super) const ENUM: Self = Self {
        collision_suffix: "enum",
    };
}

/// Prefix attached to generated setter, event, and callback wrapper functions.
#[derive(Clone, Copy)]
pub(super) struct MemberPrefix {
    prefix: &'static str,
}

impl MemberPrefix {
    /// Property or callback setter (`set_*`).
    pub(super) const SET: Self = Self { prefix: "set" };
    /// Event connection (`on_*`).
    pub(super) const ON: Self = Self { prefix: "on" };
    /// Single-shot event connection (`once_*`).
    pub(super) const ONCE: Self = Self { prefix: "once" };
    /// Yielding event wait (`wait_*`).
    pub(super) const WAIT: Self = Self { prefix: "wait" };
}

/// Tracks claimed type names in `roblox/types.gleam` to guarantee uniqueness.
pub(super) struct TypeNameRegistry {
    claimed: BTreeSet<String>,
}

impl TypeNameRegistry {
    /// Creates a registry pre-populated with Gleam prelude and built-in Roblox types.
    #[must_use]
    pub(super) fn new() -> Self {
        let mut claimed = BTreeSet::new();
        let prelude_names = FoundationPreludeType::iter().map(<&'static str>::from);
        for name in RESERVED_GLEAM_TYPES.iter().copied().chain(prelude_names) {
            claimed.insert(name.to_owned());
        }
        Self { claimed }
    }

    /// Allocates a unique Gleam type identifier for `raw_name`.
    #[must_use]
    pub(super) fn claim(&mut self, raw_name: &str, collision_kind: TypeCollisionKind) -> String {
        let base = to_gleam_type_name(raw_name);
        if self.claimed.insert(base.clone()) {
            return base;
        }
        let suffixed = format!("{base}{}", collision_kind.collision_suffix);
        if self.claimed.insert(suffixed.clone()) {
            return suffixed;
        }
        for counter in 2_usize..=self.claimed.len() {
            let candidate = format!("{suffixed}{counter}");
            if self.claimed.insert(candidate.clone()) {
                return candidate;
            }
        }
        let next = self.claimed.len() + 1;
        let candidate = format!("{suffixed}{next}");
        self.claimed.insert(candidate.clone());
        candidate
    }
}

struct CharacterWindow {
    previous: Option<char>,
    current: char,
    next: Option<char>,
    after_next: Option<char>,
}

/// Allocates a unique Gleam module basename, disambiguating collisions with `_class` or `_enum`.
#[must_use]
pub(super) fn allocate_unique_module_name(
    raw_name: &str,
    claimed: &mut BTreeSet<String>,
    collision_kind: ModuleCollisionKind,
) -> String {
    let base = sanitize_gleam_identifier(raw_name, IdentifierKind::MODULE);
    if claimed.insert(base.clone()) {
        return base;
    }
    let suffixed = format!("{base}_{}", collision_kind.collision_suffix);
    if claimed.insert(suffixed.clone()) {
        return suffixed;
    }
    claim_unique_identifier(claimed, &suffixed)
}

/// Allocates a unique Gleam value identifier by appending `_2`, `_3`, ... on collision.
#[must_use]
pub(super) fn claim_unique_identifier(claimed: &mut BTreeSet<String>, base_name: &str) -> String {
    if claimed.insert(base_name.to_owned()) {
        return base_name.to_owned();
    }
    for counter in 2_usize..=claimed.len() {
        let candidate = format!("{base_name}_{counter}");
        if claimed.insert(candidate.clone()) {
            return candidate;
        }
    }
    let next = claimed.len() + 1;
    let candidate = format!("{base_name}_{next}");
    claimed.insert(candidate.clone());
    candidate
}

/// Converts a raw Roblox identifier into a valid Gleam `snake_case` value or module identifier.
#[must_use]
pub(super) fn sanitize_gleam_identifier(raw: &str, kind: IdentifierKind) -> String {
    let snake = to_snake_case(raw);
    let digit_prefix = kind.digit_prefix;
    let prefixed = match snake.chars().next() {
        Some(first) if first.is_ascii_lowercase() => snake,
        Some(_) => format!("{digit_prefix}_{snake}"),
        None => digit_prefix.to_owned(),
    };
    escape_gleam_keyword(&prefixed)
}

/// Formats a prefixed member identifier such as `set_position` or `on_touched`.
#[must_use]
pub(super) fn prefixed_member_identifier(prefix: MemberPrefix, raw_name: &str) -> String {
    let prefix_text = prefix.prefix;
    let snake = to_snake_case(raw_name);
    if snake.is_empty() {
        return format!("{prefix_text}_member");
    }
    format!("{prefix_text}_{snake}")
}

/// Converts a raw Roblox enum name into a Gleam type name that avoids prelude collisions.
#[must_use]
pub(super) fn safe_enum_type_name(raw_name: &str) -> String {
    let base = to_gleam_type_name(raw_name);
    if RESERVED_GLEAM_TYPES.contains(&base.as_str()) {
        return format!("{base}Enum");
    }
    base
}

/// Converts a raw Roblox name into a valid Gleam `PascalCase` type identifier.
#[must_use]
fn to_gleam_type_name(raw: &str) -> String {
    let mut output = String::with_capacity(raw.len() + 2);
    let mut capitalize_next = true;
    for ch in raw.chars() {
        if !ch.is_ascii_alphanumeric() {
            capitalize_next = true;
            continue;
        }
        if capitalize_next {
            output.push(ch.to_ascii_uppercase());
            capitalize_next = false;
        } else {
            output.push(ch);
        }
    }
    match output.chars().next() {
        Some(first) if first.is_ascii_uppercase() => output,
        Some(_) => format!("Roblox{output}"),
        None => "RobloxType".to_owned(),
    }
}

/// Converts a Roblox `PascalCase` or `camelCase` name into Gleam `snake_case`.
#[must_use]
fn to_snake_case(raw: &str) -> String {
    let normalized = raw
        .replace("CFrame", "Cframe")
        .replace("UDim2", "Udim2")
        .replace("UDim", "Udim");
    let chars: Vec<char> = normalized.chars().collect();
    let mut output = String::with_capacity(chars.len() + 4);

    for (index, &current) in chars.iter().enumerate() {
        if !current.is_ascii_alphanumeric() {
            push_separator(&mut output);
            continue;
        }
        let window = CharacterWindow {
            previous: index
                .checked_sub(1)
                .and_then(|prev| chars.get(prev))
                .copied(),
            current,
            next: chars.get(index + 1).copied(),
            after_next: chars.get(index + 2).copied(),
        };

        if current.is_ascii_uppercase() {
            if should_split_before_upper(&window) {
                push_separator(&mut output);
            }
            output.push(current.to_ascii_lowercase());
        } else if current.is_ascii_digit() {
            if should_split_before_digit(&window) {
                push_separator(&mut output);
            }
            output.push(current);
        } else {
            output.push(current);
        }
    }

    output.trim_end_matches('_').to_owned()
}

/// Returns whether `raw` is a valid Roblox enum or enum item path segment.
#[must_use]
pub(super) fn is_valid_enum_segment(raw: &str) -> bool {
    !raw.is_empty()
        && raw
            .chars()
            .all(|ch| ch.is_ascii_alphanumeric() || ch == '_')
}

/// Returns whether `raw` is a valid ASCII identifier for an `@external` target.
#[must_use]
pub(super) fn is_valid_external_identifier(raw: &str) -> bool {
    let mut chars = raw.chars();
    let Some(first) = chars.next() else {
        return false;
    };
    if !(first.is_ascii_alphabetic() || first == '_') {
        return false;
    }
    chars.all(|ch| ch.is_ascii_alphanumeric() || ch == '_')
}

fn push_separator(output: &mut String) {
    if !output.is_empty() && !output.ends_with('_') {
        output.push('_');
    }
}

#[must_use]
fn should_split_before_upper(window: &CharacterWindow) -> bool {
    let Some(prev) = window.previous else {
        return false;
    };
    if prev.is_ascii_lowercase() {
        return true;
    }
    if prev.is_ascii_uppercase() {
        return is_followed_by_lowercase(window);
    }
    if prev.is_ascii_digit() {
        let is_dimension_d = window.current == 'D' && !is_followed_by_lowercase(window);
        return !is_dimension_d;
    }
    false
}

#[must_use]
fn is_followed_by_lowercase(window: &CharacterWindow) -> bool {
    match window.next {
        Some(next) => next.is_ascii_lowercase(),
        None => false,
    }
}

#[must_use]
fn is_followed_by_d(window: &CharacterWindow) -> bool {
    match window.next {
        Some(next) => next == 'd' || next == 'D',
        None => false,
    }
}

#[must_use]
fn is_token_end_after_next(window: &CharacterWindow) -> bool {
    match window.after_next {
        Some(after_next) => !after_next.is_ascii_lowercase(),
        None => true,
    }
}

#[must_use]
fn should_split_before_digit(window: &CharacterWindow) -> bool {
    let Some(prev) = window.previous else {
        return false;
    };
    if !prev.is_ascii_alphabetic() {
        return false;
    }
    let is_dimension_digit = window.current == '2' || window.current == '3';
    let followed_by_d = is_followed_by_d(window);
    let d_ends_token = is_token_end_after_next(window);
    is_dimension_digit && followed_by_d && d_ends_token
}

#[must_use]
fn escape_gleam_keyword(identifier: &str) -> String {
    if GLEAM_KEYWORDS.contains(&identifier) {
        return format!("{identifier}_");
    }
    identifier.to_owned()
}
