use std::collections::BTreeSet;

use super::{
    lower::{ArityMismatch, AssignmentSlot, AssignmentTarget, CallSite, render_assignment},
    marshal::LoweredArgument,
    spec::{ArityRule, IntrinsicDeclaration, RobloxIntrinsic},
};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{lower::ModuleEmitter, syntax::is_luau_identifier},
};

pub(super) const SPEC_INSERT_RECORD_PREFIX: &str = "roblox:insert_record:";
const FIELD_SEPARATOR: char = ':';

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct RecordFieldNames<'module>(&'module str);

fn record_fields(fields: RecordFieldNames<'_>) -> impl Iterator<Item = &str> {
    fields.0.split(FIELD_SEPARATOR)
}

fn record_insertion_arity(fields: RecordFieldNames<'_>) -> usize {
    record_fields(fields).count().saturating_add(2)
}

pub(super) fn parse_record_insertion<'module>(
    declaration: IntrinsicDeclaration<'module>,
    field_names: &'module str,
) -> Result<(RobloxIntrinsic<'module>, ArityRule), LuauRefusal> {
    if declaration.target != "insert" {
        return Err(LuauRefusal::InvalidRobloxIntrinsicTarget {
            directive: declaration.specifier.to_owned(),
            target: declaration.target.to_owned(),
        });
    }
    let mut seen = BTreeSet::new();
    for field in field_names.split(FIELD_SEPARATOR) {
        if !is_luau_identifier(field) {
            return Err(LuauRefusal::InvalidRobloxRecordField {
                directive: declaration.specifier.to_owned(),
                field: field.to_owned(),
            });
        }
        if !seen.insert(field) {
            return Err(LuauRefusal::DuplicateRobloxRecordField {
                directive: declaration.specifier.to_owned(),
                field: field.to_owned(),
            });
        }
    }
    if !declaration.return_type.is_nil() {
        return Err(LuauRefusal::InvalidRobloxIntrinsicReturn {
            directive: declaration.specifier.to_owned(),
            expected: "Nil",
            actual: format!("{:?}", declaration.return_type),
        });
    }
    let fields = RecordFieldNames(field_names);
    Ok((
        RobloxIntrinsic::InsertRecord(fields),
        ArityRule::Exact(record_insertion_arity(fields)),
    ))
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) fn render_record_insertion(
        &mut self,
        fields: RecordFieldNames<'module>,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let expected = record_insertion_arity(fields);
        match arguments {
            [receiver, key, values @ ..] if arguments.len() == expected => {
                let receiver = self.materialize_gleam_argument(&receiver.value);
                let key = self.materialize_gleam_argument(&key.value);
                let fields = record_fields(fields)
                    .zip(values)
                    .map(|(field, value)| {
                        let value = self.materialize_gleam_argument(&value.value);
                        format!("{field} = {value}")
                    })
                    .collect::<Vec<_>>()
                    .join(", ");
                Ok(render_assignment(
                    AssignmentTarget {
                        receiver: &receiver,
                        slot: AssignmentSlot::Index(&key),
                        value: &format!("{{ {fields} }}"),
                    },
                    site.position,
                ))
            }
            _ => Err(self.refuse_arity(ArityMismatch {
                location: site.location,
                directive: site.directive,
                expected: &expected.to_string(),
                actual: arguments.len(),
            })),
        }
    }
}
