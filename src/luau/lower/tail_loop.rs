use gleam_core::ast::{AssignmentKind, CallArg, Statement, TypedArg, TypedExpr, TypedStatement};

use super::ModuleEmitter;
use crate::{CompileModuleError, luau::syntax::indent_lines};

mod function_uses;
mod inline_helper;
mod parameter_rebinding;
mod parameter_reuse;
mod while_loop;
pub(super) use function_uses::ModuleFunctionUses;
pub(super) use inline_helper::{lower_inline_tail_caller, select_inline_tail_helper};
pub(super) use parameter_reuse::classify_direct_tail_parameters;

#[derive(Clone, Copy)]
pub(super) struct SelfTailTarget<'module> {
    pub(super) module_name: &'module str,
    pub(super) function_name: &'module str,
}

pub(super) fn statements_contain_self_tail_call(
    target: SelfTailTarget<'_>,
    statements: &[TypedStatement],
) -> bool {
    match statements.last() {
        Some(last) => statement_contains_self_tail_call(target, last),
        None => false,
    }
}

pub(super) fn expr_contains_self_tail_call(target: SelfTailTarget<'_>, expr: &TypedExpr) -> bool {
    match expr {
        TypedExpr::Call { fun, .. } => matches!(
            fun.module_function_name(),
            Some((module, function))
                if module == target.module_name && function == target.function_name
        ),
        TypedExpr::Block { statements, .. } => {
            statements_contain_self_tail_call(target, statements.as_slice())
        }
        TypedExpr::Case { clauses, .. } => clauses
            .iter()
            .any(|clause| expr_contains_self_tail_call(target, &clause.then)),
        TypedExpr::Pipeline { finally, .. } => {
            if let TypedExpr::Echo {
                expression: None, ..
            } = finally.as_ref()
            {
                return false;
            }
            expr_contains_self_tail_call(target, finally)
        }
        TypedExpr::Int { .. }
        | TypedExpr::Float { .. }
        | TypedExpr::String { .. }
        | TypedExpr::Var { .. }
        | TypedExpr::Fn { .. }
        | TypedExpr::List { .. }
        | TypedExpr::BinOp { .. }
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
        | TypedExpr::NegateBool { .. }
        | TypedExpr::NegateInt { .. }
        | TypedExpr::Invalid { .. } => false,
    }
}

fn statement_contains_self_tail_call(
    target: SelfTailTarget<'_>,
    statement: &TypedStatement,
) -> bool {
    match statement {
        Statement::Expression(expression) => expr_contains_self_tail_call(target, expression),
        Statement::Assignment(assignment) => match assignment.kind {
            AssignmentKind::Let | AssignmentKind::Generated => {
                expr_contains_self_tail_call(target, &assignment.value)
            }
            AssignmentKind::Assert { .. } => false,
        },
        Statement::Use(use_) => expr_contains_self_tail_call(target, &use_.call),
        Statement::Assert(_) => false,
    }
}

pub(super) fn self_tail_call<'module>(
    module_name: &str,
    expression: &'module TypedExpr,
) -> Option<(&'module str, &'module [CallArg<TypedExpr>])> {
    if let TypedExpr::Call { fun, arguments, .. } = expression
        && let Some((module, function)) = fun.module_function_name()
        && module == module_name
    {
        return Some((function, arguments.as_slice()));
    }
    None
}

#[derive(Clone, Copy)]
pub(super) enum PackedTailSource {
    DirectParameters,
    Varargs,
}

#[derive(Clone, Copy)]
pub(super) enum DirectTailParameters {
    FreshEachIteration,
    ReuseLoopSlots,
}

#[derive(Clone, Copy, PartialEq, Eq)]
pub(super) struct TailParameterSlot {
    frame: usize,
    position: usize,
}

impl TailParameterSlot {
    pub(super) fn name(self) -> String {
        tail_slot_name(self.position)
    }

    pub(super) const fn is_in_frame(self, frame: usize) -> bool {
        self.frame == frame
    }

    pub(super) const fn is_at_position(self, position: usize) -> bool {
        self.position == position
    }
}

fn tail_slot_name(position: usize) -> String {
    format!("gleam_next_{position}")
}

fn render_tail_slot_names(slots: impl IntoIterator<Item = TailParameterSlot>) -> String {
    slots
        .into_iter()
        .map(TailParameterSlot::name)
        .collect::<Vec<_>>()
        .join(", ")
}

fn reusable_tail_slots(frame: usize, arity: usize) -> Vec<TailParameterSlot> {
    (0..arity)
        .map(|position| TailParameterSlot { frame, position })
        .collect()
}

fn bind_reusable_parameters(
    emitter: &mut ModuleEmitter<'_, '_>,
    arguments: &[TypedArg],
    slots: &[TailParameterSlot],
) {
    for (argument, &slot) in arguments.iter().zip(slots) {
        if let Some(name) = argument.get_variable_name() {
            emitter.bind_tail_parameter(name, slot);
        }
    }
}

enum SelfTailLoopStorage {
    ZeroArity,
    FreshParameters {
        argument_slots: String,
    },
    ReusableParameters {
        slots: Vec<TailParameterSlot>,
    },
    PackedTable {
        next_var: String,
        iter_var: String,
        source: PackedTailSource,
    },
}

pub(in crate::luau) struct SelfTailLoop<'module> {
    target: &'module str,
    storage: SelfTailLoopStorage,
    used: bool,
}

impl<'module> SelfTailLoop<'module> {
    pub(super) fn new_direct(
        emitter: &mut ModuleEmitter<'module, '_>,
        target: &'module str,
        arguments: &[TypedArg],
        parameter_lifetime: DirectTailParameters,
    ) -> Self {
        if arguments.is_empty() {
            return Self {
                target,
                storage: SelfTailLoopStorage::ZeroArity,
                used: false,
            };
        }
        let storage = match parameter_lifetime {
            DirectTailParameters::FreshEachIteration => {
                emitter.bind_direct_parameters(arguments);
                let argument_slots = (0..arguments.len())
                    .map(tail_slot_name)
                    .collect::<Vec<_>>()
                    .join(", ");
                SelfTailLoopStorage::FreshParameters { argument_slots }
            }
            DirectTailParameters::ReuseLoopSlots => {
                let slots = reusable_tail_slots(emitter.current_scope_id, arguments.len());
                bind_reusable_parameters(emitter, arguments, &slots);
                SelfTailLoopStorage::ReusableParameters { slots }
            }
        };
        Self {
            target,
            storage,
            used: false,
        }
    }

    pub(super) fn new_packed(
        target: &'module str,
        scope_id: usize,
        source: PackedTailSource,
    ) -> (Self, String) {
        let next_var = format!("gleam_next_{scope_id}");
        let iter_var = format!("gleam_iter_{scope_id}");
        let loop_state = Self {
            target,
            storage: SelfTailLoopStorage::PackedTable {
                next_var,
                iter_var: iter_var.clone(),
                source,
            },
            used: false,
        };
        (loop_state, iter_var)
    }

    pub(super) fn target(&self) -> &'module str {
        self.target
    }

    pub(super) fn reusable_parameter_header(&self) -> Option<String> {
        match &self.storage {
            SelfTailLoopStorage::ReusableParameters { slots } => {
                Some(render_tail_slot_names(slots.iter().copied()))
            }
            SelfTailLoopStorage::ZeroArity
            | SelfTailLoopStorage::FreshParameters { .. }
            | SelfTailLoopStorage::PackedTable { .. } => None,
        }
    }

    pub(super) fn lower_repeat(
        &mut self,
        emitter: &mut ModuleEmitter<'module, '_>,
        arguments: &'module [CallArg<TypedExpr>],
    ) -> Result<String, CompileModuleError> {
        let statement = match &self.storage {
            SelfTailLoopStorage::ZeroArity => {
                drop(emitter.lower_call_arguments(arguments)?);
                "continue".to_owned()
            }
            SelfTailLoopStorage::FreshParameters { argument_slots } => {
                let values = emitter.lower_call_arguments(arguments)?;
                format!("{argument_slots} = {values}\ncontinue")
            }
            SelfTailLoopStorage::ReusableParameters { slots } => {
                match lower_reusable_parameter_update(emitter, slots, arguments)? {
                    Some(assignment) => format!("{assignment}\ncontinue"),
                    None => "continue".to_owned(),
                }
            }
            SelfTailLoopStorage::PackedTable { next_var, .. } => {
                let values = emitter.lower_call_arguments(arguments)?;
                format!("{next_var} = {{ {values} }}\ncontinue")
            }
        };
        self.used = true;
        Ok(statement)
    }

    pub(super) fn finish(self, parameters: &str, body: String) -> String {
        match self.storage {
            SelfTailLoopStorage::ZeroArity | SelfTailLoopStorage::ReusableParameters { .. } => {
                if !self.used {
                    return body;
                }
                format!("while true do\n{}\nend", indent_lines(&body))
            }
            SelfTailLoopStorage::FreshParameters { argument_slots } => {
                if !self.used {
                    return body;
                }
                let iteration =
                    indent_lines(&format!("local {parameters} = {argument_slots}\n{body}"));
                format!("local {argument_slots} = {parameters}\nwhile true do\n{iteration}\nend")
            }
            SelfTailLoopStorage::PackedTable {
                next_var,
                iter_var,
                source,
            } => {
                let initial_items = match source {
                    PackedTailSource::DirectParameters => parameters,
                    PackedTailSource::Varargs => "...",
                };
                if !self.used {
                    return format!("local {iter_var} = {{ {initial_items} }}\n{body}");
                }
                let iteration = indent_lines(&format!("local {iter_var} = {next_var}\n{body}"));
                format!("local {next_var} = {{ {initial_items} }}\nwhile true do\n{iteration}\nend")
            }
        }
    }
}

struct TailParameterUpdate<'module> {
    destination: TailParameterSlot,
    value: &'module TypedExpr,
}

fn lower_reusable_parameter_update<'module>(
    emitter: &mut ModuleEmitter<'module, '_>,
    slots: &[TailParameterSlot],
    arguments: &'module [CallArg<TypedExpr>],
) -> Result<Option<String>, CompileModuleError> {
    if slots.len() != arguments.len() {
        let values = emitter.lower_call_arguments(arguments)?;
        let destinations = render_tail_slot_names(slots.iter().copied());
        return Ok(Some(format!("{destinations} = {values}")));
    }

    let mut updates = Vec::new();
    for (slot, argument) in slots.iter().zip(arguments) {
        if emitter.resolve_tail_parameter(&argument.value) == Some(*slot) {
            continue;
        }
        updates.push(TailParameterUpdate {
            destination: *slot,
            value: &argument.value,
        });
    }
    if updates.is_empty() {
        return Ok(None);
    }

    let values = emitter.lower_expression_list(updates.iter().map(|update| update.value))?;
    let destinations = render_tail_slot_names(updates.iter().map(|update| update.destination));
    Ok(Some(format!("{destinations} = {values}")))
}
