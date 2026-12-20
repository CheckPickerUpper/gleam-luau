use gleam_core::{
    ast::{
        AssignmentKind, BinOp, CallArg, ClauseGuard, Pattern, PipelineAssignmentKind, Statement,
        TypedAssert, TypedAssignment, TypedClause, TypedClauseGuard, TypedExpr,
        TypedExprBitArraySegment, TypedPipelineAssignment, TypedStatement,
    },
    exhaustiveness::{Body, BoundValue, CompiledCase, Decision, FallbackCheck, RuntimeCheck},
};

use crate::luau::{
    module_model::{MAX_DIRECT_CALL_ARGS, MAX_SYNTAX_DEPTH},
    syntax::INLINE_LIST_MAX_ELEMENTS,
    variant_representation::{NativeVariant, native_case_variant},
};

pub(in crate::luau) const SAFE_LOCAL_CEILING: usize = 150;
pub(super) const SAFE_REGISTER_CEILING: usize = 200;
pub(super) const MAX_INLINE_EXPR_REGISTERS: usize = 180;
pub(super) const MAX_INLINE_GUARD_DEPTH: usize = 24;

const ZERO_DEMAND: RegisterDemand = RegisterDemand {
    peak_locals: 0,
    peak_registers: 0,
};

pub(super) struct InlineBoolClauses {
    pub(super) when_true_index: usize,
    pub(super) when_false_index: usize,
    pub(super) checked_value: bool,
}

pub(super) fn inline_bool_case_subject<'module>(
    subjects: &'module [TypedExpr],
    compiled: &CompiledCase,
) -> Option<&'module TypedExpr> {
    match_inline_bool_case(subjects, compiled).map(|(subject, _)| subject)
}

pub(super) fn match_inline_bool_case<'module>(
    subjects: &'module [TypedExpr],
    compiled: &CompiledCase,
) -> Option<(&'module TypedExpr, InlineBoolClauses)> {
    let ([subject], [variable]) = (subjects, compiled.subject_variables.as_slice()) else {
        return None;
    };
    if !variable.type_.is_bool() {
        return None;
    }
    let Decision::Switch {
        var,
        choices,
        fallback,
        fallback_check,
    } = &compiled.tree
    else {
        return None;
    };
    let [(RuntimeCheck::Variant { match_, fields, .. }, Decision::Run { body: branch_body })] =
        choices.as_slice()
    else {
        return None;
    };
    let Decision::Run {
        body: fallback_body,
    } = fallback.as_ref()
    else {
        return None;
    };
    if var.id != variable.id
        || !fallback_check_has_no_fields(fallback_check)
        || !fields.is_empty()
        || !branch_body.bindings.is_empty()
        || !fallback_body.bindings.is_empty()
    {
        return None;
    }
    let indices = match native_case_variant(var, match_) {
        Some(NativeVariant::True) => InlineBoolClauses {
            when_true_index: branch_body.clause_index,
            when_false_index: fallback_body.clause_index,
            checked_value: true,
        },
        Some(NativeVariant::False) => InlineBoolClauses {
            when_true_index: fallback_body.clause_index,
            when_false_index: branch_body.clause_index,
            checked_value: false,
        },
        Some(NativeVariant::Nil) | None => return None,
    };
    Some((subject, indices))
}

fn fallback_check_has_no_fields(fallback: &FallbackCheck) -> bool {
    match fallback {
        FallbackCheck::InfiniteCatchAll | FallbackCheck::CatchAll { .. } => true,
        FallbackCheck::RuntimeCheck { check } => match check.as_ref() {
            RuntimeCheck::Variant { fields, .. } => fields.is_empty(),
            RuntimeCheck::EmptyList
            | RuntimeCheck::NonEmptyList { .. }
            | RuntimeCheck::Int { .. }
            | RuntimeCheck::Float { .. }
            | RuntimeCheck::String { .. }
            | RuntimeCheck::StringPrefix { .. }
            | RuntimeCheck::Tuple { .. }
            | RuntimeCheck::BitArray { .. } => false,
        },
    }
}

#[derive(Clone, Copy)]
pub(super) struct BudgetSnapshot {
    active_locals: usize,
    reserved_expression_registers: usize,
}

impl BudgetSnapshot {
    pub(super) const fn active_locals(self) -> usize {
        self.active_locals
    }

    pub(super) const fn reserved_expression_registers(self) -> usize {
        self.reserved_expression_registers
    }

    pub(super) const fn with_extra_locals(self, extra_locals: usize) -> Self {
        Self {
            active_locals: self.active_locals.saturating_add(extra_locals),
            reserved_expression_registers: self.reserved_expression_registers,
        }
    }

    pub(super) const fn with_extra_registers(self, extra_registers: usize) -> Self {
        Self {
            active_locals: self.active_locals,
            reserved_expression_registers: self
                .reserved_expression_registers
                .saturating_add(extra_registers),
        }
    }
}

pub(super) struct FrameRegisterBudget {
    current: BudgetSnapshot,
}

impl FrameRegisterBudget {
    pub(super) const fn new() -> Self {
        Self {
            current: BudgetSnapshot {
                active_locals: 0,
                reserved_expression_registers: 0,
            },
        }
    }

    pub(super) const fn snapshot(&self) -> BudgetSnapshot {
        self.current
    }

    pub(super) fn restore(&mut self, saved: BudgetSnapshot) {
        self.current = saved;
    }

    pub(super) fn reserve_locals(&mut self, count: usize) {
        self.current.active_locals = self.current.active_locals.saturating_add(count);
    }

    pub(super) fn release_locals(&mut self, count: usize) {
        self.current.active_locals = self.current.active_locals.saturating_sub(count);
    }

    pub(super) fn reserve_expression_registers(&mut self, count: usize) {
        self.current.reserved_expression_registers = self
            .current
            .reserved_expression_registers
            .saturating_add(count);
    }

    pub(super) fn release_expression_registers(&mut self, count: usize) {
        self.current.reserved_expression_registers = self
            .current
            .reserved_expression_registers
            .saturating_sub(count);
    }

    pub(super) fn take_expression_registers(&mut self) -> usize {
        std::mem::replace(&mut self.current.reserved_expression_registers, 0)
    }

    pub(super) fn restore_expression_registers(&mut self, saved: usize) {
        self.current.reserved_expression_registers = saved;
    }
}

#[derive(Clone, Copy)]
pub(super) struct RegisterDemand {
    pub(super) peak_locals: usize,
    pub(super) peak_registers: usize,
}

#[derive(Clone, Copy)]
pub(super) enum OutliningAllowance {
    Allowed,
    Disallowed,
}

#[derive(Clone, Copy)]
pub(super) enum CaseLoweringForm {
    Inline,
    OutlinedFrame,
}

#[derive(Clone, Copy)]
enum EvalPosition {
    Statement,
    Expression,
}

#[derive(Clone, Copy)]
enum DecisionClauses<'a> {
    Case(&'a [TypedClause]),
    Assignment,
}

#[derive(Clone, Copy)]
pub(super) struct CaseLoweringContext {
    pub(super) budget: BudgetSnapshot,
    pub(super) demand: RegisterDemand,
    pub(super) syntax_depth: usize,
    pub(super) outlining: OutliningAllowance,
}

pub(super) fn choose_case_lowering(context: CaseLoweringContext) -> CaseLoweringForm {
    if context.syntax_depth >= MAX_SYNTAX_DEPTH {
        return CaseLoweringForm::OutlinedFrame;
    }
    match context.outlining {
        OutliningAllowance::Disallowed => return CaseLoweringForm::Inline,
        OutliningAllowance::Allowed => {}
    }
    let budget = context.budget;
    let base_registers = budget
        .active_locals
        .saturating_add(budget.reserved_expression_registers);
    if base_registers.saturating_add(4) > SAFE_REGISTER_CEILING {
        return CaseLoweringForm::OutlinedFrame;
    }
    if (budget.active_locals >= 24 || budget.reserved_expression_registers >= 24)
        && !fits_frame_budget(budget, context.demand)
    {
        return CaseLoweringForm::OutlinedFrame;
    }
    CaseLoweringForm::Inline
}

pub(super) const fn fits_frame_budget(budget: BudgetSnapshot, demand: RegisterDemand) -> bool {
    budget.active_locals.saturating_add(demand.peak_locals) <= SAFE_LOCAL_CEILING
        && budget
            .active_locals
            .saturating_add(budget.reserved_expression_registers)
            .saturating_add(demand.peak_registers)
            <= SAFE_REGISTER_CEILING
}

pub(super) fn estimate_statement_expr_demand(expr: &TypedExpr) -> RegisterDemand {
    estimate_expr_demand(expr, EvalPosition::Statement)
}

#[derive(Clone, Copy)]
pub(super) struct InlineBoolCase<'a> {
    pub(super) subject: &'a TypedExpr,
    pub(super) when_true: &'a TypedExpr,
    pub(super) when_false: &'a TypedExpr,
}

pub(super) fn estimate_inline_bool_case_demand(case: InlineBoolCase<'_>) -> RegisterDemand {
    let subject_demand = estimate_expr_demand(case.subject, EvalPosition::Expression);
    let true_demand = estimate_expr_demand(case.when_true, EvalPosition::Expression);
    let false_demand = estimate_expr_demand(case.when_false, EvalPosition::Expression);
    let mut combined = max_demand(subject_demand, max_demand(true_demand, false_demand));
    combined.peak_registers = combined.peak_registers.saturating_add(2);
    combined
}

pub(super) fn estimate_case_demand(
    subjects: &[TypedExpr],
    clauses: &[TypedClause],
    compiled: &CompiledCase,
) -> RegisterDemand {
    let (_, decision_demand) = estimate_decision(&compiled.tree, DecisionClauses::Case(clauses));
    fold_sequential_demand(
        subjects
            .iter()
            .map(|subject| (1, estimate_binding_initializer_demand(subject))),
        decision_demand,
    )
}

pub(super) fn estimate_branch_demand(body: &Body, clause: &TypedClause) -> RegisterDemand {
    let binding_locals = body.bindings.len();
    let binding_eval_regs = estimate_pattern_binding_registers(body);
    let then_demand = estimate_expr_demand(&clause.then, EvalPosition::Statement);
    let shifted = shift_by_locals(then_demand, binding_locals);
    with_min_registers(shifted, binding_eval_regs)
}

fn max_demand(first: RegisterDemand, second: RegisterDemand) -> RegisterDemand {
    RegisterDemand {
        peak_locals: first.peak_locals.max(second.peak_locals),
        peak_registers: first.peak_registers.max(second.peak_registers),
    }
}

fn shift_by_locals(demand: RegisterDemand, locals: usize) -> RegisterDemand {
    RegisterDemand {
        peak_locals: locals.saturating_add(demand.peak_locals),
        peak_registers: locals.saturating_add(demand.peak_registers),
    }
}

fn with_min_registers(demand: RegisterDemand, minimum: usize) -> RegisterDemand {
    RegisterDemand {
        peak_locals: demand.peak_locals,
        peak_registers: demand.peak_registers.max(minimum),
    }
}

const fn locals_floor_demand(locals: usize) -> RegisterDemand {
    RegisterDemand {
        peak_locals: locals,
        peak_registers: locals,
    }
}

const fn registers_only(peak_registers: usize) -> RegisterDemand {
    RegisterDemand {
        peak_locals: 0,
        peak_registers,
    }
}

fn estimate_pattern_binding_registers(body: &Body) -> usize {
    let binding_locals = body.bindings.len();
    if binding_locals == 0 {
        return 0;
    }
    if binding_locals > 1
        && body
            .bindings
            .iter()
            .any(|(_, value)| matches!(value, BoundValue::BitArraySlice { .. }))
    {
        return binding_locals.saturating_add(4);
    }
    4
}

#[derive(Clone, Copy)]
struct SwitchArmCost {
    field_locals: usize,
    check_registers: usize,
}

fn estimate_switch_arm(
    branch: &Decision,
    clauses: DecisionClauses<'_>,
    cost: SwitchArmCost,
) -> (usize, RegisterDemand) {
    match branch {
        Decision::Fail => (0, registers_only(cost.check_registers)),
        Decision::Run { .. } | Decision::Switch { .. } | Decision::Guard { .. } => {
            let (branch_locals, branch_demand) = estimate_decision(branch, clauses);
            let demand = with_min_registers(
                shift_by_locals(branch_demand, cost.field_locals),
                cost.check_registers
                    .max(cost.field_locals.saturating_add(2)),
            );
            (cost.field_locals.saturating_add(branch_locals), demand)
        }
    }
}

fn estimate_case_body_demand(body: &Body, clauses: &[TypedClause]) -> RegisterDemand {
    match clauses.get(body.clause_index) {
        Some(clause) => estimate_branch_demand(body, clause),
        None => locals_floor_demand(body.bindings.len()),
    }
}

fn estimate_decision(decision: &Decision, clauses: DecisionClauses<'_>) -> (usize, RegisterDemand) {
    match decision {
        Decision::Run { body } => match clauses {
            DecisionClauses::Case(clauses) => (0, estimate_case_body_demand(body, clauses)),
            DecisionClauses::Assignment => {
                let binding_locals = body.bindings.len();
                let eval_regs = estimate_pattern_binding_registers(body);
                (
                    binding_locals,
                    with_min_registers(locals_floor_demand(binding_locals), eval_regs),
                )
            }
        },
        Decision::Switch {
            choices,
            fallback,
            fallback_check,
            ..
        } => {
            let (mut added_locals, mut peak) = estimate_switch_arm(
                fallback,
                clauses,
                SwitchArmCost {
                    field_locals: fallback_check_locals(fallback_check),
                    check_registers: 2,
                },
            );
            for (check, branch) in choices {
                let (arm_locals, arm_demand) = estimate_switch_arm(
                    branch,
                    clauses,
                    SwitchArmCost {
                        field_locals: runtime_check_locals(check),
                        check_registers: estimate_runtime_check_registers(check),
                    },
                );
                added_locals = added_locals.max(arm_locals);
                peak = max_demand(peak, arm_demand);
            }
            (added_locals, peak)
        }
        Decision::Guard {
            guard,
            if_true,
            if_false,
        } => match clauses {
            DecisionClauses::Case(clauses) => {
                let guard_regs = match clauses.get(*guard).and_then(|clause| clause.guard.as_ref())
                {
                    Some(guard_expr) => estimate_guard_registers(guard_expr),
                    None => 2,
                };
                let true_demand = estimate_case_body_demand(if_true, clauses);
                let (_, false_demand) = estimate_decision(if_false, DecisionClauses::Case(clauses));
                (
                    0,
                    with_min_registers(max_demand(true_demand, false_demand), guard_regs),
                )
            }
            DecisionClauses::Assignment => (0, registers_only(2)),
        },
        Decision::Fail => (0, registers_only(2)),
    }
}

fn runtime_check_locals(check: &RuntimeCheck) -> usize {
    match check {
        RuntimeCheck::NonEmptyList { .. } => 2,
        RuntimeCheck::Variant { fields, .. } => fields.len(),
        RuntimeCheck::Tuple { elements, .. } => elements.len(),
        RuntimeCheck::EmptyList
        | RuntimeCheck::Int { .. }
        | RuntimeCheck::Float { .. }
        | RuntimeCheck::String { .. }
        | RuntimeCheck::StringPrefix { .. }
        | RuntimeCheck::BitArray { .. } => 0,
    }
}

fn fallback_check_locals(fallback: &FallbackCheck) -> usize {
    match fallback {
        FallbackCheck::RuntimeCheck { check } => runtime_check_locals(check),
        FallbackCheck::InfiniteCatchAll | FallbackCheck::CatchAll { .. } => 0,
    }
}

fn estimate_runtime_check_registers(check: &RuntimeCheck) -> usize {
    match check {
        RuntimeCheck::String { .. } | RuntimeCheck::StringPrefix { .. } => 5,
        RuntimeCheck::BitArray { .. } => 6,
        RuntimeCheck::EmptyList
        | RuntimeCheck::NonEmptyList { .. }
        | RuntimeCheck::Variant { .. }
        | RuntimeCheck::Int { .. }
        | RuntimeCheck::Float { .. }
        | RuntimeCheck::Tuple { .. } => 2,
    }
}

#[derive(Clone, Copy)]
pub(super) struct GuardInlineCost {
    pub(super) depth: usize,
    pub(super) registers: usize,
}

const fn guard_binop_right_registers(operator: BinOp) -> usize {
    match operator {
        BinOp::DivInt | BinOp::DivFloat | BinOp::RemainderInt | BinOp::Eq | BinOp::NotEq => 2,
        BinOp::And
        | BinOp::Or
        | BinOp::LtInt
        | BinOp::LtEqInt
        | BinOp::LtFloat
        | BinOp::LtEqFloat
        | BinOp::GtEqInt
        | BinOp::GtInt
        | BinOp::GtEqFloat
        | BinOp::GtFloat
        | BinOp::AddInt
        | BinOp::AddFloat
        | BinOp::SubInt
        | BinOp::SubFloat
        | BinOp::MultInt
        | BinOp::MultFloat
        | BinOp::Concatenate => 1,
    }
}

pub(super) fn estimate_guard_inline_cost(guard: &TypedClauseGuard) -> GuardInlineCost {
    match guard {
        ClauseGuard::Block { value, .. } => estimate_guard_inline_cost(value),
        ClauseGuard::BinaryOperator {
            operator,
            left,
            right,
            ..
        } => {
            let left_cost = estimate_guard_inline_cost(left);
            let right_cost = estimate_guard_inline_cost(right);
            let extra = guard_binop_right_registers(*operator);
            GuardInlineCost {
                depth: left_cost.depth.max(right_cost.depth).saturating_add(1),
                registers: left_cost
                    .registers
                    .max(right_cost.registers.saturating_add(extra))
                    .max(extra.saturating_add(2)),
            }
        }
        ClauseGuard::Not {
            expression: inner, ..
        }
        | ClauseGuard::TupleIndex { tuple: inner, .. }
        | ClauseGuard::FieldAccess {
            container: inner, ..
        } => {
            let inner = estimate_guard_inline_cost(inner);
            GuardInlineCost {
                depth: inner.depth.saturating_add(1),
                registers: inner.registers.max(2),
            }
        }
        ClauseGuard::Var { .. }
        | ClauseGuard::ModuleSelect { .. }
        | ClauseGuard::Constant(_)
        | ClauseGuard::Invalid { .. } => GuardInlineCost {
            depth: 0,
            registers: 2,
        },
    }
}

fn estimate_guard_registers(guard: &TypedClauseGuard) -> usize {
    let cost = estimate_guard_inline_cost(guard);
    if cost.depth >= MAX_INLINE_GUARD_DEPTH || cost.registers > MAX_INLINE_EXPR_REGISTERS {
        return 4;
    }
    cost.registers
}

fn fold_sequential_demand(
    steps: impl IntoIterator<Item = (usize, RegisterDemand)>,
    tail: RegisterDemand,
) -> RegisterDemand {
    let mut locals_so_far: usize = 0;
    let mut peak = ZERO_DEMAND;
    for (added_locals, step_demand) in steps {
        peak = max_demand(peak, shift_by_locals(step_demand, locals_so_far));
        locals_so_far = locals_so_far.saturating_add(added_locals);
        peak = max_demand(peak, locals_floor_demand(locals_so_far));
    }
    max_demand(peak, shift_by_locals(tail, locals_so_far))
}

fn estimate_statements_demand(statements: &[TypedStatement]) -> RegisterDemand {
    let Some((last, preceding)) = statements.split_last() else {
        return ZERO_DEMAND;
    };
    fold_sequential_demand(
        preceding.iter().map(estimate_preceding_statement),
        estimate_final_statement(last),
    )
}

fn estimate_destructuring_demand(assignment: &TypedAssignment) -> (usize, RegisterDemand) {
    let subject_demand = estimate_binding_initializer_demand(&assignment.value);
    let (decision_locals, decision_demand) =
        estimate_decision(&assignment.compiled_case.tree, DecisionClauses::Assignment);
    (
        decision_locals.saturating_add(1),
        max_demand(subject_demand, shift_by_locals(decision_demand, 1)),
    )
}

fn estimate_assert_pattern_demand(
    assignment: &TypedAssignment,
    message: Option<&TypedExpr>,
) -> (usize, RegisterDemand) {
    let (added_locals, pattern_demand) = estimate_destructuring_demand(assignment);
    let message_demand = with_min_registers(estimate_optional_expr_demand(message), 3);
    (added_locals, max_demand(pattern_demand, message_demand))
}

fn estimate_preceding_statement(statement: &TypedStatement) -> (usize, RegisterDemand) {
    match statement {
        Statement::Expression(expression) => (
            0,
            estimate_expr_demand(expression, EvalPosition::Expression),
        ),
        Statement::Use(use_) => (
            0,
            estimate_expr_demand(&use_.call, EvalPosition::Expression),
        ),
        Statement::Assert(assertion) => (0, estimate_assert_demand(assertion)),
        Statement::Assignment(assignment) => match &assignment.kind {
            AssignmentKind::Let | AssignmentKind::Generated => match &assignment.pattern {
                Pattern::Variable { .. } => {
                    (1, estimate_binding_initializer_demand(&assignment.value))
                }
                Pattern::Discard { .. } => (
                    0,
                    estimate_expr_demand(&assignment.value, EvalPosition::Expression),
                ),
                Pattern::Int { .. }
                | Pattern::Float { .. }
                | Pattern::String { .. }
                | Pattern::BitArraySize(_)
                | Pattern::Assign { .. }
                | Pattern::List { .. }
                | Pattern::Constructor { .. }
                | Pattern::Tuple { .. }
                | Pattern::BitArray { .. }
                | Pattern::StringPrefix { .. }
                | Pattern::Invalid { .. } => estimate_destructuring_demand(assignment),
            },
            AssignmentKind::Assert { message, .. } => {
                estimate_assert_pattern_demand(assignment, message.as_ref())
            }
        },
    }
}

fn estimate_final_statement(statement: &TypedStatement) -> RegisterDemand {
    match statement {
        Statement::Expression(expression) => {
            estimate_expr_demand(expression, EvalPosition::Statement)
        }
        Statement::Use(use_) => estimate_expr_demand(&use_.call, EvalPosition::Statement),
        Statement::Assert(assertion) => estimate_assert_demand(assertion),
        Statement::Assignment(assignment) => match &assignment.kind {
            AssignmentKind::Let | AssignmentKind::Generated => {
                estimate_expr_demand(&assignment.value, EvalPosition::Statement)
            }
            AssignmentKind::Assert { message, .. } => {
                estimate_assert_pattern_demand(assignment, message.as_ref()).1
            }
        },
    }
}

fn estimate_assert_demand(assertion: &TypedAssert) -> RegisterDemand {
    let message_demand =
        with_min_registers(estimate_optional_expr_demand(assertion.message.as_ref()), 3);
    if matches!(
        assertion.value,
        TypedExpr::Case { .. } | TypedExpr::Block { .. } | TypedExpr::Pipeline { .. }
    ) {
        let value_demand = shift_by_locals(
            estimate_expr_demand(&assertion.value, EvalPosition::Statement),
            1,
        );
        return max_demand(value_demand, message_demand);
    }
    let value_demand = estimate_expr_demand(&assertion.value, EvalPosition::Expression);
    max_demand(value_demand, message_demand)
}

fn estimate_binding_initializer_demand(initializer: &TypedExpr) -> RegisterDemand {
    match initializer {
        TypedExpr::Case { .. }
        | TypedExpr::Block { .. }
        | TypedExpr::Pipeline { .. }
        | TypedExpr::RecordUpdate {
            updated_record_assigned_name: Some(_),
            ..
        } => shift_by_locals(
            estimate_expr_demand(initializer, EvalPosition::Statement),
            1,
        ),
        TypedExpr::Int { .. }
        | TypedExpr::Float { .. }
        | TypedExpr::String { .. }
        | TypedExpr::Var { .. }
        | TypedExpr::Fn { .. }
        | TypedExpr::List { .. }
        | TypedExpr::Call { .. }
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
        | TypedExpr::RecordUpdate {
            updated_record_assigned_name: None,
            ..
        }
        | TypedExpr::NegateBool { .. }
        | TypedExpr::NegateInt { .. }
        | TypedExpr::Invalid { .. } => estimate_expr_demand(initializer, EvalPosition::Expression),
    }
}

fn estimate_pipeline_demand(
    first_value: &TypedPipelineAssignment,
    assignments: &[(TypedPipelineAssignment, PipelineAssignmentKind)],
    finally: &TypedExpr,
) -> RegisterDemand {
    let stages = std::iter::once(&first_value.value)
        .chain(assignments.iter().map(|(assignment, _)| &assignment.value))
        .map(|stage| (1, estimate_binding_initializer_demand(stage)));
    fold_sequential_demand(
        stages,
        estimate_expr_demand(finally, EvalPosition::Statement),
    )
}

fn estimate_expr_demand(expr: &TypedExpr, position: EvalPosition) -> RegisterDemand {
    match expr {
        TypedExpr::Int { .. }
        | TypedExpr::Float { .. }
        | TypedExpr::String { .. }
        | TypedExpr::Var { .. }
        | TypedExpr::Fn { .. }
        | TypedExpr::Invalid { .. } => registers_only(1),
        TypedExpr::ModuleSelect { .. } => registers_only(2),
        TypedExpr::Block { statements, .. } => match position {
            EvalPosition::Statement => estimate_statements_demand(statements.as_slice()),
            EvalPosition::Expression => registers_only(2),
        },
        TypedExpr::Pipeline {
            first_value,
            assignments,
            finally,
            ..
        } => match position {
            EvalPosition::Statement => estimate_pipeline_demand(first_value, assignments, finally),
            EvalPosition::Expression => registers_only(2),
        },
        TypedExpr::Case {
            subjects,
            clauses,
            compiled_case,
            ..
        } => match position {
            EvalPosition::Statement => estimate_case_demand(subjects, clauses, compiled_case),
            EvalPosition::Expression => {
                estimate_case_expression_demand(subjects, clauses, compiled_case)
            }
        },
        TypedExpr::Call { fun, arguments, .. } => estimate_call_demand(fun, arguments),
        TypedExpr::Tuple { elements, .. } => estimate_tuple_demand(elements),
        TypedExpr::List { elements, tail, .. } => estimate_list_demand(elements, tail.as_deref()),
        TypedExpr::BinOp { left, right, .. } => estimate_ordered_pair_demand(OrderedPairDemand {
            first: estimate_expr_demand(left, EvalPosition::Expression),
            second: estimate_expr_demand(right, EvalPosition::Expression),
            minimum_registers: 3,
        }),
        TypedExpr::RecordAccess { record, .. }
        | TypedExpr::PositionalAccess { record, .. }
        | TypedExpr::TupleIndex { tuple: record, .. }
        | TypedExpr::NegateBool { value: record, .. }
        | TypedExpr::NegateInt { value: record, .. } => {
            with_min_registers(estimate_expr_demand(record, EvalPosition::Expression), 2)
        }
        TypedExpr::Todo { message, .. } | TypedExpr::Panic { message, .. } => {
            with_min_registers(estimate_optional_expr_demand(message.as_deref()), 3)
        }
        TypedExpr::Echo {
            expression,
            message,
            ..
        } => estimate_ordered_pair_demand(OrderedPairDemand {
            first: estimate_optional_expr_demand(expression.as_deref()),
            second: estimate_optional_expr_demand(message.as_deref()),
            minimum_registers: 4,
        }),
        TypedExpr::BitArray { segments, .. } => estimate_bit_array_demand(segments),
        TypedExpr::RecordUpdate {
            updated_record,
            updated_record_assigned_name,
            constructor,
            arguments,
            ..
        } => match (position, updated_record_assigned_name) {
            (EvalPosition::Statement, Some(_)) => {
                let record_demand = estimate_binding_initializer_demand(updated_record);
                let call_demand = shift_by_locals(estimate_call_demand(constructor, arguments), 1);
                max_demand(record_demand, call_demand)
            }
            (EvalPosition::Expression, Some(_)) => with_min_registers(
                estimate_expr_demand(updated_record, EvalPosition::Expression),
                3,
            ),
            (EvalPosition::Statement | EvalPosition::Expression, None) => with_min_registers(
                estimate_call_demand(constructor, arguments),
                arguments.len().saturating_add(3),
            ),
        },
    }
}

fn estimate_case_expression_demand(
    subjects: &[TypedExpr],
    clauses: &[TypedClause],
    compiled_case: &CompiledCase,
) -> RegisterDemand {
    if let Some((subject, indices)) = match_inline_bool_case(subjects, compiled_case)
        && let Some(when_true) = clauses.get(indices.when_true_index)
        && let Some(when_false) = clauses.get(indices.when_false_index)
    {
        return estimate_inline_bool_case_demand(InlineBoolCase {
            subject,
            when_true: &when_true.then,
            when_false: &when_false.then,
        });
    }
    registers_only(4)
}

#[derive(Clone, Copy)]
struct OrderedPairDemand {
    first: RegisterDemand,
    second: RegisterDemand,
    minimum_registers: usize,
}

fn estimate_ordered_pair_demand(pair: OrderedPairDemand) -> RegisterDemand {
    RegisterDemand {
        peak_locals: pair.first.peak_locals.max(pair.second.peak_locals),
        peak_registers: pair
            .first
            .peak_registers
            .max(pair.second.peak_registers.saturating_add(1))
            .max(pair.minimum_registers),
    }
}

fn estimate_optional_expr_demand(expr: Option<&TypedExpr>) -> RegisterDemand {
    match expr {
        Some(expr) => estimate_expr_demand(expr, EvalPosition::Expression),
        None => ZERO_DEMAND,
    }
}

fn estimate_tuple_demand(elements: &[TypedExpr]) -> RegisterDemand {
    if elements.len() > 50 {
        let mut demand = estimate_setlist_demand(elements);
        demand.peak_registers = demand.peak_registers.saturating_add(2);
        return demand;
    }
    estimate_sequence_demand(elements, elements.len().saturating_add(4))
}

fn estimate_list_demand(elements: &[TypedExpr], tail: Option<&TypedExpr>) -> RegisterDemand {
    if elements.len() > INLINE_LIST_MAX_ELEMENTS {
        return estimate_setlist_demand(elements.iter().chain(tail));
    }
    estimate_sequence_demand(
        elements.iter().chain(tail),
        elements.len().saturating_add(3),
    )
}

fn estimate_setlist_demand<'expr>(
    expressions: impl IntoIterator<Item = &'expr TypedExpr>,
) -> RegisterDemand {
    let mut demand = expressions
        .into_iter()
        .map(|item| estimate_expr_demand(item, EvalPosition::Expression))
        .fold(ZERO_DEMAND, max_demand);
    demand.peak_registers = demand.peak_registers.saturating_add(54);
    demand
}

fn estimate_call_demand(fun: &TypedExpr, arguments: &[CallArg<TypedExpr>]) -> RegisterDemand {
    let callee_demand = estimate_expr_demand(fun, EvalPosition::Expression);
    if arguments.len() > MAX_DIRECT_CALL_ARGS {
        let argument_demand =
            estimate_setlist_demand(arguments.iter().map(|argument| &argument.value));
        return max_demand(callee_demand, argument_demand);
    }
    max_demand(
        callee_demand,
        estimate_sequence_demand(
            arguments.iter().map(|argument| &argument.value),
            arguments.len().saturating_add(2),
        ),
    )
}

fn estimate_sequence_demand<'expr>(
    expressions: impl IntoIterator<Item = &'expr TypedExpr>,
    base_registers: usize,
) -> RegisterDemand {
    let mut peak = registers_only(base_registers);
    for (index, expression) in expressions.into_iter().enumerate() {
        let item = estimate_expr_demand(expression, EvalPosition::Expression);
        peak = max_demand(
            peak,
            RegisterDemand {
                peak_locals: item.peak_locals,
                peak_registers: index.saturating_add(1).saturating_add(item.peak_registers),
            },
        );
    }
    peak
}

fn estimate_bit_array_demand(segments: &[TypedExprBitArraySegment]) -> RegisterDemand {
    let mut peak = registers_only(segments.len().saturating_add(4));
    for (index, segment) in segments.iter().enumerate() {
        let live_prefix = index.saturating_add(2);
        let value = estimate_expr_demand(&segment.value, EvalPosition::Expression);
        let size = estimate_optional_expr_demand(segment.size());
        let segment_demand = estimate_ordered_pair_demand(OrderedPairDemand {
            first: value,
            second: size,
            minimum_registers: 1,
        });
        peak = max_demand(
            peak,
            RegisterDemand {
                peak_locals: segment_demand.peak_locals,
                peak_registers: live_prefix.saturating_add(segment_demand.peak_registers),
            },
        );
    }
    peak
}
