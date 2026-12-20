use gleam_core::{
    ast::{AssignmentKind, BinOp, CallArg, Pattern, Statement, TypedExpr, TypedStatement},
    type_::{ValueConstructorVariant, error::VariableDeclaration},
};
use src_span::SrcSpan;

use super::TailParameterSlot;
use crate::{
    CompileModuleError,
    luau::{equality::has_scalar_equality, lower::ModuleEmitter},
};

struct ParameterRebinding<'module> {
    destination: TailParameterSlot,
    declaration: SrcSpan,
    value: &'module TypedExpr,
}

pub(super) fn try_lower_in_place_iteration<'module>(
    emitter: &mut ModuleEmitter<'module, '_>,
    statements: &'module [TypedStatement],
    slots: &[TailParameterSlot],
    arguments: &'module [CallArg<TypedExpr>],
) -> Result<Option<String>, CompileModuleError> {
    let Some(updates) = find_parameter_rebindings(emitter, statements, slots, arguments) else {
        return Ok(None);
    };
    let mut lines = Vec::with_capacity(updates.len());
    for update in updates {
        let destination = update.destination.name();
        lines.push(emitter.lower_with_scoped_hoisting(|emitter| {
            let value = emitter.lower_expression(update.value)?;
            Ok(format!("{destination} = {value}"))
        })?);
    }
    Ok(Some(lines.join("\n")))
}

fn find_parameter_rebindings<'module>(
    emitter: &ModuleEmitter<'_, '_>,
    statements: &'module [TypedStatement],
    slots: &[TailParameterSlot],
    arguments: &'module [CallArg<TypedExpr>],
) -> Option<Vec<ParameterRebinding<'module>>> {
    if statements.is_empty() || statements.len() > slots.len() || arguments.len() != slots.len() {
        return None;
    }
    let mut updates: Vec<ParameterRebinding<'module>> = Vec::with_capacity(statements.len());
    for statement in statements {
        let Statement::Assignment(assignment) = statement else {
            return None;
        };
        let AssignmentKind::Let = assignment.kind else {
            return None;
        };
        let Pattern::Variable {
            name,
            location,
            type_,
            ..
        } = &assignment.pattern
        else {
            return None;
        };
        let destination = emitter.resolve_tail_parameter_shadow(name)?;
        if !has_scalar_equality(type_)
            || location.start >= location.end
            || updates
                .iter()
                .any(|update| update.destination == destination)
            || !uses_only_destination(emitter, &assignment.value, destination)
        {
            return None;
        }
        updates.push(ParameterRebinding {
            destination,
            declaration: *location,
            value: &assignment.value,
        });
    }

    for (&slot, argument) in slots.iter().zip(arguments) {
        match updates.iter().find(|update| update.destination == slot) {
            Some(update) => {
                if let TypedExpr::Var { constructor, .. } = &argument.value
                    && let ValueConstructorVariant::LocalVariable { location, origin } =
                        &constructor.variant
                    && let VariableDeclaration::LetPattern = &origin.declaration
                    && *location == update.declaration
                {
                    continue;
                }
                return None;
            }
            None => {
                if emitter.resolve_tail_parameter(&argument.value) != Some(slot) {
                    return None;
                }
            }
        }
    }
    Some(updates)
}

fn uses_only_destination(
    emitter: &ModuleEmitter<'_, '_>,
    expression: &TypedExpr,
    destination: TailParameterSlot,
) -> bool {
    match expression {
        TypedExpr::Int { .. } | TypedExpr::Float { .. } | TypedExpr::String { .. } => true,
        TypedExpr::Var { .. } => emitter.resolve_tail_parameter(expression) == Some(destination),
        TypedExpr::BinOp {
            operator:
                BinOp::AddInt
                | BinOp::AddFloat
                | BinOp::SubInt
                | BinOp::SubFloat
                | BinOp::MultInt
                | BinOp::MultFloat,
            left,
            right,
            ..
        } => {
            uses_only_destination(emitter, left, destination)
                && uses_only_destination(emitter, right, destination)
        }
        TypedExpr::NegateBool { value, .. } | TypedExpr::NegateInt { value, .. } => {
            uses_only_destination(emitter, value, destination)
        }
        TypedExpr::Block { .. }
        | TypedExpr::Pipeline { .. }
        | TypedExpr::Fn { .. }
        | TypedExpr::List { .. }
        | TypedExpr::Call { .. }
        | TypedExpr::BinOp { .. }
        | TypedExpr::Case { .. }
        | TypedExpr::RecordAccess { .. }
        | TypedExpr::PositionalAccess { .. }
        | TypedExpr::ModuleSelect { .. }
        | TypedExpr::Tuple { .. }
        | TypedExpr::TupleIndex { .. }
        | TypedExpr::Todo { .. }
        | TypedExpr::Panic { .. }
        | TypedExpr::Echo { .. }
        | TypedExpr::BitArray { .. }
        | TypedExpr::RecordUpdate { .. }
        | TypedExpr::Invalid { .. } => false,
    }
}
