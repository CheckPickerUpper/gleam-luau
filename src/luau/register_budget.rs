use gleam_core::{
    ast::{
        AssignmentKind, CallArg, ClauseGuard, Pattern, PipelineAssignmentKind, Statement,
        TypedAssert, TypedAssignment, TypedClause, TypedClauseGuard, TypedExpr,
        TypedExprBitArraySegment, TypedPipelineAssignment, TypedStatement,
    },
    exhaustiveness::{Body, BoundValue, CompiledCase, Decision, FallbackCheck, RuntimeCheck},
};

const SAFE_LOCAL_CEILING: usize = 160;
const SAFE_REGISTER_CEILING: usize = 200;

const ZERO_DEMAND: RegisterDemand = RegisterDemand {
    peak_locals: 0,
    peak_registers: 0,
};

pub(super) struct FrameRegisterBudget {
    active_locals: usize,
}

impl FrameRegisterBudget {
    pub(super) const fn new() -> Self {
        Self { active_locals: 0 }
    }

    pub(super) const fn snapshot(&self) -> usize {
        self.active_locals
    }

    pub(super) fn restore(&mut self, saved: usize) {
        self.active_locals = saved;
    }

    pub(super) fn reserve_locals(&mut self, count: usize) {
        self.active_locals = self.active_locals.saturating_add(count);
    }

    pub(super) const fn active_locals(&self) -> usize {
        self.active_locals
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
pub(super) struct SelfTailTarget<'module> {
    pub(super) module_name: &'module str,
    pub(super) function_name: &'module str,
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

pub(super) fn choose_case_lowering(
    active_locals: usize,
    demand: RegisterDemand,
    outlining: OutliningAllowance,
) -> CaseLoweringForm {
    match outlining {
        OutliningAllowance::Disallowed => return CaseLoweringForm::Inline,
        OutliningAllowance::Allowed => {}
    }
    if active_locals > 0 && exceeds_frame_budget(active_locals, demand) {
        return CaseLoweringForm::OutlinedFrame;
    }
    CaseLoweringForm::Inline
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

fn exceeds_frame_budget(active_locals: usize, demand: RegisterDemand) -> bool {
    active_locals.saturating_add(demand.peak_locals) > SAFE_LOCAL_CEILING
        || active_locals.saturating_add(demand.peak_registers) > SAFE_REGISTER_CEILING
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
    let has_bit_array_slice = body
        .bindings
        .iter()
        .any(|(_, value)| matches!(value, BoundValue::BitArraySlice { .. }));
    if has_bit_array_slice && binding_locals > 1 {
        return binding_locals.saturating_add(4);
    }
    4
}

fn estimate_switch_arm(
    branch: &Decision,
    clauses: DecisionClauses<'_>,
    field_locals: usize,
    check_regs: usize,
) -> (usize, RegisterDemand) {
    match branch {
        Decision::Fail => (0, registers_only(check_regs)),
        Decision::Run { .. } | Decision::Switch { .. } | Decision::Guard { .. } => {
            let (branch_locals, branch_demand) = estimate_decision(branch, clauses);
            let demand = with_min_registers(
                shift_by_locals(branch_demand, field_locals),
                check_regs.max(field_locals.saturating_add(2)),
            );
            (field_locals.saturating_add(branch_locals), demand)
        }
    }
}

fn estimate_decision(decision: &Decision, clauses: DecisionClauses<'_>) -> (usize, RegisterDemand) {
    match decision {
        Decision::Run { body } => match clauses {
            DecisionClauses::Case(clauses) => {
                let demand = match clauses.get(body.clause_index) {
                    Some(clause) => estimate_branch_demand(body, clause),
                    None => locals_floor_demand(body.bindings.len()),
                };
                (0, demand)
            }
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
            let (mut added_locals, mut peak) =
                estimate_switch_arm(fallback, clauses, fallback_check_locals(fallback_check), 2);
            for (check, branch) in choices {
                let (arm_locals, arm_demand) = estimate_switch_arm(
                    branch,
                    clauses,
                    runtime_check_locals(check),
                    estimate_runtime_check_registers(check),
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
                let true_demand = match clauses.get(if_true.clause_index) {
                    Some(clause) => estimate_branch_demand(if_true, clause),
                    None => locals_floor_demand(if_true.bindings.len()),
                };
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

fn estimate_guard_registers(guard: &TypedClauseGuard) -> usize {
    match guard {
        ClauseGuard::Block { value, .. } => estimate_guard_registers(value),
        ClauseGuard::BinaryOperator { left, right, .. } => {
            let left_regs = estimate_guard_registers(left);
            let right_regs = estimate_guard_registers(right);
            left_regs.max(right_regs.saturating_add(1)).max(3)
        }
        ClauseGuard::Not { expression, .. } => estimate_guard_registers(expression).max(2),
        ClauseGuard::TupleIndex { tuple, .. } => estimate_guard_registers(tuple).max(2),
        ClauseGuard::FieldAccess { container, .. } => estimate_guard_registers(container).max(2),
        ClauseGuard::Var { .. }
        | ClauseGuard::ModuleSelect { .. }
        | ClauseGuard::Constant(_)
        | ClauseGuard::Invalid { .. } => 2,
    }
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
    if let TypedExpr::Case {
        subjects,
        clauses,
        compiled_case,
        ..
    } = initializer
    {
        return shift_by_locals(estimate_case_demand(subjects, clauses, compiled_case), 1);
    }
    estimate_expr_demand(initializer, EvalPosition::Expression)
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
            EvalPosition::Expression => registers_only(4),
        },
        TypedExpr::Call { fun, arguments, .. } => estimate_call_demand(fun, arguments),
        TypedExpr::Tuple { elements, .. } => {
            estimate_sequence_demand(elements, elements.len().saturating_add(2))
        }
        TypedExpr::List { elements, tail, .. } => estimate_sequence_demand(
            elements.iter().chain(tail.as_deref()),
            elements.len().saturating_add(3),
        ),
        TypedExpr::BinOp { left, right, .. } => estimate_binary_pair_demand(
            estimate_expr_demand(left, EvalPosition::Expression),
            estimate_expr_demand(right, EvalPosition::Expression),
            3,
        ),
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
        } => estimate_binary_pair_demand(
            estimate_optional_expr_demand(expression.as_deref()),
            estimate_optional_expr_demand(message.as_deref()),
            4,
        ),
        TypedExpr::BitArray { segments, .. } => estimate_bit_array_demand(segments),
        TypedExpr::RecordUpdate {
            updated_record,
            updated_record_assigned_name,
            constructor,
            arguments,
            ..
        } => match updated_record_assigned_name {
            Some(_) => with_min_registers(
                estimate_expr_demand(updated_record, EvalPosition::Expression),
                3,
            ),
            None => with_min_registers(
                estimate_call_demand(constructor, arguments),
                arguments.len().saturating_add(3),
            ),
        },
    }
}

fn estimate_binary_pair_demand(
    first: RegisterDemand,
    second: RegisterDemand,
    min_registers: usize,
) -> RegisterDemand {
    RegisterDemand {
        peak_locals: first.peak_locals.max(second.peak_locals),
        peak_registers: first
            .peak_registers
            .max(second.peak_registers.saturating_add(1))
            .max(min_registers),
    }
}

fn estimate_optional_expr_demand(expr: Option<&TypedExpr>) -> RegisterDemand {
    match expr {
        Some(expr) => estimate_expr_demand(expr, EvalPosition::Expression),
        None => ZERO_DEMAND,
    }
}

fn estimate_call_demand(fun: &TypedExpr, arguments: &[CallArg<TypedExpr>]) -> RegisterDemand {
    max_demand(
        estimate_expr_demand(fun, EvalPosition::Expression),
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
        let segment_demand = estimate_binary_pair_demand(value, size, 1);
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
