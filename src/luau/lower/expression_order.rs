use gleam_core::{
    ast::{BinOp, CallArg, TypedClause, TypedExpr},
    exhaustiveness::CompiledCase,
};

use super::{
    ModuleEmitter,
    register_budget::{
        BudgetSnapshot, MAX_INLINE_EXPR_REGISTERS, inline_bool_case_subject, match_inline_bool_case,
    },
    statements::{HoistReservation, OrderGuard},
};
use crate::{
    CompileModuleError,
    luau::{
        module_model::{MAX_DIRECT_CALL_ARGS, MAX_INLINE_EXPR_DEPTH, MAX_SYNTAX_DEPTH},
        syntax::INLINE_LIST_MAX_ELEMENTS,
    },
};

#[derive(Clone, Copy)]
pub(super) struct ExpressionDepth {
    pub(super) expr: usize,
    pub(super) syntax: usize,
}

impl ExpressionDepth {
    fn child_for(self, expression: &TypedExpr) -> Self {
        Self {
            expr: child_expr_depth(expression, self.expr),
            syntax: self.syntax,
        }
    }

    const fn with_syntax_delta(self, delta: usize) -> Self {
        Self {
            expr: self.expr,
            syntax: self.syntax.saturating_add(delta),
        }
    }
}

#[derive(Clone, Copy)]
pub(super) enum TailHoisting {
    Hoistable,
    Direct,
}

#[derive(Clone, Copy)]
struct SpilledPrefixPlan {
    last_hoistable: usize,
    enclosing_registers: usize,
}

fn is_deep_breakable_expr(expression: &TypedExpr) -> bool {
    match expression {
        TypedExpr::List { elements, .. } => !elements.is_empty(),
        TypedExpr::Call { .. }
        | TypedExpr::Tuple { .. }
        | TypedExpr::BinOp { .. }
        | TypedExpr::BitArray { .. }
        | TypedExpr::RecordUpdate { .. }
        | TypedExpr::RecordAccess { .. }
        | TypedExpr::PositionalAccess { .. }
        | TypedExpr::TupleIndex { .. }
        | TypedExpr::NegateBool { .. }
        | TypedExpr::NegateInt { .. }
        | TypedExpr::Todo { .. }
        | TypedExpr::Panic { .. }
        | TypedExpr::Echo { .. }
        | TypedExpr::Case { .. } => true,
        TypedExpr::Int { .. }
        | TypedExpr::Float { .. }
        | TypedExpr::String { .. }
        | TypedExpr::Var { .. }
        | TypedExpr::ModuleSelect { .. }
        | TypedExpr::Fn { .. }
        | TypedExpr::Block { .. }
        | TypedExpr::Pipeline { .. }
        | TypedExpr::Invalid { .. } => false,
    }
}

pub(super) const fn list_enclosing_registers(element_count: usize) -> usize {
    if element_count == 0 {
        return 0;
    }
    if element_count <= INLINE_LIST_MAX_ELEMENTS {
        return element_count.saturating_add(3);
    }
    table_list_enclosing_registers(element_count)
}

const fn table_list_enclosing_registers(element_count: usize) -> usize {
    if element_count < 50 {
        return element_count.saturating_add(4);
    }
    54
}

pub(super) const fn tuple_enclosing_registers(element_count: usize) -> usize {
    table_list_enclosing_registers(element_count).saturating_add(2)
}

pub(in crate::luau) const fn bit_array_enclosing_registers(segment_count: usize) -> usize {
    if segment_count < 50 {
        return segment_count.saturating_add(6);
    }
    56
}

const fn call_enclosing_registers(argument_count: usize) -> usize {
    if argument_count > MAX_DIRECT_CALL_ARGS + 2 {
        return 56;
    }
    argument_count.saturating_add(5)
}

fn immediate_expr_registers(expression: &TypedExpr) -> usize {
    match expression {
        TypedExpr::List { elements, .. } => list_enclosing_registers(elements.len()),
        TypedExpr::Tuple { elements, .. } => tuple_enclosing_registers(elements.len()),
        TypedExpr::Call { arguments, .. } | TypedExpr::RecordUpdate { arguments, .. } => {
            call_enclosing_registers(arguments.len())
        }
        TypedExpr::BitArray { segments, .. } => bit_array_enclosing_registers(segments.len()),
        TypedExpr::BinOp { .. }
        | TypedExpr::Echo { .. }
        | TypedExpr::Todo { .. }
        | TypedExpr::Panic { .. }
        | TypedExpr::Case { .. } => 4,
        TypedExpr::RecordAccess { .. }
        | TypedExpr::PositionalAccess { .. }
        | TypedExpr::TupleIndex { .. }
        | TypedExpr::NegateBool { .. }
        | TypedExpr::NegateInt { .. } => 2,
        TypedExpr::Int { .. }
        | TypedExpr::Float { .. }
        | TypedExpr::String { .. }
        | TypedExpr::Var { .. }
        | TypedExpr::ModuleSelect { .. }
        | TypedExpr::Fn { .. }
        | TypedExpr::Block { .. }
        | TypedExpr::Pipeline { .. }
        | TypedExpr::Invalid { .. } => 0,
    }
}

pub(super) fn should_break_expression(
    expression: &TypedExpr,
    depth: ExpressionDepth,
    budget: BudgetSnapshot,
) -> bool {
    if !is_deep_breakable_expr(expression) {
        return false;
    }
    if depth.syntax >= MAX_SYNTAX_DEPTH {
        return true;
    }
    if depth.expr >= MAX_INLINE_EXPR_DEPTH
        || (depth.expr > 0 && depth.syntax.saturating_add(depth.expr) >= MAX_INLINE_EXPR_DEPTH)
    {
        return true;
    }
    (depth.expr > 0 || budget.reserved_expression_registers() > 0)
        && budget
            .active_locals()
            .saturating_add(budget.reserved_expression_registers())
            .saturating_add(immediate_expr_registers(expression))
            > MAX_INLINE_EXPR_REGISTERS
}

pub(super) fn child_expr_depth(expression: &TypedExpr, depth: usize) -> usize {
    if let TypedExpr::List { elements, .. } = expression {
        if elements.is_empty() {
            return depth;
        }
        if elements.len() <= INLINE_LIST_MAX_ELEMENTS {
            return depth.saturating_add(elements.len());
        }
        return depth.saturating_add(1);
    }
    if is_deep_breakable_expr(expression) {
        return depth.saturating_add(1);
    }
    depth
}

fn last_hoistable_index(
    prefix: &[&TypedExpr],
    tail_hoisting: TailHoisting,
    depth: ExpressionDepth,
    budget: BudgetSnapshot,
) -> Option<usize> {
    match tail_hoisting {
        TailHoisting::Hoistable => Some(prefix.len()),
        TailHoisting::Direct => prefix
            .iter()
            .enumerate()
            .skip(1)
            .rfind(|(_, expression)| expr_contains_hoistable_compound(expression, depth, budget))
            .map(|(index, _)| index),
    }
}

pub(super) fn tail_hoisting_for(
    expression: &TypedExpr,
    depth: ExpressionDepth,
    budget: BudgetSnapshot,
) -> TailHoisting {
    if expr_contains_hoistable_compound(expression, depth, budget) {
        return TailHoisting::Hoistable;
    }
    TailHoisting::Direct
}

fn is_order_independent(expression: &TypedExpr) -> bool {
    match expression {
        TypedExpr::Int { .. }
        | TypedExpr::Float { .. }
        | TypedExpr::String { .. }
        | TypedExpr::Var { .. }
        | TypedExpr::ModuleSelect { .. }
        | TypedExpr::Fn { .. } => true,
        TypedExpr::Call { .. }
        | TypedExpr::BinOp { .. }
        | TypedExpr::NegateBool { .. }
        | TypedExpr::NegateInt { .. }
        | TypedExpr::Case { .. }
        | TypedExpr::Block { .. }
        | TypedExpr::Pipeline { .. }
        | TypedExpr::List { .. }
        | TypedExpr::Tuple { .. }
        | TypedExpr::RecordAccess { .. }
        | TypedExpr::PositionalAccess { .. }
        | TypedExpr::TupleIndex { .. }
        | TypedExpr::RecordUpdate { .. }
        | TypedExpr::Todo { .. }
        | TypedExpr::Panic { .. }
        | TypedExpr::Echo { .. }
        | TypedExpr::BitArray { .. }
        | TypedExpr::Invalid { .. } => false,
    }
}

pub(super) fn expr_exceeds_inline_budget(
    expression: &TypedExpr,
    depth: ExpressionDepth,
    budget: BudgetSnapshot,
) -> bool {
    if should_break_expression(expression, depth, budget) {
        return true;
    }
    let next_depth = depth.child_for(expression);
    let next_budget = budget.with_extra_registers(immediate_expr_registers(expression));
    match expression {
        TypedExpr::Call { fun, arguments, .. } => {
            expr_exceeds_inline_budget(fun, next_depth, next_budget)
                || arguments.iter().any(|argument| {
                    expr_exceeds_inline_budget(&argument.value, next_depth, next_budget)
                })
        }
        TypedExpr::BinOp { left, right, .. } => {
            expr_exceeds_inline_budget(left, next_depth, next_budget)
                || expr_exceeds_inline_budget(right, next_depth, next_budget)
        }
        TypedExpr::NegateBool { value, .. }
        | TypedExpr::NegateInt { value, .. }
        | TypedExpr::RecordAccess { record: value, .. }
        | TypedExpr::PositionalAccess { record: value, .. }
        | TypedExpr::TupleIndex { tuple: value, .. } => {
            expr_exceeds_inline_budget(value, next_depth, next_budget)
        }
        TypedExpr::List { elements, tail, .. } => {
            elements
                .iter()
                .any(|element| expr_exceeds_inline_budget(element, next_depth, next_budget))
                || optional_expr_exceeds_inline_budget(tail.as_deref(), next_depth, next_budget)
        }
        TypedExpr::Tuple { elements, .. } => elements
            .iter()
            .any(|element| expr_exceeds_inline_budget(element, next_depth, next_budget)),
        TypedExpr::RecordUpdate {
            updated_record,
            updated_record_assigned_name,
            constructor,
            arguments,
            ..
        } => match updated_record_assigned_name {
            Some(_) => expr_exceeds_inline_budget(updated_record, next_depth, next_budget),
            None => {
                expr_exceeds_inline_budget(constructor, next_depth, next_budget)
                    || arguments.iter().any(|argument| {
                        expr_exceeds_inline_budget(&argument.value, next_depth, next_budget)
                    })
            }
        },
        TypedExpr::Todo { message, .. } | TypedExpr::Panic { message, .. } => {
            optional_expr_exceeds_inline_budget(message.as_deref(), next_depth, next_budget)
        }
        TypedExpr::Echo {
            expression,
            message,
            ..
        } => {
            optional_expr_exceeds_inline_budget(expression.as_deref(), next_depth, next_budget)
                || optional_expr_exceeds_inline_budget(message.as_deref(), next_depth, next_budget)
        }
        TypedExpr::BitArray { segments, .. } => segments.iter().any(|segment| {
            expr_exceeds_inline_budget(&segment.value, next_depth, next_budget)
                || optional_expr_exceeds_inline_budget(segment.size(), next_depth, next_budget)
        }),
        TypedExpr::Case {
            subjects,
            clauses,
            compiled_case,
            ..
        } => case_exceeds_inline_budget(subjects, clauses, compiled_case, next_depth, next_budget),
        TypedExpr::Int { .. }
        | TypedExpr::Float { .. }
        | TypedExpr::String { .. }
        | TypedExpr::Var { .. }
        | TypedExpr::ModuleSelect { .. }
        | TypedExpr::Fn { .. }
        | TypedExpr::Block { .. }
        | TypedExpr::Pipeline { .. }
        | TypedExpr::Invalid { .. } => false,
    }
}

fn case_exceeds_inline_budget(
    subjects: &[TypedExpr],
    clauses: &[TypedClause],
    compiled_case: &CompiledCase,
    next_depth: ExpressionDepth,
    next_budget: BudgetSnapshot,
) -> bool {
    let Some((subject, indices)) = match_inline_bool_case(subjects, compiled_case) else {
        return false;
    };
    let branch_depth = next_depth.with_syntax_delta(2);
    let true_exceeds = optional_expr_exceeds_inline_budget(
        clauses
            .get(indices.when_true_index)
            .map(|clause| &clause.then),
        branch_depth,
        next_budget,
    );
    let false_exceeds = optional_expr_exceeds_inline_budget(
        clauses
            .get(indices.when_false_index)
            .map(|clause| &clause.then),
        branch_depth,
        next_budget,
    );
    expr_exceeds_inline_budget(subject, branch_depth, next_budget) || true_exceeds || false_exceeds
}

fn optional_expr_exceeds_inline_budget(
    expression: Option<&TypedExpr>,
    depth: ExpressionDepth,
    budget: BudgetSnapshot,
) -> bool {
    match expression {
        Some(expression) => expr_exceeds_inline_budget(expression, depth, budget),
        None => false,
    }
}

fn optional_expr_contains_hoistable_compound(
    expression: Option<&TypedExpr>,
    depth: ExpressionDepth,
    budget: BudgetSnapshot,
) -> bool {
    match expression {
        Some(expression) => expr_contains_hoistable_compound(expression, depth, budget),
        None => false,
    }
}

fn expr_contains_hoistable_compound(
    expression: &TypedExpr,
    depth: ExpressionDepth,
    budget: BudgetSnapshot,
) -> bool {
    if should_break_expression(expression, depth, budget) {
        return true;
    }
    let next_depth = depth.child_for(expression);
    let next_budget = budget.with_extra_registers(immediate_expr_registers(expression));
    match expression {
        TypedExpr::Block { .. }
        | TypedExpr::Pipeline { .. }
        | TypedExpr::RecordUpdate {
            updated_record_assigned_name: Some(_),
            ..
        } => true,
        TypedExpr::Case {
            subjects,
            compiled_case,
            ..
        } => match inline_bool_case_subject(subjects, compiled_case) {
            Some(subject) => expr_contains_hoistable_compound(subject, next_depth, next_budget),
            None => true,
        },
        TypedExpr::Call { fun, arguments, .. } => {
            expr_contains_hoistable_compound(fun, next_depth, next_budget)
                || arguments.iter().any(|argument| {
                    expr_contains_hoistable_compound(&argument.value, next_depth, next_budget)
                })
        }
        TypedExpr::BinOp {
            operator: BinOp::And | BinOp::Or,
            left,
            ..
        } => expr_contains_hoistable_compound(left, next_depth, next_budget),
        TypedExpr::BinOp { left, right, .. } => {
            expr_contains_hoistable_compound(left, next_depth, next_budget)
                || expr_contains_hoistable_compound(right, next_depth, next_budget)
        }
        TypedExpr::NegateBool { value, .. }
        | TypedExpr::NegateInt { value, .. }
        | TypedExpr::RecordAccess { record: value, .. }
        | TypedExpr::PositionalAccess { record: value, .. }
        | TypedExpr::TupleIndex { tuple: value, .. } => {
            expr_contains_hoistable_compound(value, next_depth, next_budget)
        }
        TypedExpr::List { elements, tail, .. } => {
            elements
                .iter()
                .any(|element| expr_contains_hoistable_compound(element, next_depth, next_budget))
                || optional_expr_contains_hoistable_compound(
                    tail.as_deref(),
                    next_depth,
                    next_budget,
                )
        }
        TypedExpr::Tuple { elements, .. } => elements
            .iter()
            .any(|element| expr_contains_hoistable_compound(element, next_depth, next_budget)),
        TypedExpr::RecordUpdate {
            updated_record_assigned_name: None,
            constructor,
            arguments,
            ..
        } => {
            expr_contains_hoistable_compound(constructor, next_depth, next_budget)
                || arguments.iter().any(|argument| {
                    expr_contains_hoistable_compound(&argument.value, next_depth, next_budget)
                })
        }
        TypedExpr::Todo { message, .. } | TypedExpr::Panic { message, .. } => {
            optional_expr_contains_hoistable_compound(message.as_deref(), next_depth, next_budget)
        }
        TypedExpr::Echo {
            expression,
            message,
            ..
        } => {
            optional_expr_contains_hoistable_compound(
                expression.as_deref(),
                next_depth,
                next_budget,
            ) || optional_expr_contains_hoistable_compound(
                message.as_deref(),
                next_depth,
                next_budget,
            )
        }
        TypedExpr::BitArray { segments, .. } => segments.iter().any(|segment| {
            expr_contains_hoistable_compound(&segment.value, next_depth, next_budget)
                || optional_expr_contains_hoistable_compound(
                    segment.size(),
                    next_depth,
                    next_budget,
                )
        }),
        TypedExpr::Int { .. }
        | TypedExpr::Float { .. }
        | TypedExpr::String { .. }
        | TypedExpr::Var { .. }
        | TypedExpr::ModuleSelect { .. }
        | TypedExpr::Fn { .. }
        | TypedExpr::Invalid { .. } => false,
    }
}

impl<'module> ModuleEmitter<'module, '_> {
    fn lower_hoisted_statement_expression(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        let saved_depth = self.expr_depth;
        let saved_expression_registers = self.register_budget.take_expression_registers();
        self.expr_depth = 0;
        let lowered = self.lower_expression(expression);
        self.expr_depth = saved_depth;
        self.register_budget
            .restore_expression_registers(saved_expression_registers);
        lowered
    }

    pub(super) fn break_deep_expression(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        if !self.is_hoisting_active() || self.syntax_depth >= MAX_SYNTAX_DEPTH {
            return self.lower_outlined_expression(expression);
        }
        let lowered = self.lower_hoisted_statement_expression(expression)?;
        let slot = self.allocate_locals_slot();
        self.push_hoisted_statement(format!("{slot} = {lowered}"));
        Ok(slot)
    }

    fn lower_expressions_directly(
        &mut self,
        expressions: &[&'module TypedExpr],
    ) -> Result<Vec<String>, CompileModuleError> {
        expressions
            .iter()
            .map(|&expression| self.lower_expression(expression))
            .collect()
    }

    pub(super) fn lower_ordered_with_tail<Tail>(
        &mut self,
        prefix: &[&'module TypedExpr],
        tail_hoisting: TailHoisting,
        enclosing_registers: usize,
        lower_tail: impl FnOnce(&mut Self, Vec<String>) -> Result<Tail, CompileModuleError>,
    ) -> Result<Tail, CompileModuleError> {
        if !self.is_hoisting_active() {
            return self.with_expression_registers(enclosing_registers, |emitter| {
                let lowered_prefix = emitter.lower_expressions_directly(prefix)?;
                lower_tail(emitter, lowered_prefix)
            });
        }
        let child_budget = self
            .frame_budget()
            .with_extra_registers(enclosing_registers);
        let Some(last_hoistable) =
            last_hoistable_index(prefix, tail_hoisting, self.expression_depth(), child_budget)
        else {
            return self.with_expression_registers(enclosing_registers, |emitter| {
                let mut lowered_prefix = Vec::with_capacity(prefix.len());
                let mut order_guard = OrderGuard::Direct;
                for &expression in prefix {
                    let value = emitter.with_order_guard(order_guard, |emitter| {
                        emitter.lower_expression(expression)
                    })?;
                    if !is_order_independent(expression) {
                        order_guard = OrderGuard::Guarded;
                    }
                    lowered_prefix.push(value);
                }
                emitter.with_order_guard(order_guard, |emitter| lower_tail(emitter, lowered_prefix))
            });
        };
        let needed_locals = prefix
            .iter()
            .take(last_hoistable)
            .filter(|expression| !is_order_independent(expression))
            .count();
        let Some(mut reserved) = self.try_reserve_hoist_locals(HoistReservation {
            locals: needed_locals,
            enclosing_registers,
        }) else {
            return self.lower_ordered_with_spilled_prefix(
                prefix,
                SpilledPrefixPlan {
                    last_hoistable,
                    enclosing_registers,
                },
                lower_tail,
            );
        };
        let mut lowered_prefix = Vec::with_capacity(prefix.len());
        let mut order_guard = OrderGuard::Direct;
        for (index, &expression) in prefix.iter().enumerate() {
            if index < last_hoistable && !is_order_independent(expression) {
                let value = match self.lower_hoisted_statement_expression(expression) {
                    Ok(value) => value,
                    Err(error) => {
                        self.release_reserved_hoist_locals(reserved);
                        return Err(error);
                    }
                };
                lowered_prefix.push(self.hoist_into_reserved(value, &mut reserved));
            } else {
                let value = match self
                    .with_order_guard(order_guard, |emitter| emitter.lower_expression(expression))
                {
                    Ok(value) => value,
                    Err(error) => {
                        self.release_reserved_hoist_locals(reserved);
                        return Err(error);
                    }
                };
                if !is_order_independent(expression) {
                    order_guard = OrderGuard::Guarded;
                }
                lowered_prefix.push(value);
            }
        }
        let result =
            self.with_order_guard(order_guard, |emitter| lower_tail(emitter, lowered_prefix));
        self.release_reserved_hoist_locals(reserved);
        result
    }

    fn lower_ordered_with_spilled_prefix<Tail>(
        &mut self,
        prefix: &[&'module TypedExpr],
        plan: SpilledPrefixPlan,
        lower_tail: impl FnOnce(&mut Self, Vec<String>) -> Result<Tail, CompileModuleError>,
    ) -> Result<Tail, CompileModuleError> {
        let mut lowered_prefix = Vec::with_capacity(prefix.len());
        let mut order_guard = OrderGuard::Direct;
        for (index, &expression) in prefix.iter().enumerate() {
            if index < plan.last_hoistable && !is_order_independent(expression) {
                let value = self.lower_hoisted_statement_expression(expression)?;
                let slot = self.allocate_locals_slot();
                self.push_hoisted_statement(format!("{slot} = {value}"));
                lowered_prefix.push(slot);
            } else {
                let value =
                    self.with_expression_registers(plan.enclosing_registers, |emitter| {
                        emitter.with_order_guard(order_guard, |emitter| {
                            emitter.lower_expression(expression)
                        })
                    })?;
                if !is_order_independent(expression) {
                    order_guard = OrderGuard::Guarded;
                }
                lowered_prefix.push(value);
            }
        }
        self.with_expression_registers(plan.enclosing_registers, |emitter| {
            emitter.with_order_guard(order_guard, |emitter| lower_tail(emitter, lowered_prefix))
        })
    }

    pub(in crate::luau) fn lower_ordered_expressions(
        &mut self,
        expressions: &[&'module TypedExpr],
        enclosing_registers: usize,
    ) -> Result<Vec<String>, CompileModuleError> {
        self.lower_ordered_with_tail(
            expressions,
            TailHoisting::Direct,
            enclosing_registers,
            |_, values| Ok(values),
        )
    }

    pub(super) fn lower_call_arguments(
        &mut self,
        arguments: &'module [CallArg<TypedExpr>],
    ) -> Result<String, CompileModuleError> {
        self.lower_expression_list(arguments.iter().map(|argument| &argument.value))
    }

    /// Lowers each argument in order, keeping one Luau expression per argument.
    pub(super) fn lower_call_argument_values(
        &mut self,
        arguments: &'module [CallArg<TypedExpr>],
    ) -> Result<Vec<String>, CompileModuleError> {
        self.lower_expression_values(arguments.iter().map(|argument| &argument.value))
    }

    pub(super) fn lower_expression_list(
        &mut self,
        expressions: impl IntoIterator<Item = &'module TypedExpr>,
    ) -> Result<String, CompileModuleError> {
        Ok(self.lower_expression_values(expressions)?.join(", "))
    }

    fn lower_expression_values(
        &mut self,
        expressions: impl IntoIterator<Item = &'module TypedExpr>,
    ) -> Result<Vec<String>, CompileModuleError> {
        let refs = expressions.into_iter().collect::<Vec<_>>();
        let enclosing_registers = table_list_enclosing_registers(refs.len());
        self.lower_ordered_expressions(&refs, enclosing_registers)
    }
}
