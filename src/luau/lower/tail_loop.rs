use gleam_core::ast::{AssignmentKind, CallArg, Statement, TypedExpr, TypedStatement};

use crate::luau::syntax::indent_lines;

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

enum SelfTailLoopStorage {
    ZeroArity,
    Direct {
        argument_slots: String,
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
    pub(super) fn new_direct(target: &'module str, arity: usize) -> Self {
        if arity == 0 {
            return Self {
                target,
                storage: SelfTailLoopStorage::ZeroArity,
                used: false,
            };
        }
        Self {
            target,
            storage: SelfTailLoopStorage::Direct {
                argument_slots: (0..arity)
                    .map(|index| format!("gleam_next_{index}"))
                    .collect::<Vec<_>>()
                    .join(", "),
            },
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

    pub(super) fn repeat(&mut self, arguments: &str) -> String {
        self.used = true;
        match &self.storage {
            SelfTailLoopStorage::ZeroArity => "continue".to_owned(),
            SelfTailLoopStorage::Direct { argument_slots } => {
                // Luau evaluates the right-hand side before overwriting any loop slot.
                format!("{argument_slots} = {arguments}\ncontinue")
            }
            SelfTailLoopStorage::PackedTable { next_var, .. } => {
                // Each call packs a fresh table so escaping closures keep earlier iterations.
                format!("{next_var} = {{ {arguments} }}\ncontinue")
            }
        }
    }

    pub(super) fn finish(self, parameters: &str, body: String) -> String {
        match self.storage {
            SelfTailLoopStorage::ZeroArity => {
                if !self.used {
                    return body;
                }
                format!("while true do\n{}\nend", indent_lines(&body))
            }
            SelfTailLoopStorage::Direct { argument_slots } => {
                if !self.used {
                    return body;
                }
                // Each iteration gets fresh locals so escaping closures keep the values they captured.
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
