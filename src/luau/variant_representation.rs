use gleam_core::{
    ast::TypedExpr,
    exhaustiveness::{Variable, VariantMatch},
    type_::{FieldMap, ModuleValueConstructor, Type, ValueConstructor, ValueConstructorVariant},
};

use super::{
    module_model::{ExportedConstructor, MAX_DIRECT_FUNCTION_PARAMS},
    syntax::{
        FunctionLiteral, PropertyAccess, VARIANT_META, is_luau_identifier, quote_string,
        render_function_literal, render_property_access,
    },
};
use crate::variant_layout::{StandardVariant, VARIANT_NAME_KEY, VariantFieldKey, field_map_keys};

#[derive(Clone, Copy, PartialEq, Eq)]
pub(super) enum NativeVariant {
    Nil,
    True,
    False,
}

#[derive(Clone, Copy)]
pub(super) struct VariantConstructor<'module> {
    pub(super) type_: &'module Type,
    pub(super) name: &'module str,
    pub(super) index: u16,
    pub(super) arity: u16,
    pub(super) field_map: Option<&'module FieldMap>,
}

/// One field of a variant table being built: where it goes and the Luau expression it holds.
pub(super) struct VariantFieldValue<'key> {
    pub(super) key: VariantFieldKey<'key>,
    pub(super) value: String,
}

/// The name and field keys of a variant whose table is being built or read.
#[derive(Clone, Copy)]
pub(super) struct VariantTable<'layout> {
    pub(super) name: &'layout str,
    pub(super) field_keys: &'layout [VariantFieldKey<'layout>],
}

pub(super) fn variant_constructor(expression: &TypedExpr) -> Option<VariantConstructor<'_>> {
    if let TypedExpr::Var {
        constructor:
            ValueConstructor {
                type_,
                variant:
                    ValueConstructorVariant::Record {
                        name,
                        variant_index,
                        arity,
                        field_map,
                        ..
                    },
                ..
            },
        ..
    } = expression
    {
        return Some(VariantConstructor {
            type_: type_.as_ref(),
            name: name.as_str(),
            index: *variant_index,
            arity: *arity,
            field_map: field_map.as_ref(),
        });
    }
    if let TypedExpr::ModuleSelect {
        constructor:
            ModuleValueConstructor::Record {
                name,
                variant_index,
                arity,
                type_,
                field_map,
                ..
            },
        ..
    } = expression
    {
        return Some(VariantConstructor {
            type_: type_.as_ref(),
            name: name.as_str(),
            index: *variant_index,
            arity: *arity,
            field_map: field_map.as_ref(),
        });
    }
    None
}

/// The key of each field of the constructor, in declaration order.
pub(super) fn constructor_field_keys<'module>(
    constructor: &VariantConstructor<'module>,
) -> Vec<VariantFieldKey<'module>> {
    field_map_keys(constructor.arity, constructor.field_map)
}

pub(super) fn native_variant(type_: &Type, name: &str) -> Option<NativeVariant> {
    if type_.is_nil() {
        return Some(NativeVariant::Nil);
    }
    match (type_.is_bool(), name) {
        (true, "True") => Some(NativeVariant::True),
        (true, "False") => Some(NativeVariant::False),
        _ => None,
    }
}

pub(super) fn native_case_variant(
    variable: &Variable,
    match_: &VariantMatch,
) -> Option<NativeVariant> {
    native_variant(&variable.type_, variant_match_name(match_))
}

/// The declared name of the variant a case check tests for, never a local alias.
pub(super) fn variant_match_name(match_: &VariantMatch) -> &str {
    match match_ {
        VariantMatch::ExplicitlyMatchedOn { name, .. }
        | VariantMatch::NeverExplicitlyMatchedOn { name } => name,
    }
}

#[must_use]
pub(super) const fn native_variant_literal(variant: NativeVariant) -> &'static str {
    match variant {
        NativeVariant::Nil => "nil",
        NativeVariant::True => "true",
        NativeVariant::False => "false",
    }
}

/// The `Variant = "Name"` entry that starts every variant table.
#[must_use]
pub(super) fn render_variant_name_entry(name: &str) -> String {
    format!("{VARIANT_NAME_KEY} = {}", quote_string(name))
}

/// A condition that holds when `subject` is the variant called `name`.
#[must_use]
pub(super) fn render_variant_name_check(subject: &str, name: &str) -> String {
    format!(
        "{} == {}",
        render_property_access(PropertyAccess {
            receiver: subject,
            name: VARIANT_NAME_KEY,
        }),
        quote_string(name),
    )
}

/// Reads one field of a variant table.
#[must_use]
pub(super) fn render_variant_field_access(subject: &str, key: VariantFieldKey<'_>) -> String {
    let receiver = render_receiver(subject);
    match key {
        VariantFieldKey::Labelled { label } => render_property_access(PropertyAccess {
            receiver: &receiver,
            name: label,
        }),
        VariantFieldKey::Positional { position } => format!("{receiver}[{position}]"),
    }
}

fn render_receiver(subject: &str) -> String {
    if is_luau_identifier(subject) {
        return subject.to_owned();
    }
    format!("({subject})")
}

/// Builds a variant table holding `fields`.
#[must_use]
pub(super) fn render_variant_value(name: &str, fields: &[VariantFieldValue<'_>]) -> String {
    let mut entries = Vec::with_capacity(fields.len().saturating_add(1));
    entries.push(render_variant_name_entry(name));
    let mut implicit_position: u64 = 0;
    for field in fields {
        let entry = match field.key {
            // Gleam declares unlabelled fields before labelled ones, so they fill the table's
            // array part in order; the explicit form keeps any other order correct.
            VariantFieldKey::Positional { position }
                if position == implicit_position.saturating_add(1) =>
            {
                implicit_position = position;
                field.value.clone()
            }
            VariantFieldKey::Positional { position } => format!("[{position}] = {}", field.value),
            VariantFieldKey::Labelled { label } if is_luau_identifier(label) => {
                format!("{label} = {}", field.value)
            }
            VariantFieldKey::Labelled { label } => {
                format!("[{}] = {}", quote_string(label), field.value)
            }
        };
        entries.push(entry);
    }
    format!("setmetatable({{ {} }}, {VARIANT_META})", entries.join(", "))
}

/// Builds a standard variant table whose only field is the unlabelled payload `value`.
#[must_use]
pub(super) fn render_standard_variant_value(variant: StandardVariant, value: &str) -> String {
    render_variant_value(
        <&'static str>::from(variant),
        &[VariantFieldValue {
            key: VariantFieldKey::Positional { position: 1 },
            value: value.to_owned(),
        }],
    )
}

/// Builds a standard variant table with no fields.
#[must_use]
pub(super) fn render_standard_variant_without_fields(variant: StandardVariant) -> String {
    render_variant_value(<&'static str>::from(variant), &[])
}

/// Pairs each field key with the Luau expression of the same field.
pub(super) fn pair_field_values(
    keys: Vec<VariantFieldKey<'_>>,
    values: Vec<String>,
) -> Vec<VariantFieldValue<'_>> {
    keys.into_iter()
        .zip(values)
        .map(|(key, value)| VariantFieldValue { key, value })
        .collect()
}

pub(super) fn render_constructor(constructor: VariantConstructor<'_>) -> String {
    if let Some(value) = native_variant(constructor.type_, constructor.name) {
        return native_variant_literal(value).to_owned();
    }
    let field_keys = constructor_field_keys(&constructor);
    let table = VariantTable {
        name: constructor.name,
        field_keys: &field_keys,
    };
    if field_keys.is_empty() {
        return render_variant_value(table.name, &[]);
    }
    render_constructor_function(table)
}

pub(super) fn render_exported_constructor(constructor: &ExportedConstructor<'_>) -> String {
    let table = VariantTable {
        name: constructor.name,
        field_keys: &constructor.field_keys,
    };
    if constructor.field_keys.is_empty() {
        return format!("table.freeze({})", render_variant_value(table.name, &[]));
    }
    render_constructor_function(table)
}

fn render_constructor_function(table: VariantTable<'_>) -> String {
    if table.field_keys.len() > MAX_DIRECT_FUNCTION_PARAMS {
        let fields = table
            .field_keys
            .iter()
            .zip(1..)
            .map(|(key, argument)| VariantFieldValue {
                key: *key,
                value: format!("gleam_fields[{argument}]"),
            })
            .collect::<Vec<_>>();
        return render_function_literal(FunctionLiteral {
            parameters: "...",
            body: &format!(
                "local gleam_fields = {{ ... }}\nreturn {}",
                render_variant_value(table.name, &fields),
            ),
        });
    }
    let fields = table
        .field_keys
        .iter()
        .enumerate()
        .map(|(field, key)| VariantFieldValue {
            key: *key,
            value: format!("gleam_field_{field}"),
        })
        .collect::<Vec<_>>();
    let parameters = fields
        .iter()
        .map(|field| field.value.as_str())
        .collect::<Vec<_>>()
        .join(", ");
    render_function_literal(FunctionLiteral {
        parameters: &parameters,
        body: &format!("return {}", render_variant_value(table.name, &fields)),
    })
}
