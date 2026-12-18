use gleam_core::{
    ast::{Pattern, TypedAssignment, TypedClause, TypedExpr},
    exhaustiveness::{BoundValue, CompiledCase, Decision, FallbackCheck, RuntimeCheck, Variable},
};
use src_span::SrcSpan;

use super::{
    ModuleEmitter,
    expression_order::{ExpressionDepth, expr_exceeds_inline_budget},
    frame_bindings::{
        BindingTarget, CASE_RESULT_LOCAL, case_local_name, render_binding_assignment,
    },
    normalize_case::{normalized_clauses, recompile_case},
    register_budget::{
        CaseLoweringContext, CaseLoweringForm, InlineBoolCase, OutliningAllowance,
        SAFE_LOCAL_CEILING, choose_case_lowering, estimate_case_demand,
        estimate_inline_bool_case_demand, match_inline_bool_case,
    },
    statements::{ValueDestination, render_value_destination},
    tail_loop::{SelfTailTarget, expr_contains_self_tail_call},
};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{module_model::MAX_SYNTAX_DEPTH, syntax::indent_lines},
};

pub(super) enum AssignmentOutput<'scope, 'module> {
    Bindings,
    Value {
        subject: &'scope str,
        destination: ValueDestination<'scope, 'module>,
    },
}

#[derive(Clone, Copy)]
pub(in crate::luau) struct CaseString {
    variable_id: usize,
    start: usize,
}

impl CaseString {
    pub(super) const fn variable_id(self) -> usize {
        self.variable_id
    }

    pub(super) const fn start(self) -> usize {
        self.start
    }

    pub(super) const fn suffix(self, bytes: usize) -> Self {
        Self {
            start: self.start + bytes,
            ..self
        }
    }

    pub(in crate::luau) fn value(self, emitter: &ModuleEmitter<'_, '_>) -> String {
        let subject = emitter.lookup_case_var(self.variable_id);
        match self.start {
            1 => subject,
            start => format!("string.sub({subject}, {start})"),
        }
    }
}

pub(in crate::luau) enum CaseStrings<'branch> {
    NoSuffixes,
    Suffix {
        id: usize,
        string: CaseString,
        enclosing: &'branch CaseStrings<'branch>,
    },
}

#[must_use]
pub(in crate::luau) fn case_string(strings: &CaseStrings<'_>, variable: &Variable) -> CaseString {
    match strings {
        CaseStrings::NoSuffixes => CaseString {
            variable_id: variable.id,
            start: 1,
        },
        CaseStrings::Suffix { id, string, .. } if *id == variable.id => *string,
        CaseStrings::Suffix { enclosing, .. } => case_string(enclosing, variable),
    }
}

#[must_use]
pub(super) fn case_binding_needs_slice(strings: &CaseStrings<'_>, binding: &BoundValue) -> bool {
    match binding {
        BoundValue::Variable(variable) => case_string(strings, variable).start() > 1,
        BoundValue::StringSlice { .. } => true,
        BoundValue::LiteralString(_)
        | BoundValue::LiteralInt(_)
        | BoundValue::LiteralFloat(_)
        | BoundValue::BitArraySlice { .. } => false,
    }
}

pub(super) struct LinePair {
    pub(super) first: String,
    pub(super) second: String,
}

pub(super) fn join_non_empty_lines(lines: LinePair) -> String {
    let mut first = lines.first;
    if first.is_empty() {
        return lines.second;
    }
    if !lines.second.is_empty() {
        first.push('\n');
        first.push_str(&lines.second);
    }
    first
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) fn lower_pattern_assignment(
        &mut self,
        assignment: &'module TypedAssignment,
        destination: Option<ValueDestination<'_, 'module>>,
    ) -> Result<String, CompileModuleError> {
        let location = assignment.location;
        let compiled = &assignment.compiled_case;
        let [subject] = compiled.subject_variables.as_slice() else {
            return Err(self.refuse(
                location,
                LuauRefusal::AssignmentSubjectCount {
                    count: compiled.subject_variables.len(),
                },
            ));
        };
        if let Some(destination) = destination {
            let initializer = self
                .lower_local_binding(BindingTarget::CaseVariable(subject.id), &assignment.value)?;
            let subject_expr = self.lookup_case_var(subject.id);
            let matched = self.lower_assignment_decision(
                &compiled.tree,
                assignment,
                &CaseStrings::NoSuffixes,
                AssignmentOutput::Value {
                    subject: &subject_expr,
                    destination,
                },
            )?;
            return Ok(join_non_empty_lines(LinePair {
                first: initializer,
                second: matched,
            }));
        }
        let (initializer, decision) = self.lower_assignment_subject(assignment, subject)?;
        let matched = self.lower_assignment_decision(
            decision,
            assignment,
            &CaseStrings::NoSuffixes,
            AssignmentOutput::Bindings,
        )?;
        Ok(join_non_empty_lines(LinePair {
            first: initializer,
            second: matched,
        }))
    }

    fn lower_assignment_subject(
        &mut self,
        assignment: &'module TypedAssignment,
        subject: &Variable,
    ) -> Result<(String, &'module Decision), CompileModuleError> {
        let decision = &assignment.compiled_case.tree;
        if let (
            Pattern::Tuple { .. },
            TypedExpr::Tuple { elements, .. },
            Decision::Switch {
                var,
                choices,
                fallback,
                fallback_check: FallbackCheck::RuntimeCheck { check },
            },
        ) = (&assignment.pattern, &assignment.value, decision)
            && var.id == subject.id
            && choices.is_empty()
            && let RuntimeCheck::Tuple {
                elements: slots, ..
            } = check.as_ref()
        {
            // The pattern has no alias for the whole tuple, so only its fields need locals.
            if slots.is_empty() {
                return Ok((String::new(), fallback));
            }
            if slots.len() <= 8
                && slots.len() == elements.len()
                && self.active_frame_locals().saturating_add(slots.len()) <= SAFE_LOCAL_CEILING
            {
                let names = slots
                    .iter()
                    .map(|variable| case_local_name(variable.id))
                    .collect::<Vec<_>>()
                    .join(", ");
                let line =
                    self.lower_fresh_bindings_with_hoisting(&names, slots.len(), |emitter| {
                        emitter.lower_expression_list(elements)
                    })?;
                for variable in slots {
                    self.bind_direct_case_var(variable.id);
                }
                return Ok((line, fallback));
            }
            let lines = slots
                .iter()
                .zip(elements)
                .map(|(variable, element)| {
                    self.lower_local_binding(BindingTarget::CaseVariable(variable.id), element)
                })
                .collect::<Result<Vec<_>, _>>()?;
            return Ok((lines.join("\n"), fallback));
        }

        let local =
            self.lower_local_binding(BindingTarget::CaseVariable(subject.id), &assignment.value)?;
        Ok((local, decision))
    }

    pub(super) fn lower_case(
        &mut self,
        subjects: &'module [TypedExpr],
        clauses: &'module [TypedClause],
        compiled: &CompiledCase,
        location: SrcSpan,
        destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        let normalized = self.normalize_case(clauses, compiled);
        let compiled = match &normalized {
            Some(normalized) => normalized,
            None => compiled,
        };
        let outlining = self.outlining_allowance(&destination, |target| {
            clauses
                .iter()
                .any(|clause| expr_contains_self_tail_call(target, &clause.then))
        });
        let demand = estimate_case_demand(subjects, clauses, compiled);
        match choose_case_lowering(CaseLoweringContext {
            budget: self.frame_budget(),
            demand,
            syntax_depth: self.syntax_depth,
            outlining,
        }) {
            CaseLoweringForm::OutlinedFrame => {
                let outlined = self.lower_outlined_case(subjects, clauses, compiled, location)?;
                Ok(render_value_destination(&destination, &outlined))
            }
            CaseLoweringForm::Inline => {
                self.lower_compiled_case(subjects, clauses, compiled, location, destination)
            }
        }
    }

    pub(super) fn lower_case_binding(
        &mut self,
        target: BindingTarget<'_>,
        subjects: &'module [TypedExpr],
        clauses: &'module [TypedClause],
        compiled: &CompiledCase,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let normalized = self.normalize_case(clauses, compiled);
        let compiled = match &normalized {
            Some(normalized) => normalized,
            None => compiled,
        };
        let demand = estimate_case_demand(subjects, clauses, compiled);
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
                let outlined = self.lower_outlined_case(subjects, clauses, compiled, location)?;
                let binding = self.allocate_binding(target);
                Ok(render_binding_assignment(&binding, &outlined))
            }
            CaseLoweringForm::Inline => {
                // Copy each result into its binding before the next case reuses the local.
                self.uses_case_result_local = true;
                let body = self.with_syntax_depth(1, |emitter| {
                    emitter.lower_compiled_case(
                        subjects,
                        clauses,
                        compiled,
                        location,
                        ValueDestination::AssignToLocal(CASE_RESULT_LOCAL),
                    )
                })?;
                let binding = self.allocate_binding(target);
                Ok(format!(
                    "do\n{}\nend\n{}",
                    indent_lines(&body),
                    render_binding_assignment(&binding, CASE_RESULT_LOCAL),
                ))
            }
        }
    }

    pub(super) fn lower_case_expression(
        &mut self,
        subjects: &'module [TypedExpr],
        clauses: &'module [TypedClause],
        compiled: &CompiledCase,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let normalized = self.normalize_case(clauses, compiled);
        let compiled = match &normalized {
            Some(normalized) => normalized,
            None => compiled,
        };
        if self.syntax_depth >= MAX_SYNTAX_DEPTH {
            return self.lower_outlined_case(subjects, clauses, compiled, location);
        }
        if let Some((subject, indices)) = match_inline_bool_case(subjects, compiled) {
            let when_true = self.case_clause(clauses, indices.when_true_index, location)?;
            let when_false = self.case_clause(clauses, indices.when_false_index, location)?;
            let demand = estimate_inline_bool_case_demand(InlineBoolCase {
                subject,
                when_true: &when_true.then,
                when_false: &when_false.then,
            });
            let child_budget = self.frame_budget().with_extra_registers(2);
            let child_depth = ExpressionDepth {
                expr: self.expr_depth,
                syntax: self.syntax_depth.saturating_add(2),
            };
            let exceeds_budget = expr_exceeds_inline_budget(subject, child_depth, child_budget)
                || expr_exceeds_inline_budget(&when_true.then, child_depth, child_budget)
                || expr_exceeds_inline_budget(&when_false.then, child_depth, child_budget);
            if !self.can_inline_demand(demand) || exceeds_budget {
                return self.lower_outlined_case(subjects, clauses, compiled, location);
            }
            return self.with_syntax_depth(2, |emitter| {
                emitter.with_expression_registers(2, |emitter| {
                    let subject_expr = emitter.lower_expression(subject)?;
                    let true_expr = emitter
                        .without_hoisting(|emitter| emitter.lower_expression(&when_true.then))?;
                    let false_expr = emitter
                        .without_hoisting(|emitter| emitter.lower_expression(&when_false.then))?;
                    Ok(format!(
                        "(if {subject_expr} then {true_expr} else {false_expr})"
                    ))
                })
            });
        }
        if self.is_hoisting_active() && self.syntax_depth < MAX_SYNTAX_DEPTH {
            let demand = estimate_case_demand(subjects, clauses, compiled);
            if self.can_hoist_demand(demand) {
                return self.hoist_compiled_case(subjects, clauses, compiled, location);
            }
        }
        self.lower_outlined_case(subjects, clauses, compiled, location)
    }

    fn hoist_compiled_case(
        &mut self,
        subjects: &'module [TypedExpr],
        clauses: &'module [TypedClause],
        compiled: &CompiledCase,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let hoist_name = self.allocate_hoisted_local();
        self.register_budget.reserve_locals(1);
        let body = self.without_hoisting(|emitter| {
            emitter.with_syntax_depth(1, |emitter| {
                emitter.lower_compiled_case(
                    subjects,
                    clauses,
                    compiled,
                    location,
                    ValueDestination::AssignToLocal(&hoist_name),
                )
            })
        })?;
        self.push_hoisted_statement(format!(
            "local {hoist_name}\ndo\n{}\nend",
            indent_lines(&body),
        ));
        Ok(hoist_name)
    }

    fn lower_outlined_case(
        &mut self,
        subjects: &'module [TypedExpr],
        clauses: &'module [TypedClause],
        compiled: &CompiledCase,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        self.lower_top_level_outlined_function(|emitter| {
            emitter.lower_compiled_case(
                subjects,
                clauses,
                compiled,
                location,
                ValueDestination::Return,
            )
        })
    }

    pub(super) fn outlining_allowance(
        &self,
        destination: &ValueDestination<'_, 'module>,
        has_self_tail_call: impl FnOnce(SelfTailTarget<'_>) -> bool,
    ) -> OutliningAllowance {
        match destination {
            ValueDestination::Return | ValueDestination::AssignToLocal(_) => {
                OutliningAllowance::Allowed
            }
            ValueDestination::ReturnOrRepeat(tail_loop) => {
                let target = SelfTailTarget {
                    module_name: self.source.module.name.as_str(),
                    function_name: tail_loop.target(),
                };
                if has_self_tail_call(target) {
                    return OutliningAllowance::Disallowed;
                }
                OutliningAllowance::Allowed
            }
        }
    }

    fn normalize_case(
        &self,
        clauses: &'module [TypedClause],
        compiled: &CompiledCase,
    ) -> Option<CompiledCase> {
        normalized_clauses(clauses)
            .map(|clauses| recompile_case(self.source, &compiled.subject_variables, &clauses))
    }

    fn lower_compiled_case(
        &mut self,
        subjects: &'module [TypedExpr],
        clauses: &'module [TypedClause],
        compiled: &CompiledCase,
        location: SrcSpan,
        destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        self.with_scoped_budget(|emitter| {
            let mut lines = Vec::new();
            for (subject, variable) in subjects.iter().zip(&compiled.subject_variables) {
                lines.push(
                    emitter
                        .lower_local_binding(BindingTarget::CaseVariable(variable.id), subject)?,
                );
            }
            lines.push(emitter.lower_case_decision(
                &compiled.tree,
                clauses,
                &CaseStrings::NoSuffixes,
                location,
                destination,
            )?);
            Ok(lines.join("\n"))
        })
    }

    pub(super) fn case_clause(
        &self,
        clauses: &'module [TypedClause],
        index: usize,
        location: SrcSpan,
    ) -> Result<&'module TypedClause, CompileModuleError> {
        clauses
            .get(index)
            .ok_or_else(|| self.refuse(location, LuauRefusal::MissingCaseClause { index }))
    }
}
