use std::sync::Arc;

use gleam_core::{
    ast::{
        AssignmentKind, Pattern, PipelineAssignmentKind, Statement, TypedAssert, TypedAssignment,
        TypedExpr, TypedPipelineAssignment, TypedStatement,
    },
    type_::Type,
};
use src_span::SrcSpan;

use super::{
    ModuleEmitter,
    diagnostics::{FailureCheck, RUNTIME_FAILURE_ASSERT, render_failure_check},
    expression::RecordUpdateTarget,
    frame_bindings::{
        AllocatedBinding, BindingTarget, CASE_RESULT_LOCAL, LocalsTableState,
        render_binding_assignment,
    },
    register_budget::{
        CaseLoweringContext, CaseLoweringForm, FrameRegisterBudget, OutliningAllowance,
        RegisterDemand, choose_case_lowering, estimate_statement_expr_demand, fits_frame_budget,
    },
    tail_loop::{SelfTailLoop, self_tail_call},
};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{module_model::MAX_SYNTAX_DEPTH, syntax::indent_lines},
};

mod discarded_bool_case;

const HOIST_LOCAL_PREFIX: &str = "gleam_hoist_";

pub(super) enum HoistingScope {
    Disabled,
    Active { statements: Vec<String> },
}

#[derive(Clone, Copy)]
pub(super) enum OrderGuard {
    Guarded,
    Direct,
}

#[derive(Clone, Copy)]
pub(super) struct HoistReservation {
    pub(super) locals: usize,
    pub(super) enclosing_registers: usize,
}

#[derive(Clone, Copy)]
pub(super) struct ReservedHoistSlots {
    remaining_locals: usize,
    enclosing_registers: usize,
}

pub(in crate::luau) enum ValueDestination<'scope, 'module> {
    Return,
    ReturnOrRepeat(&'scope mut SelfTailLoop<'module>),
    AssignToLocal(&'scope str),
}

pub(super) fn reborrow_value_destination<'scope, 'module>(
    destination: &'scope mut ValueDestination<'_, 'module>,
) -> ValueDestination<'scope, 'module> {
    match destination {
        ValueDestination::Return => ValueDestination::Return,
        ValueDestination::ReturnOrRepeat(tail_loop) => ValueDestination::ReturnOrRepeat(tail_loop),
        ValueDestination::AssignToLocal(name) => ValueDestination::AssignToLocal(name),
    }
}

#[must_use]
pub(in crate::luau) fn render_value_destination(
    destination: &ValueDestination<'_, '_>,
    value: &str,
) -> String {
    match destination {
        ValueDestination::Return | ValueDestination::ReturnOrRepeat(_) => {
            format!("return {value}")
        }
        ValueDestination::AssignToLocal(name) => format!("{name} = {value}"),
    }
}

enum StatementValue<'module> {
    Expression(&'module TypedExpr),
    Binding {
        name: &'module str,
        value: &'module TypedExpr,
    },
    Destructuring(&'module TypedAssignment),
    AssertPattern(&'module TypedAssignment),
    Assert(&'module TypedAssert),
}

fn statement_value(statement: &TypedStatement) -> StatementValue<'_> {
    match statement {
        Statement::Expression(expression) => StatementValue::Expression(expression),
        Statement::Assignment(assignment) => match assignment.kind {
            AssignmentKind::Let | AssignmentKind::Generated => match &assignment.pattern {
                Pattern::Variable { name, .. } => StatementValue::Binding {
                    name,
                    value: &assignment.value,
                },
                Pattern::Discard { .. } => StatementValue::Expression(&assignment.value),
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
                | Pattern::Invalid { .. } => StatementValue::Destructuring(assignment),
            },
            AssignmentKind::Assert { .. } => StatementValue::AssertPattern(assignment),
        },
        Statement::Use(use_) => StatementValue::Expression(&use_.call),
        Statement::Assert(assertion) => StatementValue::Assert(assertion),
    }
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) fn lower_function_scope(
        &mut self,
        initial_locals: usize,
        lower_body: impl FnOnce(&mut Self) -> Result<String, CompileModuleError>,
    ) -> Result<String, CompileModuleError> {
        let scope_id = self.next_scope_id;
        self.next_scope_id = self.next_scope_id.saturating_add(1);
        let enclosing_scope = std::mem::take(&mut self.uses_case_result_local);
        let enclosing_budget = self.register_budget.snapshot();
        let enclosing_hoisting = std::mem::replace(&mut self.hoisting, HoistingScope::Disabled);
        let enclosing_hoisted_local = std::mem::replace(&mut self.next_hoisted_local, 0);
        let enclosing_expr_depth = std::mem::replace(&mut self.expr_depth, 0);
        let enclosing_scope_id = std::mem::replace(&mut self.current_scope_id, scope_id);
        let enclosing_locals_table =
            std::mem::replace(&mut self.locals_table, LocalsTableState::Unused);
        let enclosing_bindings = self.bindings.clone();
        self.register_budget = FrameRegisterBudget::new();
        self.register_budget.reserve_locals(initial_locals);
        let body = lower_body(self);
        let pending_locals_table = self.take_pending_locals_table_declaration();
        self.register_budget.restore(enclosing_budget);
        self.hoisting = enclosing_hoisting;
        self.next_hoisted_local = enclosing_hoisted_local;
        self.expr_depth = enclosing_expr_depth;
        self.current_scope_id = enclosing_scope_id;
        self.locals_table = enclosing_locals_table;
        self.bindings = enclosing_bindings;
        let uses_case_result = std::mem::replace(&mut self.uses_case_result_local, enclosing_scope);
        let mut body = body?;
        if uses_case_result {
            body = format!("local {CASE_RESULT_LOCAL}\n{body}");
        }
        if let Some(declaration) = pending_locals_table {
            body = format!("{declaration}\n{body}");
        }
        Ok(body)
    }

    pub(super) fn with_scoped_budget<Value>(
        &mut self,
        lower: impl FnOnce(&mut Self) -> Result<Value, CompileModuleError>,
    ) -> Result<Value, CompileModuleError> {
        let saved_budget = self.register_budget.snapshot();
        let saved_bindings = self.bindings.clone();
        let result = lower(self);
        self.register_budget.restore(saved_budget);
        self.bindings = saved_bindings;
        result
    }

    pub(super) fn with_expression_registers<Value>(
        &mut self,
        registers: usize,
        lower: impl FnOnce(&mut Self) -> Result<Value, CompileModuleError>,
    ) -> Result<Value, CompileModuleError> {
        self.register_budget.reserve_expression_registers(registers);
        let result = lower(self);
        self.register_budget.release_expression_registers(registers);
        result
    }

    pub(super) fn is_hoisting_active(&self) -> bool {
        match self.hoisting {
            HoistingScope::Active { .. } => true,
            HoistingScope::Disabled => false,
        }
    }

    pub(super) fn allocate_hoisted_local(&mut self) -> String {
        let index = self.next_hoisted_local;
        self.next_hoisted_local = self.next_hoisted_local.saturating_add(1);
        format!("{HOIST_LOCAL_PREFIX}{index}")
    }

    pub(super) fn push_hoisted_statement(&mut self, statement: String) {
        match &mut self.hoisting {
            HoistingScope::Active { statements } => statements.push(statement),
            HoistingScope::Disabled => {}
        }
    }

    fn can_allocate_hoist_locals(&self, reservation: HoistReservation) -> bool {
        fits_frame_budget(
            self.frame_budget(),
            RegisterDemand {
                peak_locals: reservation.locals,
                peak_registers: reservation
                    .locals
                    .saturating_add(reservation.enclosing_registers),
            },
        )
    }

    pub(super) fn can_hoist_demand(&self, demand: RegisterDemand) -> bool {
        fits_frame_budget(self.frame_budget().with_extra_locals(1), demand)
    }

    pub(super) fn can_inline_demand(&self, demand: RegisterDemand) -> bool {
        fits_frame_budget(self.frame_budget(), demand)
    }

    pub(super) fn try_reserve_hoist_locals(
        &mut self,
        reservation: HoistReservation,
    ) -> Option<ReservedHoistSlots> {
        if !self.can_allocate_hoist_locals(reservation) {
            return None;
        }
        self.register_budget.reserve_locals(reservation.locals);
        self.register_budget
            .reserve_expression_registers(reservation.enclosing_registers);
        Some(ReservedHoistSlots {
            remaining_locals: reservation.locals,
            enclosing_registers: reservation.enclosing_registers,
        })
    }

    pub(super) fn hoist_into_reserved(
        &mut self,
        value: String,
        slots: &mut ReservedHoistSlots,
    ) -> String {
        slots.remaining_locals = slots.remaining_locals.saturating_sub(1);
        if is_hoist_local_identifier(&value) {
            self.register_budget.release_locals(1);
            return value;
        }
        let name = self.allocate_hoisted_local();
        self.push_hoisted_statement(format!("local {name} = {value}"));
        name
    }

    pub(super) fn release_reserved_hoist_locals(&mut self, slots: ReservedHoistSlots) {
        if slots.remaining_locals > 0 {
            self.register_budget.release_locals(slots.remaining_locals);
        }
        if slots.enclosing_registers > 0 {
            self.register_budget
                .release_expression_registers(slots.enclosing_registers);
        }
    }

    fn collect_hoisted_statements<Value>(
        &mut self,
        lower: impl FnOnce(&mut Self) -> Result<Value, CompileModuleError>,
    ) -> Result<(Vec<String>, Value), CompileModuleError> {
        let enclosing = std::mem::replace(
            &mut self.hoisting,
            HoistingScope::Active {
                statements: Vec::new(),
            },
        );
        let result = lower(self);
        let scope = std::mem::replace(&mut self.hoisting, enclosing);
        let value = result?;
        let hoisted = match scope {
            HoistingScope::Active { statements } => statements,
            HoistingScope::Disabled => Vec::new(),
        };
        Ok((hoisted, value))
    }

    fn with_hoisting_scope(
        &mut self,
        lower: impl FnOnce(&mut Self) -> Result<String, CompileModuleError>,
    ) -> Result<String, CompileModuleError> {
        let (mut statements, statement) = self.collect_hoisted_statements(lower)?;
        if statements.is_empty() {
            return Ok(statement);
        }
        if !statement.is_empty() {
            statements.push(statement);
        }
        Ok(statements.join("\n"))
    }

    pub(super) fn lower_fresh_bindings_with_hoisting(
        &mut self,
        names: &str,
        binding_count: usize,
        lower_values: impl FnOnce(&mut Self) -> Result<String, CompileModuleError>,
    ) -> Result<String, CompileModuleError> {
        self.register_budget.reserve_locals(binding_count);
        let (mut hoisted, values) = self.with_scoped_budget(|emitter| {
            emitter.with_syntax_depth(1, |emitter| {
                emitter.collect_hoisted_statements(lower_values)
            })
        })?;
        if hoisted.is_empty() {
            return Ok(format!("local {names} = {values}"));
        }
        hoisted.push(format!("{names} = {values}"));
        Ok(format!(
            "local {names}\ndo\n{}\nend",
            indent_lines(&hoisted.join("\n")),
        ))
    }

    pub(super) fn lower_with_scoped_hoisting(
        &mut self,
        lower: impl FnOnce(&mut Self) -> Result<String, CompileModuleError>,
    ) -> Result<String, CompileModuleError> {
        self.with_scoped_budget(|emitter| {
            let (mut statements, statement) = emitter
                .with_syntax_depth(1, |emitter| emitter.collect_hoisted_statements(lower))?;
            if statements.is_empty() {
                return Ok(statement);
            }
            if !statement.is_empty() {
                statements.push(statement);
            }
            Ok(format!("do\n{}\nend", indent_lines(&statements.join("\n"))))
        })
    }

    pub(super) fn without_hoisting<Value>(
        &mut self,
        lower: impl FnOnce(&mut Self) -> Result<Value, CompileModuleError>,
    ) -> Result<Value, CompileModuleError> {
        let enclosing = std::mem::replace(&mut self.hoisting, HoistingScope::Disabled);
        let result = lower(self);
        self.hoisting = enclosing;
        result
    }

    pub(super) fn with_order_guard<Value>(
        &mut self,
        guard: OrderGuard,
        lower: impl FnOnce(&mut Self) -> Result<Value, CompileModuleError>,
    ) -> Result<Value, CompileModuleError> {
        match guard {
            OrderGuard::Guarded => self.without_hoisting(lower),
            OrderGuard::Direct => lower(self),
        }
    }

    pub(super) fn hoist_value_statement(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        let hoist_name = self.allocate_hoisted_local();
        self.register_budget.reserve_locals(1);
        let body = self.without_hoisting(|emitter| {
            emitter.with_syntax_depth(1, |emitter| {
                emitter.with_scoped_budget(|emitter| {
                    emitter.lower_value_statement(
                        expression,
                        ValueDestination::AssignToLocal(&hoist_name),
                    )
                })
            })
        })?;
        let hoisted = format_hoisted_binding(&hoist_name, expression, &body);
        self.push_hoisted_statement(hoisted);
        Ok(hoist_name)
    }

    pub(super) fn lower_outlined_expression(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        self.lower_top_level_outlined_function(|emitter| {
            emitter.lower_value_statement(expression, ValueDestination::Return)
        })
    }

    pub(super) fn lower_statements(
        &mut self,
        statements: &'module [TypedStatement],
        location: SrcSpan,
        destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        let Some((last, preceding)) = statements.split_last() else {
            return Err(self.refuse(
                location,
                LuauRefusal::EmptyFunction {
                    function_name: self.member_name.to_owned(),
                },
            ));
        };
        let mut lines = Vec::with_capacity(statements.len());
        for statement in preceding {
            lines.push(self.lower_statement_for_effects(statement)?);
        }
        let last = match statement_value(last) {
            StatementValue::Expression(expression)
            | StatementValue::Binding {
                value: expression, ..
            } => self.lower_value_statement(expression, destination)?,
            StatementValue::Destructuring(assignment) => {
                self.lower_value_statement(&assignment.value, destination)?
            }
            StatementValue::AssertPattern(assignment) => {
                self.lower_pattern_assignment(assignment, Some(destination))?
            }
            StatementValue::Assert(assertion) => {
                let check = self.lower_assert(assertion)?;
                format!("{check}\n{}", render_value_destination(&destination, "nil"))
            }
        };
        lines.push(last);
        Ok(lines.join("\n"))
    }

    pub(super) fn lower_statement_for_effects(
        &mut self,
        statement: &'module TypedStatement,
    ) -> Result<String, CompileModuleError> {
        match statement_value(statement) {
            StatementValue::Expression(expression) => self.lower_discarded_expression(expression),
            StatementValue::Binding { name, value } => {
                self.lower_local_binding(BindingTarget::UserLocal(name), value)
            }
            StatementValue::Destructuring(assignment)
            | StatementValue::AssertPattern(assignment) => {
                self.lower_pattern_assignment(assignment, None)
            }
            StatementValue::Assert(assertion) => self.lower_assert(assertion),
        }
    }

    fn lower_discarded_expression(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        if let Some(statement) = self.try_lower_discarded_bool_case(expression)? {
            return Ok(statement);
        }
        self.lower_with_scoped_hoisting(|emitter| {
            if let Some(statement) = emitter.try_lower_intrinsic_statement(expression)? {
                return Ok(statement);
            }
            let value = emitter.lower_expression(expression)?;
            Ok(format!("do local _ = {value} end"))
        })
    }

    fn lower_scoped_assign_to_local(
        &mut self,
        slot: &str,
        expression: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        let body = self.with_syntax_depth(1, |emitter| {
            emitter.with_scoped_budget(|emitter| {
                emitter.lower_value_statement(expression, ValueDestination::AssignToLocal(slot))
            })
        })?;
        Ok(format!("do\n{}\nend", indent_lines(&body)))
    }

    fn lower_compound_local_binding(
        &mut self,
        target: BindingTarget<'_>,
        initializer: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        let demand = estimate_statement_expr_demand(initializer);
        let projected_budget = self
            .frame_budget()
            .with_extra_locals(usize::from(!self.uses_case_result_local));
        match choose_case_lowering(CaseLoweringContext {
            budget: projected_budget,
            demand,
            syntax_depth: self.syntax_depth,
            outlining: OutliningAllowance::Allowed,
        }) {
            CaseLoweringForm::OutlinedFrame => {
                let outlined = self.lower_outlined_expression(initializer)?;
                let binding = self.allocate_binding(target);
                Ok(render_binding_assignment(&binding, &outlined))
            }
            CaseLoweringForm::Inline => {
                self.uses_case_result_local = true;
                let assigned = self.lower_scoped_assign_to_local(CASE_RESULT_LOCAL, initializer)?;
                let binding = self.allocate_binding(target);
                Ok(format!(
                    "{assigned}\n{}",
                    render_binding_assignment(&binding, CASE_RESULT_LOCAL),
                ))
            }
        }
    }

    fn lower_binding_with_hoisting(
        &mut self,
        target: BindingTarget<'_>,
        lower_value: impl FnOnce(&mut Self) -> Result<String, CompileModuleError>,
    ) -> Result<String, CompileModuleError> {
        let (mut hoisted, value) = self.with_scoped_budget(|emitter| {
            emitter.with_syntax_depth(1, |emitter| emitter.collect_hoisted_statements(lower_value))
        })?;
        let binding = self.allocate_binding(target);
        if hoisted.is_empty() {
            return Ok(render_binding_assignment(&binding, &value));
        }
        match binding {
            AllocatedBinding::DirectLocal(name) => {
                self.uses_case_result_local = true;
                hoisted.push(format!("{CASE_RESULT_LOCAL} = {value}"));
                Ok(format!(
                    "do\n{}\nend\nlocal {name} = {CASE_RESULT_LOCAL}",
                    indent_lines(&hoisted.join("\n")),
                ))
            }
            AllocatedBinding::SpilledSlot(slot) => {
                hoisted.push(format!("{slot} = {value}"));
                Ok(format!("do\n{}\nend", indent_lines(&hoisted.join("\n"))))
            }
        }
    }

    pub(super) fn lower_local_binding(
        &mut self,
        target: BindingTarget<'_>,
        initializer: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        if let TypedExpr::Case {
            subjects,
            clauses,
            compiled_case,
            location,
            ..
        } = initializer
        {
            return self.lower_case_binding(target, subjects, clauses, compiled_case, *location);
        }
        if matches!(
            initializer,
            TypedExpr::Block { .. }
                | TypedExpr::Pipeline { .. }
                | TypedExpr::RecordUpdate {
                    updated_record_assigned_name: Some(_),
                    ..
                }
        ) {
            return self.lower_compound_local_binding(target, initializer);
        }

        self.lower_binding_with_hoisting(target, |emitter| emitter.lower_expression(initializer))
    }

    fn lower_assert(
        &mut self,
        assertion: &'module TypedAssert,
    ) -> Result<String, CompileModuleError> {
        let failure = self.without_hoisting(|emitter| {
            emitter.with_syntax_depth(2, |emitter| {
                emitter.lower_runtime_failure(
                    RUNTIME_FAILURE_ASSERT,
                    assertion.message.as_ref(),
                    assertion.location,
                )
            })
        })?;
        if matches!(
            assertion.value,
            TypedExpr::Case { .. } | TypedExpr::Block { .. } | TypedExpr::Pipeline { .. }
        ) {
            return self.lower_compound_assert(&assertion.value, &failure);
        }
        self.lower_with_scoped_hoisting(|emitter| {
            let condition = emitter.lower_expression(&assertion.value)?;
            Ok(render_failure_check(FailureCheck {
                unmatched: &format!("not ({condition})"),
                failure: &failure,
            }))
        })
    }

    fn lower_compound_assert(
        &mut self,
        value: &'module TypedExpr,
        failure: &str,
    ) -> Result<String, CompileModuleError> {
        let demand = estimate_statement_expr_demand(value);
        let projected_budget = self.frame_budget().with_extra_locals(1);
        match choose_case_lowering(CaseLoweringContext {
            budget: projected_budget,
            demand,
            syntax_depth: self.syntax_depth,
            outlining: OutliningAllowance::Allowed,
        }) {
            CaseLoweringForm::OutlinedFrame => {
                let condition = self.lower_outlined_expression(value)?;
                Ok(render_failure_check(FailureCheck {
                    unmatched: &format!("not ({condition})"),
                    failure,
                }))
            }
            CaseLoweringForm::Inline => self.lower_inline_compound_assert(value, failure),
        }
    }

    fn lower_inline_compound_assert(
        &mut self,
        value: &'module TypedExpr,
        failure: &str,
    ) -> Result<String, CompileModuleError> {
        let assigned = self.with_syntax_depth(1, |emitter| {
            emitter.with_scoped_budget(|emitter| {
                emitter.register_budget.reserve_locals(1);
                emitter.lower_scoped_assign_to_local("gleam_assert_condition", value)
            })
        })?;
        let check = render_failure_check(FailureCheck {
            unmatched: "not gleam_assert_condition",
            failure,
        });
        Ok(format!(
            "do\n{}\nend",
            indent_lines(&format!(
                "local gleam_assert_condition\n{assigned}\n{check}"
            )),
        ))
    }

    pub(super) fn lower_value_statement(
        &mut self,
        expression: &'module TypedExpr,
        mut destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        match (
            &mut destination,
            self_tail_call(self.source.module.name.as_str(), expression),
        ) {
            (ValueDestination::ReturnOrRepeat(tail_loop), Some((function, arguments)))
                if function == tail_loop.target() =>
            {
                return self.lower_with_scoped_hoisting(|emitter| {
                    let arguments = emitter.lower_call_arguments(arguments)?;
                    Ok(tail_loop.repeat(&arguments))
                });
            }
            (
                ValueDestination::Return
                | ValueDestination::ReturnOrRepeat(_)
                | ValueDestination::AssignToLocal(_),
                Some(_) | None,
            ) => {}
        }

        if let Some(statement) =
            self.lower_intrinsic_nil_statement_hoisted(expression, &destination)?
        {
            return Ok(statement);
        }

        match expression {
            TypedExpr::Block {
                statements,
                location,
                ..
            } => self.lower_statements(statements.as_slice(), *location, destination),
            TypedExpr::Case {
                subjects,
                clauses,
                compiled_case,
                location,
                ..
            } => self.lower_case(subjects, clauses, compiled_case, *location, destination),
            TypedExpr::Pipeline {
                first_value,
                assignments,
                finally,
                ..
            } => self.lower_pipeline(first_value, assignments, finally, destination),
            TypedExpr::RecordUpdate {
                updated_record,
                updated_record_assigned_name: Some(name),
                constructor,
                arguments,
                ..
            } => self.lower_record_update_statement(
                expression,
                RecordUpdateTarget {
                    updated_record,
                    constructor,
                    arguments,
                },
                name,
                &destination,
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
            | TypedExpr::Invalid { .. } => self.lower_with_scoped_hoisting(|emitter| {
                let value = emitter.lower_expression(expression)?;
                Ok(render_value_destination(&destination, &value))
            }),
        }
    }

    fn lower_intrinsic_nil_statement_hoisted(
        &mut self,
        expression: &'module TypedExpr,
        destination: &ValueDestination<'_, 'module>,
    ) -> Result<Option<String>, CompileModuleError> {
        self.with_scoped_budget(|emitter| {
            let (mut hoisted, statement) = emitter.with_syntax_depth(1, |emitter| {
                emitter.collect_hoisted_statements(|emitter| {
                    emitter.try_lower_intrinsic_nil_statement(expression, destination)
                })
            })?;
            let Some(statement) = statement else {
                return Ok(None);
            };
            if hoisted.is_empty() {
                return Ok(Some(statement));
            }
            hoisted.push(statement);
            Ok(Some(format!(
                "do\n{}\nend",
                indent_lines(&hoisted.join("\n")),
            )))
        })
    }

    fn lower_record_update_statement(
        &mut self,
        expression: &'module TypedExpr,
        target: RecordUpdateTarget<'module>,
        assigned_name: &str,
        destination: &ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        if self.syntax_depth >= MAX_SYNTAX_DEPTH {
            let outlined = self.lower_outlined_expression(expression)?;
            return Ok(render_value_destination(destination, &outlined));
        }
        let return_type = target.updated_record.type_();
        let body = self.with_syntax_depth(1, |emitter| {
            emitter.with_scoped_budget(|emitter| {
                let binding = emitter.lower_local_binding(
                    BindingTarget::UserLocal(assigned_name),
                    target.updated_record,
                )?;
                let call_statement = emitter.with_hoisting_scope(|emitter| {
                    let call = emitter.lower_call(
                        target.constructor,
                        target.arguments,
                        target.constructor.location(),
                        return_type,
                    )?;
                    Ok(render_value_destination(destination, &call))
                })?;
                Ok(format!("{binding}\n{call_statement}"))
            })
        })?;
        Ok(format!("do\n{}\nend", indent_lines(&body)))
    }

    fn lower_pipeline(
        &mut self,
        first_value: &'module TypedPipelineAssignment,
        assignments: &'module [(TypedPipelineAssignment, PipelineAssignmentKind)],
        finally: &'module TypedExpr,
        destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        let mut lines = Vec::with_capacity(assignments.len() + 2);
        lines.push(self.lower_local_binding(
            BindingTarget::UserLocal(&first_value.name),
            &first_value.value,
        )?);
        let mut previous = self.lookup_local(&first_value.name);
        for (assignment, _) in assignments {
            let line = match extract_pipeline_echo(&assignment.value) {
                Some(echo) => self.lower_binding_with_hoisting(
                    BindingTarget::UserLocal(&assignment.name),
                    |emitter| {
                        emitter.lower_echo(&previous, echo.message, echo.type_, echo.location)
                    },
                )?,
                None => self.lower_local_binding(
                    BindingTarget::UserLocal(&assignment.name),
                    &assignment.value,
                )?,
            };
            lines.push(line);
            previous = self.lookup_local(&assignment.name);
        }
        let last = match extract_pipeline_echo(finally) {
            Some(echo) => self.lower_with_scoped_hoisting(|emitter| {
                let echoed =
                    emitter.lower_echo(&previous, echo.message, echo.type_, echo.location)?;
                Ok(render_value_destination(&destination, &echoed))
            })?,
            None => self.lower_value_statement(finally, destination)?,
        };
        lines.push(last);
        Ok(lines.join("\n"))
    }
}

struct PipelineEcho<'module> {
    message: Option<&'module TypedExpr>,
    type_: Arc<Type>,
    location: SrcSpan,
}

fn extract_pipeline_echo(stage: &TypedExpr) -> Option<PipelineEcho<'_>> {
    if let TypedExpr::Echo {
        expression: None,
        message,
        type_,
        location,
    } = stage
    {
        return Some(PipelineEcho {
            message: message.as_deref(),
            type_: type_.clone(),
            location: *location,
        });
    }
    None
}

fn format_hoisted_binding(hoist_name: &str, expression: &TypedExpr, body: &str) -> String {
    if matches!(
        expression,
        TypedExpr::RecordUpdate {
            updated_record_assigned_name: Some(_),
            ..
        }
    ) {
        return format!("local {hoist_name}\n{body}");
    }
    format!("local {hoist_name}\ndo\n{}\nend", indent_lines(body))
}

fn is_hoist_local_identifier(value: &str) -> bool {
    let Some(suffix) = value.strip_prefix(HOIST_LOCAL_PREFIX) else {
        return false;
    };
    !suffix.is_empty() && suffix.as_bytes().iter().all(u8::is_ascii_digit)
}
