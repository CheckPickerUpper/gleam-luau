use gleam_core::ast::{
    AssignmentKind, CallArg, Pattern, PipelineAssignmentKind, Statement, TypedAssert,
    TypedAssignment, TypedExpr, TypedPipelineAssignment, TypedStatement,
};
use src_span::SrcSpan;

use super::{
    ModuleEmitter, indent_lines, local_name,
    lower_diagnostics::{RuntimeFailure, render_failure_check},
    register_budget::FrameRegisterBudget,
};
use crate::{CompileModuleError, LuauRefusal};

pub(super) const CASE_RESULT_LOCAL: &str = "gleam_case_result";

pub(super) struct SelfTailLoop<'module> {
    target: &'module str,
    argument_slots: String,
    used: bool,
}

impl<'module> SelfTailLoop<'module> {
    pub(super) fn new(target: &'module str, arity: usize) -> Self {
        Self {
            target,
            argument_slots: (0..arity)
                .map(|index| format!("gleam_next_{index}"))
                .collect::<Vec<_>>()
                .join(", "),
            used: false,
        }
    }

    pub(super) fn target(&self) -> &'module str {
        self.target
    }

    fn repeat(&mut self, arguments: &str) -> String {
        self.used = true;
        if self.argument_slots.is_empty() {
            return "continue".to_owned();
        }
        // Luau evaluates the right-hand side before overwriting any loop slot.
        format!("{} = {arguments}", self.argument_slots)
    }

    pub(super) fn finish(self, parameters: &str, body: String) -> String {
        if !self.used {
            return body;
        }
        if self.argument_slots.is_empty() {
            return format!("while true do\n{}\nend", indent_lines(&body));
        }

        let slots = self.argument_slots;
        // Each iteration gets fresh locals so escaping closures keep the values they captured.
        let iteration = indent_lines(&format!("local {parameters} = {slots}\n{body}"));
        format!("local {slots} = {parameters}\nwhile true do\n{iteration}\nend")
    }
}

pub(super) enum ValueDestination<'scope, 'module> {
    Return,
    ReturnOrRepeat(&'scope mut SelfTailLoop<'module>),
    AssignToLocal(&'scope str),
}

impl<'module> ValueDestination<'_, 'module> {
    pub(super) fn reborrow(&mut self) -> ValueDestination<'_, 'module> {
        match self {
            Self::Return => ValueDestination::Return,
            Self::ReturnOrRepeat(tail_loop) => ValueDestination::ReturnOrRepeat(tail_loop),
            Self::AssignToLocal(name) => ValueDestination::AssignToLocal(name),
        }
    }

    pub(super) fn render(&self, value: &str) -> String {
        match self {
            Self::Return | Self::ReturnOrRepeat(_) => format!("return {value}"),
            Self::AssignToLocal(name) => format!("{name} = {value}"),
        }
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
        let enclosing_scope = std::mem::take(&mut self.uses_case_result_local);
        let enclosing_budget = self.register_budget.snapshot();
        self.register_budget = FrameRegisterBudget::new();
        self.register_budget.reserve_locals(initial_locals);
        let body = lower_body(self);
        self.register_budget.restore(enclosing_budget);
        let uses_case_result = std::mem::replace(&mut self.uses_case_result_local, enclosing_scope);
        let body = body?;
        if uses_case_result {
            return Ok(format!("local {CASE_RESULT_LOCAL}\n{body}"));
        }
        Ok(body)
    }

    pub(super) fn active_frame_locals(&self) -> usize {
        self.register_budget
            .active_locals()
            .saturating_add(usize::from(self.uses_case_result_local))
    }

    pub(super) fn with_scoped_budget<Value>(
        &mut self,
        lower: impl FnOnce(&mut Self) -> Result<Value, CompileModuleError>,
    ) -> Result<Value, CompileModuleError> {
        let saved = self.register_budget.snapshot();
        let result = lower(self);
        self.register_budget.restore(saved);
        result
    }

    pub(super) fn lower_statements(
        &mut self,
        statements: &'module [TypedStatement],
        location: SrcSpan,
        destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        let Some((last, preceding)) = statements.split_last() else {
            return Err(self.refuse(location, LuauRefusal::EmptyFunction));
        };
        let mut lines = Vec::with_capacity(statements.len());
        for statement in preceding {
            let line = match statement_value(statement) {
                StatementValue::Expression(expression) => {
                    self.lower_discarded_expression(expression)?
                }
                StatementValue::Binding { name, value } => {
                    self.lower_local_binding(&local_name(name), value)?
                }
                StatementValue::Destructuring(assignment)
                | StatementValue::AssertPattern(assignment) => {
                    self.lower_pattern_assignment(assignment, None)?
                }
                StatementValue::Assert(assertion) => self.lower_assert(assertion)?,
            };
            lines.push(line);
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
                format!("{check}\n{}", destination.render("nil"))
            }
        };
        lines.push(last);
        Ok(lines.join("\n"))
    }

    fn lower_discarded_expression(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        if let Some(statement) = self.try_lower_intrinsic_statement(expression)? {
            return Ok(statement);
        }
        let value = self.lower_expression(expression)?;
        Ok(format!("do local _ = {value} end"))
    }

    fn lower_scoped_assign_to_local(
        &mut self,
        slot: &str,
        expression: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        let body = self.with_scoped_budget(|emitter| {
            emitter.lower_value_statement(expression, ValueDestination::AssignToLocal(slot))
        })?;
        Ok(format!("do\n{}\nend", indent_lines(&body)))
    }

    pub(super) fn lower_local_binding(
        &mut self,
        name: &str,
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
            return self.lower_case_binding(name, subjects, clauses, compiled_case, *location);
        }

        let value = self.lower_expression(initializer)?;
        self.register_budget.reserve_locals(1);
        Ok(format!("local {name} = {value}"))
    }

    fn lower_assert(
        &mut self,
        assertion: &'module TypedAssert,
    ) -> Result<String, CompileModuleError> {
        let failure = self.lower_runtime_failure(
            RuntimeFailure::Assert,
            assertion.message.as_ref(),
            assertion.location,
        )?;
        if matches!(
            assertion.value,
            TypedExpr::Case { .. } | TypedExpr::Block { .. } | TypedExpr::Pipeline { .. }
        ) {
            let assigned = self.with_scoped_budget(|emitter| {
                emitter.register_budget.reserve_locals(1);
                emitter.lower_scoped_assign_to_local("gleam_assert_condition", &assertion.value)
            })?;
            let check = render_failure_check("not gleam_assert_condition", &failure);
            return Ok(format!(
                "do\n{}\nend",
                indent_lines(&format!(
                    "local gleam_assert_condition\n{assigned}\n{check}"
                )),
            ));
        }
        let condition = self.lower_expression(&assertion.value)?;
        Ok(render_failure_check(
            &format!("not ({condition})"),
            &failure,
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
                if function == tail_loop.target =>
            {
                let arguments = self.lower_call_arguments(arguments)?;
                return Ok(tail_loop.repeat(&arguments));
            }
            (
                ValueDestination::Return
                | ValueDestination::ReturnOrRepeat(_)
                | ValueDestination::AssignToLocal(_),
                Some(_) | None,
            ) => {}
        }

        if let Some(statement) = self.try_lower_intrinsic_nil_statement(expression, &destination)? {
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
            | TypedExpr::RecordUpdate { .. }
            | TypedExpr::NegateBool { .. }
            | TypedExpr::NegateInt { .. }
            | TypedExpr::Invalid { .. } => self
                .lower_expression(expression)
                .map(|value| destination.render(&value)),
        }
    }

    fn lower_pipeline(
        &mut self,
        first_value: &'module TypedPipelineAssignment,
        assignments: &'module [(TypedPipelineAssignment, PipelineAssignmentKind)],
        finally: &'module TypedExpr,
        destination: ValueDestination<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        let mut lines = Vec::with_capacity(assignments.len() + 2);
        let mut previous = local_name(&first_value.name);
        lines.push(self.lower_local_binding(&previous, &first_value.value)?);
        for (assignment, _) in assignments {
            let name = local_name(&assignment.name);
            let line = match self.lower_pipeline_echo(&assignment.value, &previous)? {
                Some(echo) => {
                    self.register_budget.reserve_locals(1);
                    format!("local {name} = {echo}")
                }
                None => self.lower_local_binding(&name, &assignment.value)?,
            };
            lines.push(line);
            previous = name;
        }
        let last = match self.lower_pipeline_echo(finally, &previous)? {
            Some(echo) => destination.render(&echo),
            None => self.lower_value_statement(finally, destination)?,
        };
        lines.push(last);
        Ok(lines.join("\n"))
    }

    fn lower_pipeline_echo(
        &mut self,
        stage: &'module TypedExpr,
        previous: &str,
    ) -> Result<Option<String>, CompileModuleError> {
        if let TypedExpr::Echo {
            expression: None,
            message,
            type_,
            location,
        } = stage
        {
            return self
                .lower_echo(previous, message.as_deref(), type_.clone(), *location)
                .map(Some);
        }
        Ok(None)
    }
}

fn self_tail_call<'module>(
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
