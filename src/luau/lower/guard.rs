use gleam_core::{
    ast::{BinOp, ClauseGuard, TypedClauseGuard, TypedConstant},
    exhaustiveness::Body,
};

use super::{
    ModuleEmitter,
    case::CaseStrings,
    constant::ConstantValue,
    expression::{RenderedOperands, classify_binary_operator},
    register_budget::{
        MAX_INLINE_EXPR_REGISTERS, MAX_INLINE_GUARD_DEPTH, estimate_guard_inline_cost,
    },
};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{
        module_model::{MAX_SYNTAX_DEPTH, MemberKind, MemberReference},
        syntax::{indent_lines, render_positional_field},
        variant_representation::render_variant_field_access,
    },
    variant_layout::VariantFieldKey,
};

const MAX_GUARD_SPILL_REGISTERS: usize = 140;
const MAX_GUARD_IF_DEPTH: usize = 16;

#[derive(Clone, Copy)]
struct GuardBindings<'a> {
    body: &'a Body,
    strings: &'a CaseStrings<'a>,
}

#[derive(Clone, Copy)]
struct GuardSpillBudget {
    depth: usize,
    live_registers: usize,
}

impl GuardSpillBudget {
    const ROOT: Self = Self {
        depth: 0,
        live_registers: 0,
    };

    const fn child(self, extra_registers: usize) -> Self {
        Self {
            depth: self.depth.saturating_add(1),
            live_registers: self.live_registers.saturating_add(extra_registers),
        }
    }
}

struct GuardSpillState {
    next_slot: usize,
    block_depth: usize,
    statements: Vec<String>,
}

impl GuardSpillState {
    fn allocate_slot(&mut self) -> String {
        self.next_slot = self.next_slot.saturating_add(1);
        format!("gleam_guard[{}]", self.next_slot)
    }
}

#[derive(Clone, Copy)]
enum LogicalGuardOp {
    And,
    Or,
}

const fn logical_guard_ops_match(first: LogicalGuardOp, second: LogicalGuardOp) -> bool {
    match (first, second) {
        (LogicalGuardOp::And, LogicalGuardOp::And) | (LogicalGuardOp::Or, LogicalGuardOp::Or) => {
            true
        }
        (LogicalGuardOp::And, LogicalGuardOp::Or) | (LogicalGuardOp::Or, LogicalGuardOp::And) => {
            false
        }
    }
}

const fn logical_guard_op_token(operator: LogicalGuardOp) -> &'static str {
    match operator {
        LogicalGuardOp::And => "and",
        LogicalGuardOp::Or => "or",
    }
}

const fn logical_guard_op(operator: BinOp) -> Option<LogicalGuardOp> {
    match operator {
        BinOp::And => Some(LogicalGuardOp::And),
        BinOp::Or => Some(LogicalGuardOp::Or),
        BinOp::LtInt
        | BinOp::LtEqInt
        | BinOp::LtFloat
        | BinOp::LtEqFloat
        | BinOp::Eq
        | BinOp::NotEq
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
        | BinOp::DivInt
        | BinOp::DivFloat
        | BinOp::RemainderInt
        | BinOp::Concatenate => None,
    }
}

const fn is_breakable_guard(guard: &TypedClauseGuard) -> bool {
    match guard {
        ClauseGuard::BinaryOperator { .. }
        | ClauseGuard::Not { .. }
        | ClauseGuard::TupleIndex { .. }
        | ClauseGuard::FieldAccess { .. } => true,
        ClauseGuard::Block { .. }
        | ClauseGuard::Var { .. }
        | ClauseGuard::ModuleSelect { .. }
        | ClauseGuard::Constant(_)
        | ClauseGuard::Invalid { .. } => false,
    }
}

const fn immediate_guard_registers(guard: &TypedClauseGuard) -> usize {
    match guard {
        ClauseGuard::BinaryOperator { operator, .. } => match operator {
            BinOp::DivInt | BinOp::DivFloat | BinOp::RemainderInt | BinOp::Eq | BinOp::NotEq => 4,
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
            | BinOp::Concatenate => 3,
        },
        ClauseGuard::Not { .. }
        | ClauseGuard::TupleIndex { .. }
        | ClauseGuard::FieldAccess { .. } => 2,
        ClauseGuard::Block { .. }
        | ClauseGuard::Var { .. }
        | ClauseGuard::ModuleSelect { .. }
        | ClauseGuard::Constant(_)
        | ClauseGuard::Invalid { .. } => 0,
    }
}

const fn should_spill_guard(guard: &TypedClauseGuard, budget: GuardSpillBudget) -> bool {
    if !is_breakable_guard(guard) {
        return false;
    }
    if budget.depth >= MAX_INLINE_GUARD_DEPTH {
        return true;
    }
    let immediate = immediate_guard_registers(guard);
    budget.depth > 0 && budget.live_registers.saturating_add(immediate) > MAX_GUARD_SPILL_REGISTERS
}

fn collect_logical_chain<'module>(
    op: LogicalGuardOp,
    guard: &'module TypedClauseGuard,
    operands: &mut Vec<&'module TypedClauseGuard>,
) {
    match guard {
        ClauseGuard::Block { value, .. } => collect_logical_chain(op, value, operands),
        ClauseGuard::BinaryOperator {
            operator,
            left,
            right,
            ..
        } => match logical_guard_op(*operator) {
            Some(inner_op) if logical_guard_ops_match(op, inner_op) => {
                collect_logical_chain(op, left, operands);
                collect_logical_chain(op, right, operands);
            }
            Some(_) | None => operands.push(guard),
        },
        ClauseGuard::Not { .. }
        | ClauseGuard::TupleIndex { .. }
        | ClauseGuard::FieldAccess { .. }
        | ClauseGuard::Var { .. }
        | ClauseGuard::ModuleSelect { .. }
        | ClauseGuard::Constant(_)
        | ClauseGuard::Invalid { .. } => operands.push(guard),
    }
}

fn render_outlined_guard_body(statements: &[String], final_value: &str) -> String {
    if statements.is_empty() {
        return format!("return {final_value}");
    }
    let mut body = String::from("local gleam_guard = {}\n");
    for statement in statements {
        body.push_str(statement);
        body.push('\n');
    }
    body.push_str("return ");
    body.push_str(final_value);
    body
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) fn lower_guard(
        &mut self,
        guard: &'module TypedClauseGuard,
        body: &Body,
        strings: &CaseStrings<'_>,
    ) -> Result<String, CompileModuleError> {
        let bindings = GuardBindings { body, strings };
        let cost = estimate_guard_inline_cost(guard);
        let inline_registers = self.active_frame_locals().saturating_add(cost.registers);
        if self.syntax_depth < MAX_SYNTAX_DEPTH
            && cost.depth < MAX_INLINE_GUARD_DEPTH
            && inline_registers <= MAX_INLINE_EXPR_REGISTERS
        {
            return self.lower_guard_inline(guard, bindings);
        }
        self.lower_outlined_guard(guard, bindings)
    }

    fn lower_guard_inline(
        &mut self,
        guard: &'module TypedClauseGuard,
        bindings: GuardBindings<'_>,
    ) -> Result<String, CompileModuleError> {
        let location = guard.location();
        match guard {
            ClauseGuard::Block { value, .. } => self.lower_guard_inline(value, bindings),
            ClauseGuard::BinaryOperator {
                operator,
                left,
                right,
                ..
            } => {
                let operator = classify_binary_operator(*operator, || left.type_());
                let left = self.lower_guard_inline(left, bindings)?;
                let right = self.lower_guard_inline(right, bindings)?;
                Ok(self.render_binary_operator(
                    operator,
                    RenderedOperands {
                        left: &left,
                        right: &right,
                    },
                ))
            }
            ClauseGuard::Not { expression, .. } => {
                let expression = self.lower_guard_inline(expression, bindings)?;
                Ok(format!("(not {expression})"))
            }
            ClauseGuard::Var { name, .. } => self.lower_guard_var(name, bindings, location),
            ClauseGuard::TupleIndex { tuple, index, .. } => {
                let value = self.lower_guard_inline(tuple, bindings)?;
                Ok(render_positional_field(&value, *index))
            }
            ClauseGuard::FieldAccess {
                container, label, ..
            } => {
                let value = self.lower_guard_inline(container, bindings)?;
                Ok(render_variant_field_access(
                    &value,
                    VariantFieldKey::Labelled { label },
                ))
            }
            ClauseGuard::ModuleSelect {
                module_name, label, ..
            } => Ok(self.member_reference(MemberReference {
                module: module_name,
                name: label,
                kind: MemberKind::Constant,
            })),
            ClauseGuard::Constant(literal) => self.lower_guard_constant(literal),
            ClauseGuard::Invalid { .. } => Err(self.refuse(location, LuauRefusal::InvalidGuard)),
        }
    }

    fn lower_outlined_guard(
        &mut self,
        guard: &'module TypedClauseGuard,
        bindings: GuardBindings<'_>,
    ) -> Result<String, CompileModuleError> {
        self.lower_top_level_outlined_function(|emitter| {
            let mut state = GuardSpillState {
                next_slot: 0,
                block_depth: 0,
                statements: Vec::new(),
            };
            let final_value =
                emitter.lower_guard_spilled(guard, bindings, GuardSpillBudget::ROOT, &mut state)?;
            Ok(render_outlined_guard_body(&state.statements, &final_value))
        })
    }

    fn lower_guard_spilled(
        &mut self,
        guard: &'module TypedClauseGuard,
        bindings: GuardBindings<'_>,
        budget: GuardSpillBudget,
        state: &mut GuardSpillState,
    ) -> Result<String, CompileModuleError> {
        if let ClauseGuard::BinaryOperator { operator, .. } = guard
            && let Some(op) = logical_guard_op(*operator)
        {
            return self.lower_logical_guard_chain(op, guard, bindings, budget, state);
        }
        if should_spill_guard(guard, budget) {
            return self.spill_guard(guard, bindings, state);
        }
        let location = guard.location();
        match guard {
            ClauseGuard::Block { value, .. } => {
                self.lower_guard_spilled(value, bindings, budget, state)
            }
            ClauseGuard::BinaryOperator {
                operator,
                left,
                right,
                ..
            } => {
                let next_budget = budget.child(immediate_guard_registers(guard));
                let luau_operator = classify_binary_operator(*operator, || left.type_());
                let left_value = self.lower_guard_spilled(left, bindings, next_budget, state)?;
                let right_value = self.lower_guard_spilled(right, bindings, next_budget, state)?;
                Ok(self.render_binary_operator(
                    luau_operator,
                    RenderedOperands {
                        left: &left_value,
                        right: &right_value,
                    },
                ))
            }
            ClauseGuard::Not { expression, .. } => {
                let next_budget = budget.child(immediate_guard_registers(guard));
                let expression =
                    self.lower_guard_spilled(expression, bindings, next_budget, state)?;
                Ok(format!("(not {expression})"))
            }
            ClauseGuard::Var { name, .. } => self.lower_guard_var(name, bindings, location),
            ClauseGuard::TupleIndex { tuple, index, .. } => {
                let next_budget = budget.child(immediate_guard_registers(guard));
                let value = self.lower_guard_spilled(tuple, bindings, next_budget, state)?;
                Ok(render_positional_field(&value, *index))
            }
            ClauseGuard::FieldAccess {
                container, label, ..
            } => {
                let next_budget = budget.child(immediate_guard_registers(guard));
                let value = self.lower_guard_spilled(container, bindings, next_budget, state)?;
                Ok(render_variant_field_access(
                    &value,
                    VariantFieldKey::Labelled { label },
                ))
            }
            ClauseGuard::ModuleSelect {
                module_name, label, ..
            } => Ok(self.member_reference(MemberReference {
                module: module_name,
                name: label,
                kind: MemberKind::Constant,
            })),
            ClauseGuard::Constant(literal) => self.lower_guard_constant(literal),
            ClauseGuard::Invalid { .. } => Err(self.refuse(location, LuauRefusal::InvalidGuard)),
        }
    }

    fn spill_guard(
        &mut self,
        guard: &'module TypedClauseGuard,
        bindings: GuardBindings<'_>,
        state: &mut GuardSpillState,
    ) -> Result<String, CompileModuleError> {
        let lowered = self.lower_guard_spilled(guard, bindings, GuardSpillBudget::ROOT, state)?;
        let slot = state.allocate_slot();
        state.statements.push(format!("{slot} = {lowered}"));
        Ok(slot)
    }

    fn lower_logical_guard_chain(
        &mut self,
        op: LogicalGuardOp,
        guard: &'module TypedClauseGuard,
        bindings: GuardBindings<'_>,
        budget: GuardSpillBudget,
        state: &mut GuardSpillState,
    ) -> Result<String, CompileModuleError> {
        let mut operands = Vec::new();
        collect_logical_chain(op, guard, &mut operands);
        if let [first, second] = operands.as_slice()
            && state.block_depth < MAX_GUARD_IF_DEPTH
            && !should_spill_guard(guard, budget)
        {
            let next_budget = budget.child(immediate_guard_registers(guard));
            let left_value = self.lower_guard_spilled(first, bindings, next_budget, state)?;
            let saved_statements = std::mem::take(&mut state.statements);
            state.block_depth = state.block_depth.saturating_add(1);
            let right_result = self.lower_guard_spilled(second, bindings, next_budget, state);
            state.block_depth = state.block_depth.saturating_sub(1);
            let mut right_statements = std::mem::replace(&mut state.statements, saved_statements);
            let right_value = right_result?;
            if right_statements.is_empty() {
                return Ok(format!(
                    "({left_value} {} {right_value})",
                    logical_guard_op_token(op),
                ));
            }
            let slot = state.allocate_slot();
            right_statements.push(format!("{slot} = {right_value}"));
            let right_block = indent_lines(&right_statements.join("\n"));
            let (default_value, condition) = match op {
                LogicalGuardOp::And => ("false", left_value),
                LogicalGuardOp::Or => ("true", format!("not ({left_value})")),
            };
            let init = format!("{slot} = {default_value}");
            let body = format!("{init}\nif {condition} then\n{right_block}\nend");
            state.statements.push(body);
            return Ok(slot);
        }
        if state.block_depth >= MAX_GUARD_IF_DEPTH {
            return self.lower_outlined_guard(guard, bindings);
        }
        let Some((first, rest)) = operands.split_first() else {
            return Err(self.refuse(
                guard.location(),
                LuauRefusal::UnexpectedOperandCount {
                    expected: 1,
                    actual: operands.len(),
                },
            ));
        };
        let slot = state.allocate_slot();
        let first_value =
            self.lower_guard_spilled(first, bindings, GuardSpillBudget::ROOT, state)?;
        state.statements.push(format!("{slot} = {first_value}"));
        for &operand in rest {
            let saved_statements = std::mem::take(&mut state.statements);
            state.block_depth = state.block_depth.saturating_add(1);
            let value_result =
                self.lower_guard_spilled(operand, bindings, GuardSpillBudget::ROOT, state);
            state.block_depth = state.block_depth.saturating_sub(1);
            let mut step_statements = std::mem::replace(&mut state.statements, saved_statements);
            let value = value_result?;
            step_statements.push(format!("{slot} = {value}"));
            let condition = match op {
                LogicalGuardOp::And => slot.clone(),
                LogicalGuardOp::Or => format!("not {slot}"),
            };
            let branch = indent_lines(&step_statements.join("\n"));
            let statement = format!("if {condition} then\n{branch}\nend");
            state.statements.push(statement);
        }
        Ok(slot)
    }

    fn lower_guard_var(
        &mut self,
        name: &str,
        bindings: GuardBindings<'_>,
        location: src_span::SrcSpan,
    ) -> Result<String, CompileModuleError> {
        // Read the matched value directly so the branch's binding cannot shadow the fallback.
        if let Some((_, value)) = bindings
            .body
            .bindings
            .iter()
            .find(|(binding, _)| binding == name)
        {
            return self.lower_pattern_value(value, bindings.strings, location);
        }
        Ok(self.lookup_local(name))
    }

    fn lower_guard_constant(
        &mut self,
        constant: &'module TypedConstant,
    ) -> Result<String, CompileModuleError> {
        match self.lower_constant(constant)? {
            ConstantValue::Inline(source) => Ok(source),
            ConstantValue::Initializer(source) => Ok(self.intern_chunk_constant(source)),
        }
    }
}
