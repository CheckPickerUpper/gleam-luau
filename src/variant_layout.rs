//! The Luau table layout of a Gleam custom-type value. The Luau emitter writes this layout and
//! the TypeScript declarations describe it, so both read their keys from here.

use std::collections::BTreeMap;

use gleam_core::type_::FieldMap;

/// The table key holding a value's variant name.
///
/// Every Gleam label starts with a lowercase letter, so no field label can equal this key.
pub(crate) const VARIANT_NAME_KEY: &str = "Variant";

/// Where one field of a variant lives in its Luau table.
#[derive(Clone, Copy)]
pub(crate) enum VariantFieldKey<'label> {
    /// A labelled field sits under its label, so TypeScript reads it by name.
    Labelled { label: &'label str },
    /// An unlabelled field has no name in Gleam either, so it sits at its one-based position
    /// among all the variant's fields.
    Positional { position: u64 },
}

/// The prelude and `gleam/option` variants that runtime helpers and declarations build by name.
#[derive(Clone, Copy, strum::IntoStaticStr)]
pub(crate) enum StandardVariant {
    #[strum(serialize = "Some")]
    OptionSome,
    #[strum(serialize = "None")]
    OptionNone,
    #[strum(serialize = "Ok")]
    ResultOk,
    #[strum(serialize = "Error")]
    ResultError,
}

/// The key of each field in declaration order, given each field's label.
pub(crate) fn variant_field_keys<'label>(
    labels: impl IntoIterator<Item = Option<&'label str>>,
) -> Vec<VariantFieldKey<'label>> {
    labels
        .into_iter()
        .zip(1_u64..)
        .map(|(label, position)| match label {
            Some(label) => VariantFieldKey::Labelled { label },
            None => VariantFieldKey::Positional { position },
        })
        .collect()
}

/// The key of each field of a constructor with `arity` fields and the labels in `field_map`.
pub(crate) fn field_map_keys(arity: u16, field_map: Option<&FieldMap>) -> Vec<VariantFieldKey<'_>> {
    let labels = match field_map {
        Some(field_map) => field_map
            .fields
            .iter()
            .map(|(label, index)| (*index, label.as_str()))
            .collect::<BTreeMap<_, _>>(),
        None => BTreeMap::new(),
    };
    variant_field_keys((0..u32::from(arity)).map(|index| labels.get(&index).copied()))
}
