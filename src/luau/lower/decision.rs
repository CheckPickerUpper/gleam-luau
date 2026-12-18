use ecow::EcoString;
use gleam_core::{
    ast::{AssignmentKind, BoundVariable, TypedAssignment, TypedClause},
    exhaustiveness::{Body, BoundValue, Decision, FallbackCheck, RuntimeCheck, Variable},
    parse::LiteralFloatValue,
    strings::convert_string_escape_chars,
    type_::Warning,
};
use src_span::SrcSpan;

use super::{
    ModuleEmitter,
    case::{
        AssignmentOutput, CaseString, CaseStrings, LinePair, case_binding_needs_slice, case_string,
        join_non_empty_lines,
    },
    diagnostics::{FailureCheck, RUNTIME_FAILURE_LET_ASSERT, render_failure_check},
    expression::{lower_integer_literal, render_float_literal},
    frame_bindings::{BindingTarget, render_binding_assignment},
    register_budget::{
        CaseLoweringContext, CaseLoweringForm, SAFE_LOCAL_CEILING, choose_case_lowering,
        estimate_branch_demand,
    },
    statements::{ValueDestination, reborrow_value_destination, render_value_destination},
    tail_loop::expr_contains_self_tail_call,
};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{
        module_model::MAX_SYNTAX_DEPTH,
        syntax::{LIST_FIRST, LIST_REST, indent_lines, quote_string, render_positional_field},
        variant_representation::{
            native_case_variant, native_variant_literal, render_variant_field_access,
            render_variant_name_check, variant_match_name,
        },
    },
    variant_layout::{VariantFieldKey, variant_field_keys},
};

const MAX_INLINE_SWITCH_CHOICES: usize = 16;

fn decision_adds_syntax_depth(decision: &Decision) -> bool {
    match decision {
        Decision::Switch { choices, .. } => !choices.is_empty(),
        Decision::Guard { .. } => true,
        Decision::Run { .. } | Decision::Fail => false,
    }
}

struct CaseCheck {
    condition: String,
    fields: CaseFields,
}

struct CaseFieldBinding {
    variable_id: usize,
    value: String,
}

enum CaseFields {
    NoFields,
    Bindings(Vec<CaseFieldBinding>),
    StringSuffix { id: usize, string: CaseString },
}

#[derive(Clone, Copy)]
struct CaseEquality<'a> {
    subject: &'a str,
    literal: &'a str,
}

#[derive(Clone, Copy)]
struct CaseContext<'a, 'module> {
    clauses: &'module [TypedClause],
    strings: &'a CaseStrings<'a>,
    location: SrcSpan,
}

#[derive(Clone, Copy)]
struct CaseSwitch<'a> {
    variable: &'a Variable,
    choices: &'a [(RuntimeCheck, Decision)],
    fallback: &'a Decision,
    fallback_check: &'a FallbackCheck,
}

#[derive(Clone, Copy)]
enum SwitchControlFlow {
    Terminating,
    Fallthrough,
}

#[must_use]
fn switch_control_flow(destination: &ValueDestination<'_, '_>) -> SwitchControlFlow {
    match destination {
        ValueDestination::Return | ValueDestination::ReturnOrRepeat(_) => {
            SwitchControlFlow::Terminating
        }
        ValueDestination::AssignToLocal(_) => SwitchControlFlow::Fallthrough,
    }
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) fn lower_assignment_decision(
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
                } => Ok(render_value_destination(&destination, subject)),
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
                let failure = self.with_syntax_depth(2, |emitter| {
                    emitter.lower_assignment_failure(assignment, &Decision::Fail)
                })?;
                let matched = self.with_case_fields(fields, strings, |emitter, strings| {
                    emitter.lower_assignment_decision(matched, assignment, strings, output)
                })?;
                Ok(join_non_empty_lines(LinePair {
                    first: render_failure_check(FailureCheck {
                        unmatched: &unmatched,
                        failure: &failure,
                    }),
                    second: matched,
                }))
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
            } => self.without_hoisting(|emitter| {
                emitter.lower_runtime_failure(
                    RUNTIME_FAILURE_LET_ASSERT,
                    message.as_ref(),
                    *location,
                )
            }),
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

    fn with_case_fields(
        &mut self,
        fields: CaseFields,
        strings: &CaseStrings<'_>,
        lower: impl FnOnce(&mut Self, &CaseStrings<'_>) -> Result<String, CompileModuleError>,
    ) -> Result<String, CompileModuleError> {
        match fields {
            CaseFields::NoFields => lower(self, strings),
            CaseFields::Bindings(bindings) => {
                let declarations = bindings
                    .into_iter()
                    .map(|binding| {
                        let allocated =
                            self.allocate_binding(BindingTarget::CaseVariable(binding.variable_id));
                        render_binding_assignment(&allocated, &binding.value)
                    })
                    .collect::<Vec<_>>()
                    .join("\n");
                Ok(join_non_empty_lines(LinePair {
                    first: declarations,
                    second: lower(self, strings)?,
                }))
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

    pub(super) fn lower_case_decision(
        &mut self,
        decision: &Decision,
        clauses: &'module [TypedClause],
        strings: &CaseStrings<'_>,
        location: SrcSpan,
        destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        if self.syntax_depth >= MAX_SYNTAX_DEPTH && decision_adds_syntax_depth(decision) {
            let call = self.lower_top_level_outlined_function(|emitter| {
                emitter.lower_case_decision(
                    decision,
                    clauses,
                    strings,
                    location,
                    ValueDestination::Return,
                )
            })?;
            return Ok(render_value_destination(&destination, &call));
        }
        let context = CaseContext {
            clauses,
            strings,
            location,
        };
        match decision {
            Decision::Run { body } => {
                self.lower_case_body(body, clauses, strings, location, destination)
            }
            Decision::Switch {
                var,
                choices,
                fallback,
                fallback_check,
            } => self.lower_case_switch(
                CaseSwitch {
                    variable: var,
                    choices,
                    fallback,
                    fallback_check,
                },
                context,
                destination,
            ),
            Decision::Guard {
                guard,
                if_true,
                if_false,
            } => self.lower_case_guard(*guard, if_true, if_false, context, destination),
            Decision::Fail => Err(self.refuse(location, LuauRefusal::Case)),
        }
    }

    fn lower_switch_choices(
        &mut self,
        variable: &Variable,
        choices: &[(RuntimeCheck, Decision)],
        context: CaseContext<'_, 'module>,
        destination: &mut ValueDestination<'_, 'module>,
        control_flow: SwitchControlFlow,
    ) -> Result<Vec<String>, CompileModuleError> {
        let mut lines = Vec::new();
        for (index, (check, branch)) in choices.iter().enumerate() {
            let CaseCheck { condition, fields } =
                self.lower_case_check(variable, check, context.strings, context.location)?;
            let depth_delta = match control_flow {
                SwitchControlFlow::Terminating => 2,
                SwitchControlFlow::Fallthrough => index.saturating_add(2),
            };
            let branch = self.with_syntax_depth(depth_delta, |emitter| {
                emitter.with_scoped_budget(|emitter| {
                    emitter.with_case_fields(fields, context.strings, |emitter, strings| {
                        emitter.lower_case_decision(
                            branch,
                            context.clauses,
                            strings,
                            context.location,
                            reborrow_value_destination(destination),
                        )
                    })
                })
            })?;
            let keyword = match index {
                0 => "if",
                _ => "elseif",
            };
            lines.push(format!("{keyword} {condition} then"));
            lines.push(indent_lines(&branch));
        }
        Ok(lines)
    }

    fn lower_case_switch(
        &mut self,
        switch: CaseSwitch<'_>,
        context: CaseContext<'_, 'module>,
        destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        if switch.choices.is_empty() {
            let fallback_fields = self.lower_fallback_fields(
                switch.variable,
                switch.fallback_check,
                context.strings,
                context.location,
            )?;
            return self.with_scoped_budget(|emitter| {
                emitter.with_case_fields(fallback_fields, context.strings, |emitter, strings| {
                    emitter.lower_case_decision(
                        switch.fallback,
                        context.clauses,
                        strings,
                        context.location,
                        destination,
                    )
                })
            });
        }
        match switch_control_flow(&destination) {
            SwitchControlFlow::Terminating => {
                self.lower_terminating_switch(switch, context, destination)
            }
            SwitchControlFlow::Fallthrough => {
                self.lower_fallthrough_switch(switch, context, destination)
            }
        }
    }

    fn lower_terminating_switch(
        &mut self,
        switch: CaseSwitch<'_>,
        context: CaseContext<'_, 'module>,
        mut destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        let mut lines = Vec::new();
        for chunk in switch.choices.chunks(MAX_INLINE_SWITCH_CHOICES) {
            lines.extend(self.lower_switch_choices(
                switch.variable,
                chunk,
                context,
                &mut destination,
                SwitchControlFlow::Terminating,
            )?);
            lines.push("end".to_owned());
        }
        let fallback_fields = self.lower_fallback_fields(
            switch.variable,
            switch.fallback_check,
            context.strings,
            context.location,
        )?;
        let fallback = self.with_scoped_budget(|emitter| {
            emitter.with_case_fields(fallback_fields, context.strings, |emitter, strings| {
                emitter.lower_case_decision(
                    switch.fallback,
                    context.clauses,
                    strings,
                    context.location,
                    destination,
                )
            })
        })?;
        lines.push(fallback);
        Ok(lines.join("\n"))
    }

    fn lower_fallthrough_switch(
        &mut self,
        switch: CaseSwitch<'_>,
        context: CaseContext<'_, 'module>,
        mut destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        if let Some((head_choices, tail_choices)) =
            switch.choices.split_at_checked(MAX_INLINE_SWITCH_CHOICES)
            && !tail_choices.is_empty()
        {
            let mut lines = self.lower_switch_choices(
                switch.variable,
                head_choices,
                context,
                &mut destination,
                SwitchControlFlow::Fallthrough,
            )?;
            let tail_switch = CaseSwitch {
                variable: switch.variable,
                choices: tail_choices,
                fallback: switch.fallback,
                fallback_check: switch.fallback_check,
            };
            let tail_call = self.lower_top_level_outlined_function(|emitter| {
                emitter.lower_case_switch(tail_switch, context, ValueDestination::Return)
            })?;
            lines.push("else".to_owned());
            lines.push(indent_lines(&render_value_destination(
                &destination,
                &tail_call,
            )));
            lines.push("end".to_owned());
            return Ok(lines.join("\n"));
        }
        let mut lines = self.lower_switch_choices(
            switch.variable,
            switch.choices,
            context,
            &mut destination,
            SwitchControlFlow::Fallthrough,
        )?;
        let fallback_fields = self.lower_fallback_fields(
            switch.variable,
            switch.fallback_check,
            context.strings,
            context.location,
        )?;
        let fallback_depth = switch.choices.len().saturating_add(1);
        let fallback = self.with_syntax_depth(fallback_depth, |emitter| {
            emitter.with_scoped_budget(|emitter| {
                emitter.with_case_fields(fallback_fields, context.strings, |emitter, strings| {
                    emitter.lower_case_decision(
                        switch.fallback,
                        context.clauses,
                        strings,
                        context.location,
                        destination,
                    )
                })
            })
        })?;
        lines.push("else".to_owned());
        lines.push(indent_lines(&fallback));
        lines.push("end".to_owned());
        Ok(lines.join("\n"))
    }

    fn lower_case_guard(
        &mut self,
        guard_index: usize,
        if_true: &Body,
        if_false: &Decision,
        context: CaseContext<'_, 'module>,
        mut destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        let clause = self.case_clause(context.clauses, guard_index, context.location)?;
        let guard = clause.guard.as_ref().ok_or_else(|| {
            self.refuse(
                clause.location(),
                LuauRefusal::MissingCaseGuard { index: guard_index },
            )
        })?;
        let condition = self.with_syntax_depth(2, |emitter| {
            emitter.lower_guard(guard, if_true, context.strings)
        })?;
        let matched = self.with_syntax_depth(2, |emitter| {
            emitter.with_scoped_budget(|emitter| {
                emitter.lower_case_body(
                    if_true,
                    context.clauses,
                    context.strings,
                    context.location,
                    reborrow_value_destination(&mut destination),
                )
            })
        })?;
        let remaining = self.with_syntax_depth(2, |emitter| {
            emitter.with_scoped_budget(|emitter| {
                emitter.lower_case_decision(
                    if_false,
                    context.clauses,
                    context.strings,
                    context.location,
                    destination,
                )
            })
        })?;
        Ok(format!(
            "if {condition} then\n{}\nelse\n{}\nend",
            indent_lines(&matched),
            indent_lines(&remaining),
        ))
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
        match choose_case_lowering(CaseLoweringContext {
            budget: self.frame_budget(),
            demand,
            syntax_depth: self.syntax_depth,
            outlining,
        }) {
            CaseLoweringForm::OutlinedFrame => {
                let call = self.lower_top_level_outlined_function(|emitter| {
                    emitter.lower_inline_case_body(body, clause, strings, ValueDestination::Return)
                })?;
                Ok(render_value_destination(&destination, &call))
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
        Ok(join_non_empty_lines(LinePair {
            first: bindings,
            second: branch,
        }))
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
            .any(|(_, value)| case_binding_needs_slice(strings, value))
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
            if case_binding_needs_slice(strings, value) && unread.contains(name) {
                continue;
            }
            let value = self.lower_pattern_value(value, strings, location)?;
            pairs.push((name.as_str(), value));
        }
        if has_bit_array_slice && pairs.len() > 1 {
            if self.active_frame_locals().saturating_add(pairs.len()) <= SAFE_LOCAL_CEILING {
                // Evaluate all slice expressions before any binding shadows an outer size variable.
                let names = pairs
                    .iter()
                    .map(|(name, _)| self.allocate_direct_user_local(name))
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
                .map(|(name, value)| {
                    let allocated = self.allocate_spilled_binding(BindingTarget::UserLocal(name));
                    render_binding_assignment(&allocated, &value)
                })
                .collect::<Vec<_>>();
            return Ok(lines.join("\n"));
        }
        let lines = pairs
            .into_iter()
            .map(|(name, value)| {
                let allocated = self.allocate_binding(BindingTarget::UserLocal(name));
                render_binding_assignment(&allocated, &value)
            })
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
            BoundValue::Variable(variable) => Ok(case_string(strings, variable).value(self)),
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
            BoundValue::StringSlice { subject, prefix } => Ok(case_string(strings, subject)
                .suffix(convert_string_escape_chars(prefix).len())
                .value(self)),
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
                Ok(CaseFields::NoFields)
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
        let subject = case_string(strings, variable).value(self);
        let equals = |literal: &str| {
            Ok(CaseCheck {
                condition: render_case_equality(CaseEquality {
                    subject: &subject,
                    literal,
                }),
                fields: CaseFields::NoFields,
            })
        };
        match check {
            RuntimeCheck::EmptyList => Ok(CaseCheck {
                condition: format!("({subject}.{LIST_REST} == nil)"),
                fields: CaseFields::NoFields,
            }),
            RuntimeCheck::NonEmptyList { first, rest } => Ok(CaseCheck {
                condition: format!("({subject}.{LIST_REST} ~= nil)"),
                fields: CaseFields::Bindings(vec![
                    CaseFieldBinding {
                        variable_id: first.id,
                        value: format!("{subject}.{LIST_FIRST}"),
                    },
                    CaseFieldBinding {
                        variable_id: rest.id,
                        value: format!("{subject}.{LIST_REST}"),
                    },
                ]),
            }),
            RuntimeCheck::Variant {
                match_,
                labels,
                fields,
                ..
            } => {
                if let Some(variant) = native_case_variant(variable, match_) {
                    return equals(native_variant_literal(variant));
                }
                let field_keys = variant_field_keys(
                    (0..fields.len()).map(|index| labels.get(&index).map(EcoString::as_str)),
                );
                Ok(CaseCheck {
                    condition: render_variant_name_check(&subject, variant_match_name(match_)),
                    fields: variant_fields(&subject, fields, &field_keys),
                })
            }
            RuntimeCheck::Int { int_value } => equals(
                &lower_integer_literal(int_value, &int_value.to_string())
                    .map_err(|reason| self.refuse(location, reason))?,
            ),
            RuntimeCheck::Float { float_value } => {
                equals(&render_float_literal(float_value.value()))
            }
            RuntimeCheck::String { value } => Ok(self.lower_string_check(variable, value, strings)),
            RuntimeCheck::StringPrefix { prefix, rest } => {
                Ok(self.lower_string_prefix_check(variable, prefix, rest, strings))
            }
            RuntimeCheck::Tuple { elements, .. } => Ok(CaseCheck {
                condition: "true".to_owned(),
                fields: positional_fields(&subject, elements),
            }),
            RuntimeCheck::BitArray { test } => Ok(CaseCheck {
                condition: self.lower_bit_array_check(variable, test, strings, location)?,
                fields: CaseFields::NoFields,
            }),
        }
    }

    fn lower_string_check(
        &self,
        variable: &Variable,
        raw_value: &EcoString,
        strings: &CaseStrings<'_>,
    ) -> CaseCheck {
        let value = convert_string_escape_chars(raw_value);
        let string = case_string(strings, variable);
        if string.start() == 1 {
            let subject = string.value(self);
            let quoted = quote_string(&value);
            return CaseCheck {
                condition: render_case_equality(CaseEquality {
                    subject: &subject,
                    literal: &quoted,
                }),
                fields: CaseFields::NoFields,
            };
        }
        let subject = self.lookup_case_var(string.variable_id());
        let start = string.start();
        let end = start.saturating_sub(1).saturating_add(value.len());
        let condition = match value.as_bytes() {
            [] => format!("#{subject} == {end}"),
            [byte] => format!("#{subject} == {end} and string.byte({subject}, {start}) == {byte}"),
            [_, _, ..] => {
                let quoted = quote_string(&value);
                format!("#{subject} == {end} and string.sub({subject}, {start}) == {quoted}")
            }
        };
        CaseCheck {
            condition,
            fields: CaseFields::NoFields,
        }
    }

    fn lower_string_prefix_check(
        &self,
        variable: &Variable,
        raw_prefix: &EcoString,
        rest: &Variable,
        strings: &CaseStrings<'_>,
    ) -> CaseCheck {
        let prefix = convert_string_escape_chars(raw_prefix);
        let string = case_string(strings, variable);
        let subject = self.lookup_case_var(string.variable_id());
        let start = string.start();
        let condition = match prefix.as_bytes() {
            [] => "true".to_owned(),
            [byte] => format!("string.byte({subject}, {start}) == {byte}"),
            [_, _, ..] => {
                let end = start.saturating_sub(1).saturating_add(prefix.len());
                let quoted_prefix = quote_string(&prefix);
                format!("string.sub({subject}, {start}, {end}) == {quoted_prefix}")
            }
        };
        CaseCheck {
            condition,
            fields: CaseFields::StringSuffix {
                id: rest.id,
                string: string.suffix(prefix.len()),
            },
        }
    }
}

fn render_case_equality(comparison: CaseEquality<'_>) -> String {
    format!("{} == {}", comparison.subject, comparison.literal)
}

fn variant_fields(
    subject: &str,
    fields: &[Variable],
    field_keys: &[VariantFieldKey<'_>],
) -> CaseFields {
    if fields.is_empty() {
        return CaseFields::NoFields;
    }
    let bindings = fields
        .iter()
        .zip(field_keys)
        .map(|(variable, key)| CaseFieldBinding {
            variable_id: variable.id,
            value: render_variant_field_access(subject, *key),
        })
        .collect();
    CaseFields::Bindings(bindings)
}

fn positional_fields(subject: &str, fields: &[Variable]) -> CaseFields {
    if fields.is_empty() {
        return CaseFields::NoFields;
    }
    let bindings = fields
        .iter()
        .zip(0..)
        .map(|(variable, index)| CaseFieldBinding {
            variable_id: variable.id,
            value: render_positional_field(subject, index),
        })
        .collect();
    CaseFields::Bindings(bindings)
}
