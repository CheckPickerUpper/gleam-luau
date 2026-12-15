use gleam_core::{
    ast::{AssignmentKind, BoundVariable, Pattern, TypedAssignment, TypedClause, TypedExpr},
    exhaustiveness::{
        Body, BoundValue, CompiledCase, Decision, FallbackCheck, RuntimeCheck, Variable,
        VariantMatch,
    },
    parse::LiteralFloatValue,
    strings::convert_string_escape_chars,
    type_::Warning,
};
use src_span::SrcSpan;

use super::lower_diagnostics::{RuntimeFailure, render_failure_check};
use super::lower_expression::{lower_integer_literal, render_float_literal};
use super::lower_statements::CASE_RESULT_LOCAL;
use super::normalize_case::{normalized_clauses, recompile_case};
use super::register_budget::{
    CaseLoweringForm, OutliningAllowance, SelfTailTarget, choose_case_lowering,
    estimate_branch_demand, estimate_case_demand, expr_contains_self_tail_call,
};
use super::variant_representation::{VARIANT_TAG, native_variant};
use super::{
    EMPTY_LIST, LIST_FIRST, LIST_REST, ModuleEmitter, ValueDestination, indent_lines, local_name,
    quote_string, render_function_literal, render_positional_field, render_single_value_call,
};
use crate::{CompileModuleError, LuauRefusal};

struct CaseCheck {
    condition: String,
    fields: CaseFields,
}

struct InlineBooleanSubject {
    id: usize,
    value: String,
}

enum CaseFields {
    None,
    Locals { declarations: String, count: usize },
    StringSuffix { id: usize, string: CaseString },
}

#[derive(Clone, Copy)]
pub(super) struct CaseString {
    variable_id: usize,
    start: usize,
}

impl CaseString {
    fn suffix(self, bytes: usize) -> Self {
        Self {
            start: self.start + bytes,
            ..self
        }
    }

    pub(super) fn value(self) -> String {
        let subject = case_local(self.variable_id);
        match self.start {
            1 => subject,
            start => format!("string.sub({subject}, {start})"),
        }
    }
}

pub(super) enum CaseStrings<'branch> {
    NoSuffixes,
    Suffix {
        id: usize,
        string: CaseString,
        enclosing: &'branch CaseStrings<'branch>,
    },
}

impl CaseStrings<'_> {
    pub(super) fn string(&self, variable: &Variable) -> CaseString {
        match self {
            Self::NoSuffixes => CaseString {
                variable_id: variable.id,
                start: 1,
            },
            Self::Suffix { id, string, .. } if *id == variable.id => *string,
            Self::Suffix { enclosing, .. } => enclosing.string(variable),
        }
    }

    fn needs_slice(&self, binding: &BoundValue) -> bool {
        match binding {
            BoundValue::Variable(variable) => self.string(variable).start > 1,
            BoundValue::StringSlice { .. } => true,
            BoundValue::LiteralString(_)
            | BoundValue::LiteralInt(_)
            | BoundValue::LiteralFloat(_)
            | BoundValue::BitArraySlice { .. } => false,
        }
    }
}

enum AssignmentOutput<'scope, 'module> {
    Bindings,
    Value {
        subject: &'scope str,
        destination: ValueDestination<'scope, 'module>,
    },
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
        let subject_name = case_local(subject.id);
        let (initializer, decision, output);
        if let Some(destination) = destination {
            (initializer, decision, output) = (
                self.lower_local_binding(&subject_name, &assignment.value)?,
                &compiled.tree,
                AssignmentOutput::Value {
                    subject: &subject_name,
                    destination,
                },
            );
        } else {
            (initializer, decision) = self.lower_assignment_subject(assignment, subject)?;
            output = AssignmentOutput::Bindings;
        }
        let matched =
            self.lower_assignment_decision(decision, assignment, &CaseStrings::NoSuffixes, output)?;
        Ok(join_case_lines(initializer, matched))
    }

    fn lower_assignment_decision(
        &mut self,
        decision: &Decision,
        assignment: &'module TypedAssignment,
        strings: &CaseStrings<'_>,
        output: AssignmentOutput<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        let location = assignment.location;
        match decision {
            Decision::Run { body } => match output {
                AssignmentOutput::Bindings => {
                    self.lower_pattern_bindings(body, strings, location, || {
                        assignment.pattern.bound_variables()
                    })
                }
                AssignmentOutput::Value {
                    subject,
                    destination,
                } => Ok(destination.render(subject)),
            },
            Decision::Switch {
                var,
                choices,
                fallback,
                fallback_check,
            } => {
                // With one pattern and no guard, a switch has at most one matching arm.
                let (unmatched, fields, matched) = match choices.as_slice() {
                    [] => {
                        let fields =
                            self.lower_fallback_fields(var, fallback_check, strings, location)?;
                        return self.with_case_fields(fields, strings, |emitter, strings| {
                            emitter.lower_assignment_decision(fallback, assignment, strings, output)
                        });
                    }
                    [(check, Decision::Fail)] => (
                        self.lower_case_check(var, check, strings, location)?
                            .condition,
                        self.lower_fallback_fields(var, fallback_check, strings, location)?,
                        fallback.as_ref(),
                    ),
                    [(check, matched)] if matches!(fallback.as_ref(), Decision::Fail) => {
                        let check = self.lower_case_check(var, check, strings, location)?;
                        (format!("not ({})", check.condition), check.fields, matched)
                    }
                    [_] | [_, _, ..] => {
                        return Err(self.refuse_assignment_decision(location, decision));
                    }
                };
                let failure = self.lower_assignment_failure(assignment, &Decision::Fail)?;
                let matched = self.with_case_fields(fields, strings, |emitter, strings| {
                    emitter.lower_assignment_decision(matched, assignment, strings, output)
                })?;
                Ok(join_case_lines(
                    render_failure_check(&unmatched, &failure),
                    matched,
                ))
            }
            Decision::Fail => self.lower_assignment_failure(assignment, decision),
            Decision::Guard { .. } => Err(self.refuse_assignment_decision(location, decision)),
        }
    }

    fn lower_assignment_failure(
        &mut self,
        assignment: &'module TypedAssignment,
        decision: &Decision,
    ) -> Result<String, CompileModuleError> {
        match &assignment.kind {
            AssignmentKind::Assert {
                location, message, ..
            } => self.lower_runtime_failure(RuntimeFailure::LetAssert, message.as_ref(), *location),
            AssignmentKind::Let | AssignmentKind::Generated => {
                Err(self.refuse_assignment_decision(assignment.location, decision))
            }
        }
    }

    fn refuse_assignment_decision(
        &self,
        location: SrcSpan,
        decision: &Decision,
    ) -> CompileModuleError {
        self.refuse(
            location,
            LuauRefusal::AssignmentDecision {
                decision: Box::new(decision.clone()),
            },
        )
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
            let names = slots
                .iter()
                .map(|variable| case_local(variable.id))
                .collect::<Vec<_>>()
                .join(", ");
            let values = self.lower_expression_list(elements)?;
            self.register_budget.reserve_locals(slots.len());
            return Ok((format!("local {names} = {values}"), fallback));
        }

        let local = self.lower_local_binding(&case_local(subject.id), &assignment.value)?;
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
        match choose_case_lowering(self.active_frame_locals(), demand, outlining) {
            CaseLoweringForm::OutlinedFrame => {
                let outlined = self.lower_outlined_case(subjects, clauses, compiled, location)?;
                Ok(destination.render(&outlined))
            }
            CaseLoweringForm::Inline => {
                self.lower_compiled_case(subjects, clauses, compiled, location, destination)
            }
        }
    }

    pub(super) fn lower_case_binding(
        &mut self,
        name: &str,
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
        let projected_locals = self
            .active_frame_locals()
            .saturating_add(usize::from(!self.uses_case_result_local));
        match choose_case_lowering(projected_locals, demand, OutliningAllowance::Allowed) {
            CaseLoweringForm::OutlinedFrame => {
                let outlined = self.lower_outlined_case(subjects, clauses, compiled, location)?;
                self.register_budget.reserve_locals(1);
                Ok(format!("local {name} = {outlined}"))
            }
            CaseLoweringForm::Inline => {
                // Copy each result into its binding before the next case reuses the local.
                self.uses_case_result_local = true;
                let body = self.lower_compiled_case(
                    subjects,
                    clauses,
                    compiled,
                    location,
                    ValueDestination::AssignToLocal(CASE_RESULT_LOCAL),
                )?;
                self.register_budget.reserve_locals(1);
                Ok(format!(
                    "do\n{}\nend\nlocal {name} = {CASE_RESULT_LOCAL}",
                    indent_lines(&body),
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
        // A call can have many arguments live when a case expression needs its result slot.
        if let ([subject], [variable]) = (subjects, compiled.subject_variables.as_slice())
            && variable.type_.is_bool()
            && let Some(value) = self.lower_inline_case_value(subject)?
            && let Some(inlined) = self.lower_inline_case_decision(
                &compiled.tree,
                clauses,
                &InlineBooleanSubject {
                    id: variable.id,
                    value,
                },
                location,
            )?
        {
            return Ok(inlined);
        }
        self.lower_outlined_case(subjects, clauses, compiled, location)
    }

    fn lower_outlined_case(
        &mut self,
        subjects: &'module [TypedExpr],
        clauses: &'module [TypedClause],
        compiled: &CompiledCase,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let body = self.lower_function_scope(0, |emitter| {
            emitter.lower_compiled_case(
                subjects,
                clauses,
                compiled,
                location,
                ValueDestination::Return,
            )
        })?;
        Ok(render_single_value_call(
            &render_function_literal("", &body),
            "",
        ))
    }

    fn outlining_allowance(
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

    fn with_case_fields(
        &mut self,
        fields: CaseFields,
        strings: &CaseStrings<'_>,
        lower: impl FnOnce(&mut Self, &CaseStrings<'_>) -> Result<String, CompileModuleError>,
    ) -> Result<String, CompileModuleError> {
        match fields {
            CaseFields::None => lower(self, strings),
            CaseFields::Locals {
                declarations,
                count,
            } => {
                self.register_budget.reserve_locals(count);
                Ok(join_case_lines(declarations, lower(self, strings)?))
            }
            CaseFields::StringSuffix { id, string } => lower(
                self,
                &CaseStrings::Suffix {
                    id,
                    string,
                    enclosing: strings,
                },
            ),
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
                let name = case_local(variable.id);
                lines.push(emitter.lower_local_binding(&name, subject)?);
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

    fn lower_inline_case_decision(
        &mut self,
        decision: &Decision,
        clauses: &'module [TypedClause],
        subject: &InlineBooleanSubject,
        location: SrcSpan,
    ) -> Result<Option<String>, CompileModuleError> {
        match decision {
            Decision::Run { body } => {
                if !body.bindings.is_empty() {
                    return Ok(None);
                }
                let clause = self.case_clause(clauses, body.clause_index, location)?;
                self.lower_inline_case_value(&clause.then)
            }
            Decision::Switch {
                var,
                choices,
                fallback,
                fallback_check,
            } => {
                if var.id != subject.id {
                    return Ok(None);
                }
                match self.lower_fallback_fields(
                    var,
                    fallback_check,
                    &CaseStrings::NoSuffixes,
                    location,
                )? {
                    CaseFields::None => {}
                    CaseFields::Locals { .. } | CaseFields::StringSuffix { .. } => {
                        return Ok(None);
                    }
                }
                match choices.as_slice() {
                    [] => self.lower_inline_case_decision(fallback, clauses, subject, location),
                    [(RuntimeCheck::Variant { match_, .. }, branch)] => {
                        let Some(value) = native_case_variant(var, match_) else {
                            return Ok(None);
                        };
                        let Some(matched) =
                            self.lower_inline_case_decision(branch, clauses, subject, location)?
                        else {
                            return Ok(None);
                        };
                        let Some(remaining) =
                            self.lower_inline_case_decision(fallback, clauses, subject, location)?
                        else {
                            return Ok(None);
                        };
                        let condition = case_equality(&subject.value, value);
                        Ok(Some(format!(
                            "(if {condition} then {matched} else {remaining})"
                        )))
                    }
                    [_] | [_, _, ..] => Ok(None),
                }
            }
            Decision::Guard { .. } | Decision::Fail => Ok(None),
        }
    }

    fn lower_case_decision(
        &mut self,
        decision: &Decision,
        clauses: &'module [TypedClause],
        strings: &CaseStrings<'_>,
        location: SrcSpan,
        mut destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        match decision {
            Decision::Run { body } => {
                self.lower_case_body(body, clauses, strings, location, destination)
            }
            Decision::Switch {
                var,
                choices,
                fallback,
                fallback_check,
            } => {
                let mut lines = Vec::new();
                for (index, (check, branch)) in choices.iter().enumerate() {
                    let CaseCheck { condition, fields } =
                        self.lower_case_check(var, check, strings, location)?;
                    let branch = self.with_scoped_budget(|emitter| {
                        emitter.with_case_fields(fields, strings, |emitter, strings| {
                            emitter.lower_case_decision(
                                branch,
                                clauses,
                                strings,
                                location,
                                destination.reborrow(),
                            )
                        })
                    })?;
                    let keyword = match index {
                        0 => "if",
                        _ => "elseif",
                    };
                    lines.push(format!("{keyword} {condition} then"));
                    lines.push(indent_lines(&branch));
                }
                let fallback_fields =
                    self.lower_fallback_fields(var, fallback_check, strings, location)?;
                let fallback = self.with_scoped_budget(|emitter| {
                    emitter.with_case_fields(fallback_fields, strings, |emitter, strings| {
                        emitter.lower_case_decision(
                            fallback,
                            clauses,
                            strings,
                            location,
                            destination,
                        )
                    })
                })?;
                if choices.is_empty() {
                    return Ok(fallback);
                }
                lines.push("else".to_owned());
                lines.push(indent_lines(&fallback));
                lines.push("end".to_owned());
                Ok(lines.join("\n"))
            }
            Decision::Guard {
                guard,
                if_true,
                if_false,
            } => {
                let clause = self.case_clause(clauses, *guard, location)?;
                let guard = clause.guard.as_ref().ok_or_else(|| {
                    self.refuse(
                        clause.location(),
                        LuauRefusal::MissingCaseGuard { index: *guard },
                    )
                })?;
                let condition = self.lower_guard(guard, if_true, strings)?;
                let matched = self.with_scoped_budget(|emitter| {
                    emitter.lower_case_body(
                        if_true,
                        clauses,
                        strings,
                        location,
                        destination.reborrow(),
                    )
                })?;
                let remaining = self.with_scoped_budget(|emitter| {
                    emitter.lower_case_decision(if_false, clauses, strings, location, destination)
                })?;
                Ok(format!(
                    "if {condition} then\n{}\nelse\n{}\nend",
                    indent_lines(&matched),
                    indent_lines(&remaining),
                ))
            }
            Decision::Fail => Err(self.refuse(location, LuauRefusal::Case)),
        }
    }

    fn case_clause(
        &self,
        clauses: &'module [TypedClause],
        index: usize,
        location: SrcSpan,
    ) -> Result<&'module TypedClause, CompileModuleError> {
        clauses
            .get(index)
            .ok_or_else(|| self.refuse(location, LuauRefusal::MissingCaseClause { index }))
    }

    fn lower_case_body(
        &mut self,
        body: &Body,
        clauses: &'module [TypedClause],
        strings: &CaseStrings<'_>,
        location: SrcSpan,
        destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        let clause = self.case_clause(clauses, body.clause_index, location)?;
        let outlining = self.outlining_allowance(&destination, |target| {
            expr_contains_self_tail_call(target, &clause.then)
        });
        let demand = estimate_branch_demand(body, clause);
        match choose_case_lowering(self.active_frame_locals(), demand, outlining) {
            CaseLoweringForm::OutlinedFrame => {
                let outlined = self.lower_function_scope(0, |emitter| {
                    emitter.lower_inline_case_body(body, clause, strings, ValueDestination::Return)
                })?;
                let call = render_single_value_call(&render_function_literal("", &outlined), "");
                Ok(destination.render(&call))
            }
            CaseLoweringForm::Inline => {
                self.lower_inline_case_body(body, clause, strings, destination)
            }
        }
    }

    fn lower_inline_case_body(
        &mut self,
        body: &Body,
        clause: &'module TypedClause,
        strings: &CaseStrings<'_>,
        destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        let bindings = self.lower_pattern_bindings(body, strings, clause.location(), || {
            clause.bound_variables()
        })?;
        let branch = self.lower_value_statement(&clause.then, destination)?;
        Ok(join_case_lines(bindings, branch))
    }

    fn lower_pattern_bindings<Variables: IntoIterator<Item = BoundVariable>>(
        &mut self,
        body: &Body,
        strings: &CaseStrings<'_>,
        location: SrcSpan,
        variables: impl FnOnce() -> Variables,
    ) -> Result<String, CompileModuleError> {
        let mut unread = Vec::new();
        if body
            .bindings
            .iter()
            .any(|(_, value)| strings.needs_slice(value))
        {
            let warnings = &self.source.module.ast.type_info.warnings;
            unread.extend(
                variables()
                    .into_iter()
                    .filter(|variable| {
                        warnings.iter().any(|warning| {
                            matches!(warning, Warning::UnusedVariable { location, .. } if *location == variable.location)
                        })
                    })
                    .map(|variable| variable.name()),
            );
        }
        let has_bit_array_slice = body
            .bindings
            .iter()
            .any(|(_, value)| matches!(value, BoundValue::BitArraySlice { .. }));
        let mut pairs = Vec::new();
        for (name, value) in &body.bindings {
            if strings.needs_slice(value) && unread.contains(name) {
                continue;
            }
            let value = self.lower_pattern_value(value, strings, location)?;
            pairs.push((local_name(name), value));
        }
        self.register_budget.reserve_locals(pairs.len());
        if has_bit_array_slice && pairs.len() > 1 {
            // Evaluate all slice expressions before any binding shadows an outer size variable.
            let names = pairs
                .iter()
                .map(|(name, _)| name.as_str())
                .collect::<Vec<_>>()
                .join(", ");
            let values = pairs
                .iter()
                .map(|(_, value)| format!("({value})"))
                .collect::<Vec<_>>()
                .join(", ");
            return Ok(format!("local {names} = {values}"));
        }
        let lines = pairs
            .into_iter()
            .map(|(name, value)| format!("local {name} = {value}"))
            .collect::<Vec<_>>();
        Ok(lines.join("\n"))
    }

    pub(super) fn lower_pattern_value(
        &mut self,
        value: &BoundValue,
        strings: &CaseStrings<'_>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        match value {
            BoundValue::Variable(variable) => Ok(strings.string(variable).value()),
            BoundValue::LiteralString(value) => {
                Ok(quote_string(&convert_string_escape_chars(value)))
            }
            BoundValue::LiteralInt(value) => lower_integer_literal(value, &value.to_string())
                .map_err(|reason| self.refuse(location, reason)),
            BoundValue::LiteralFloat(float_value) => LiteralFloatValue::parse(float_value)
                .map(|parsed| render_float_literal(parsed.value()))
                .ok_or_else(|| {
                    self.refuse(
                        location,
                        LuauRefusal::CaseBinding {
                            value: Box::new(value.clone()),
                        },
                    )
                }),
            BoundValue::StringSlice { subject, prefix } => Ok(strings
                .string(subject)
                .suffix(convert_string_escape_chars(prefix).len())
                .value()),
            BoundValue::BitArraySlice {
                bit_array,
                read_action,
            } => self.lower_bit_array_read(bit_array, read_action, strings, location),
        }
    }

    fn lower_fallback_fields(
        &mut self,
        variable: &Variable,
        fallback: &FallbackCheck,
        strings: &CaseStrings<'_>,
        location: SrcSpan,
    ) -> Result<CaseFields, CompileModuleError> {
        match fallback {
            FallbackCheck::RuntimeCheck { check } => Ok(self
                .lower_case_check(variable, check, strings, location)?
                .fields),
            FallbackCheck::InfiniteCatchAll | FallbackCheck::CatchAll { .. } => {
                Ok(CaseFields::None)
            }
        }
    }

    fn lower_case_check(
        &mut self,
        variable: &Variable,
        check: &RuntimeCheck,
        strings: &CaseStrings<'_>,
        location: SrcSpan,
    ) -> Result<CaseCheck, CompileModuleError> {
        let subject = strings.string(variable).value();
        let equals = |value: &str| {
            Ok(CaseCheck {
                condition: case_equality(&subject, value),
                fields: CaseFields::None,
            })
        };
        match check {
            RuntimeCheck::EmptyList => equals(EMPTY_LIST),
            RuntimeCheck::NonEmptyList { first, rest } => Ok(CaseCheck {
                condition: format!("{subject} ~= {EMPTY_LIST}"),
                fields: CaseFields::Locals {
                    declarations: format!(
                        "local {}, {} = {subject}.{LIST_FIRST}, {subject}.{LIST_REST}",
                        case_local(first.id),
                        case_local(rest.id),
                    ),
                    count: 2,
                },
            }),
            RuntimeCheck::Variant {
                match_,
                index,
                fields,
                ..
            } => {
                if let Some(value) = native_case_variant(variable, match_) {
                    return equals(value);
                }
                Ok(CaseCheck {
                    condition: format!("{subject}.{VARIANT_TAG} == {index}"),
                    fields: positional_fields(&subject, fields),
                })
            }
            RuntimeCheck::Int { int_value } => equals(
                &lower_integer_literal(int_value, &int_value.to_string())
                    .map_err(|reason| self.refuse(location, reason))?,
            ),
            RuntimeCheck::Float { float_value } => {
                equals(&render_float_literal(float_value.value()))
            }
            RuntimeCheck::String { value } => {
                let value = convert_string_escape_chars(value);
                let string = strings.string(variable);
                if string.start == 1 {
                    return equals(&quote_string(&value));
                }
                let subject = case_local(string.variable_id);
                let end = string.start - 1 + value.len();
                Ok(CaseCheck {
                    condition: format!(
                        "#{subject} == {end} and string.find({subject}, {}, {start}, true) == {start}",
                        quote_string(&value),
                        start = string.start,
                    ),
                    fields: CaseFields::None,
                })
            }
            RuntimeCheck::StringPrefix { prefix, rest } => {
                let prefix = convert_string_escape_chars(prefix);
                let string = strings.string(variable);
                let subject = case_local(string.variable_id);
                let start = string.start;
                let quoted_prefix = quote_string(&prefix);
                Ok(CaseCheck {
                    condition: format!(
                        "string.find({subject}, {quoted_prefix}, {start}, true) == {start}"
                    ),
                    fields: CaseFields::StringSuffix {
                        id: rest.id,
                        string: string.suffix(prefix.len()),
                    },
                })
            }
            RuntimeCheck::Tuple { elements, .. } => Ok(CaseCheck {
                condition: "true".to_owned(),
                fields: positional_fields(&subject, elements),
            }),
            RuntimeCheck::BitArray { test } => Ok(CaseCheck {
                condition: self.lower_bit_array_check(variable, test, strings, location)?,
                fields: CaseFields::None,
            }),
        }
    }
}

fn native_case_variant(variable: &Variable, match_: &VariantMatch) -> Option<&'static str> {
    let name = match match_ {
        VariantMatch::ExplicitlyMatchedOn { name, .. }
        | VariantMatch::NeverExplicitlyMatchedOn { name } => name,
    };
    native_variant(&variable.type_, name)
}

fn case_equality(subject: &str, literal: &str) -> String {
    format!("{subject} == {literal}")
}

fn case_local(id: usize) -> String {
    format!("gleam_case_{id}")
}

fn positional_fields(subject: &str, fields: &[Variable]) -> CaseFields {
    if fields.is_empty() {
        return CaseFields::None;
    }
    let declarations = fields
        .iter()
        .zip(0..)
        .map(|(variable, index)| {
            let field = render_positional_field(subject, index);
            format!("local {} = {field}", case_local(variable.id))
        })
        .collect::<Vec<_>>();
    CaseFields::Locals {
        declarations: declarations.join("\n"),
        count: fields.len(),
    }
}

fn join_case_lines(mut first: String, second: String) -> String {
    if first.is_empty() {
        return second;
    }
    if !second.is_empty() {
        first.push('\n');
        first.push_str(&second);
    }
    first
}
