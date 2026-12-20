use std::{
    borrow::Cow,
    collections::{BTreeMap, BTreeSet, btree_map::Entry},
};

use ecow::EcoString;
use gleam_core::{
    ast::{TypedArg, TypedExpr},
    type_::{ValueConstructorVariant, error::VariableDeclaration},
};

use super::{
    ModuleEmitter,
    register_budget::{
        BudgetSnapshot, FrameRegisterBudget, SAFE_LOCAL_CEILING, SAFE_REGISTER_CEILING,
    },
    statements::HoistingScope,
    tail_loop::TailParameterSlot,
};
use crate::{
    CompileModuleError,
    luau::{
        module_model::outlined_function_slot,
        syntax::{
            FunctionLiteral, LuauCall, local_name, render_function_literal,
            render_single_value_call,
        },
    },
};

pub(super) const CASE_RESULT_LOCAL: &str = "gleam_case_result";
const MAX_DIRECT_CAPTURE_PARAMS: usize = 80;

#[derive(Clone)]
struct BindingEntry {
    value: BindingValue,
    outline_generation: usize,
}

#[derive(Clone)]
enum BindingValue {
    Expression(String),
    TailParameter(TailParameterSlot),
}

fn binding_expression(value: &BindingValue) -> Cow<'_, str> {
    match value {
        BindingValue::Expression(expression) => Cow::Borrowed(expression),
        BindingValue::TailParameter(slot) => Cow::Owned(slot.name()),
    }
}

#[derive(Clone)]
pub(super) struct FrameBindings {
    local_bindings: BTreeMap<EcoString, BindingEntry>,
    case_bindings: BTreeMap<usize, BindingEntry>,
}

enum CapturePacking {
    DirectParams,
    EnvTable { param_name: String },
}

pub(super) struct CaptureFrame {
    generation: usize,
    packing: CapturePacking,
    captured_roots: Vec<String>,
    root_slots: BTreeMap<String, usize>,
}

impl CaptureFrame {
    fn record_root(&mut self, root: &str) -> usize {
        match self.root_slots.entry(root.to_owned()) {
            Entry::Occupied(entry) => *entry.get(),
            Entry::Vacant(entry) => {
                let slot = self.captured_roots.len().saturating_add(1);
                self.captured_roots.push(root.to_owned());
                entry.insert(slot);
                slot
            }
        }
    }
}

#[derive(Clone, Copy)]
struct CapturePlanInput {
    generation: usize,
    outer_root_count: usize,
    enclosing_used: usize,
}

struct CapturePlan {
    packing: CapturePacking,
    initial_locals: usize,
}

fn select_capture_plan(input: CapturePlanInput) -> CapturePlan {
    if input.outer_root_count <= MAX_DIRECT_CAPTURE_PARAMS
        && input
            .enclosing_used
            .saturating_add(input.outer_root_count)
            .saturating_add(4)
            <= SAFE_REGISTER_CEILING
    {
        return CapturePlan {
            packing: CapturePacking::DirectParams,
            initial_locals: input.outer_root_count,
        };
    }
    CapturePlan {
        packing: CapturePacking::EnvTable {
            param_name: format!("gleam_cap_{}", input.generation),
        },
        initial_locals: 1,
    }
}

struct CaptureSignature {
    parameters: String,
    call_arguments: String,
}

fn render_capture_signature(frame: CaptureFrame) -> CaptureSignature {
    if frame.captured_roots.is_empty() {
        return CaptureSignature {
            parameters: String::new(),
            call_arguments: String::new(),
        };
    }
    let joined = frame.captured_roots.join(", ");
    match frame.packing {
        CapturePacking::DirectParams => CaptureSignature {
            parameters: joined.clone(),
            call_arguments: joined,
        },
        CapturePacking::EnvTable { param_name } => CaptureSignature {
            parameters: param_name,
            call_arguments: format!("{{ {joined} }}"),
        },
    }
}

fn expression_root(expr: &str) -> &str {
    match expr.split_once('[') {
        Some((root, _)) => root,
        None => expr,
    }
}

fn rewrite_expression_root(expr: &str, replacement: &str) -> String {
    match expr.split_once('[') {
        Some((_, rest)) => format!("{replacement}[{rest}"),
        None => replacement.to_owned(),
    }
}

fn count_outer_roots(bindings: &FrameBindings, frames: &[CaptureFrame]) -> usize {
    let mut roots = BTreeSet::new();
    for entry in bindings
        .local_bindings
        .values()
        .chain(bindings.case_bindings.values())
    {
        let mut root = match &entry.value {
            BindingValue::Expression(expression) => Cow::Borrowed(expression_root(expression)),
            BindingValue::TailParameter(slot) => Cow::Owned(slot.name()),
        };
        for frame in frames {
            if frame.generation <= entry.outline_generation {
                continue;
            }
            match &frame.packing {
                CapturePacking::DirectParams => {}
                CapturePacking::EnvTable { param_name } => {
                    root = Cow::Borrowed(param_name.as_str());
                }
            }
        }
        roots.insert(root);
    }
    roots.len()
}

impl FrameBindings {
    pub(super) fn empty() -> Self {
        Self {
            local_bindings: BTreeMap::new(),
            case_bindings: BTreeMap::new(),
        }
    }
}

#[derive(Clone, Copy)]
pub(super) enum LocalsTableState {
    Unused,
    PendingDeclaration { next_slot: usize },
    Declared { next_slot: usize },
}

const fn locals_table_is_used(state: LocalsTableState) -> bool {
    match state {
        LocalsTableState::Unused => false,
        LocalsTableState::PendingDeclaration { .. } | LocalsTableState::Declared { .. } => true,
    }
}

#[derive(Clone, Copy)]
pub(super) enum BindingTarget<'a> {
    UserLocal(&'a str),
    CaseVariable(usize),
}

pub(super) enum AllocatedBinding {
    DirectLocal(String),
    SpilledSlot(String),
}

pub(super) fn render_binding_assignment(binding: &AllocatedBinding, value: &str) -> String {
    match binding {
        AllocatedBinding::DirectLocal(name) => format!("local {name} = {value}"),
        AllocatedBinding::SpilledSlot(slot) => format!("{slot} = {value}"),
    }
}

pub(super) fn case_local_name(id: usize) -> String {
    format!("gleam_case_{id}")
}

impl ModuleEmitter<'_, '_> {
    pub(super) fn frame_budget(&self) -> BudgetSnapshot {
        let extra_locals = usize::from(self.uses_case_result_local)
            .saturating_add(usize::from(locals_table_is_used(self.locals_table)));
        self.register_budget
            .snapshot()
            .with_extra_locals(extra_locals)
    }

    pub(in crate::luau) fn active_frame_locals(&self) -> usize {
        self.frame_budget().active_locals()
    }

    pub(super) fn allocate_locals_slot(&mut self) -> String {
        let slot = match self.locals_table {
            LocalsTableState::Unused => {
                self.locals_table = LocalsTableState::PendingDeclaration { next_slot: 2 };
                1
            }
            LocalsTableState::PendingDeclaration { next_slot } => {
                self.locals_table = LocalsTableState::PendingDeclaration {
                    next_slot: next_slot.saturating_add(1),
                };
                next_slot
            }
            LocalsTableState::Declared { next_slot } => {
                self.locals_table = LocalsTableState::Declared {
                    next_slot: next_slot.saturating_add(1),
                };
                next_slot
            }
        };
        format!("gleam_locals_{}[{slot}]", self.current_scope_id)
    }

    pub(super) fn take_pending_locals_table_declaration(&mut self) -> Option<String> {
        match self.locals_table {
            LocalsTableState::PendingDeclaration { next_slot } => {
                self.locals_table = LocalsTableState::Declared { next_slot };
                Some(format!(
                    "local gleam_locals_{} = {{}}",
                    self.current_scope_id
                ))
            }
            LocalsTableState::Unused | LocalsTableState::Declared { .. } => None,
        }
    }

    pub(super) fn prepend_pending_locals_table(&mut self, body: String) -> String {
        match self.take_pending_locals_table_declaration() {
            Some(declaration) => format!("{declaration}\n{body}"),
            None => body,
        }
    }

    pub(super) fn bind_direct_parameters(&mut self, arguments: &[TypedArg]) {
        for argument in arguments {
            if let Some(name) = argument.get_variable_name() {
                self.bind_direct_user_local(name);
            }
        }
    }

    pub(super) fn bind_indexed_parameters(&mut self, arguments: &[TypedArg], table_name: &str) {
        let outline_generation = self.outline_generation;
        for (index, argument) in arguments.iter().enumerate() {
            if let Some(name) = argument.get_variable_name() {
                self.bindings.local_bindings.insert(
                    EcoString::from(name),
                    BindingEntry {
                        value: BindingValue::Expression(format!(
                            "{table_name}[{}]",
                            index.saturating_add(1),
                        )),
                        outline_generation,
                    },
                );
            }
        }
    }

    pub(super) fn bind_vararg_parameters(&mut self, arguments: &[TypedArg]) -> String {
        let args_var = format!("gleam_args_{}", self.current_scope_id);
        self.bind_indexed_parameters(arguments, &args_var);
        args_var
    }

    pub(super) fn bind_direct_user_local(&mut self, name: &str) {
        self.bind_user_local(name, BindingValue::Expression(local_name(name)));
    }

    pub(super) fn bind_tail_parameter(&mut self, name: &str, slot: TailParameterSlot) {
        self.bind_user_local(name, BindingValue::TailParameter(slot));
    }

    fn bind_user_local(&mut self, name: &str, value: BindingValue) {
        self.bindings.local_bindings.insert(
            EcoString::from(name),
            BindingEntry {
                value,
                outline_generation: self.outline_generation,
            },
        );
    }

    pub(super) fn resolve_tail_parameter(
        &self,
        expression: &TypedExpr,
    ) -> Option<TailParameterSlot> {
        let TypedExpr::Var {
            constructor, name, ..
        } = expression
        else {
            return None;
        };
        let ValueConstructorVariant::LocalVariable { origin, .. } = &constructor.variant else {
            return None;
        };
        let VariableDeclaration::FunctionParameter { index, .. } = &origin.declaration else {
            return None;
        };
        let slot = self.resolve_tail_parameter_shadow(name)?;
        if slot.is_at_position(*index) {
            return Some(slot);
        }
        None
    }

    pub(super) fn resolve_tail_parameter_shadow(&self, name: &str) -> Option<TailParameterSlot> {
        let binding = self.bindings.local_bindings.get(name)?;
        match &binding.value {
            BindingValue::TailParameter(slot)
                if binding.outline_generation == self.outline_generation
                    && slot.is_in_frame(self.current_scope_id) =>
            {
                Some(*slot)
            }
            BindingValue::TailParameter(_) | BindingValue::Expression(_) => None,
        }
    }

    pub(super) fn bind_direct_case_var(&mut self, id: usize) {
        self.bindings.case_bindings.insert(
            id,
            BindingEntry {
                value: BindingValue::Expression(case_local_name(id)),
                outline_generation: self.outline_generation,
            },
        );
    }

    pub(super) fn allocate_direct_user_local(&mut self, name: &str) -> String {
        let luau_name = local_name(name);
        self.bind_user_local(name, BindingValue::Expression(luau_name.clone()));
        self.register_budget.reserve_locals(1);
        luau_name
    }

    pub(super) fn allocate_binding(&mut self, target: BindingTarget<'_>) -> AllocatedBinding {
        if self.active_frame_locals() < SAFE_LOCAL_CEILING {
            let outline_generation = self.outline_generation;
            let name = match target {
                BindingTarget::UserLocal(name) => {
                    let luau_name = local_name(name);
                    self.bind_user_local(name, BindingValue::Expression(luau_name.clone()));
                    luau_name
                }
                BindingTarget::CaseVariable(id) => {
                    let luau_name = case_local_name(id);
                    self.bindings.case_bindings.insert(
                        id,
                        BindingEntry {
                            value: BindingValue::Expression(luau_name.clone()),
                            outline_generation,
                        },
                    );
                    luau_name
                }
            };
            self.register_budget.reserve_locals(1);
            return AllocatedBinding::DirectLocal(name);
        }
        self.allocate_spilled_binding(target)
    }

    pub(super) fn allocate_spilled_binding(
        &mut self,
        target: BindingTarget<'_>,
    ) -> AllocatedBinding {
        let slot = self.allocate_locals_slot();
        let entry = BindingEntry {
            value: BindingValue::Expression(slot.clone()),
            outline_generation: self.outline_generation,
        };
        match target {
            BindingTarget::UserLocal(name) => {
                self.bindings
                    .local_bindings
                    .insert(EcoString::from(name), entry);
            }
            BindingTarget::CaseVariable(id) => {
                self.bindings.case_bindings.insert(id, entry);
            }
        }
        AllocatedBinding::SpilledSlot(slot)
    }

    fn capture_expression(&self, expression: Cow<'_, str>, expression_generation: usize) -> String {
        let mut frames = self.capture_frames.borrow_mut();
        let mut current = expression.into_owned();
        for frame in &mut *frames {
            if frame.generation <= expression_generation {
                continue;
            }
            let root = expression_root(&current).to_owned();
            let slot = frame.record_root(&root);
            match &frame.packing {
                CapturePacking::DirectParams => {}
                CapturePacking::EnvTable { param_name } => {
                    let replacement = format!("{param_name}[{slot}]");
                    current = rewrite_expression_root(&current, &replacement);
                }
            }
        }
        current
    }

    pub(in crate::luau) fn lookup_local(&self, name: &str) -> String {
        match self.bindings.local_bindings.get(name) {
            Some(entry) => {
                self.capture_expression(binding_expression(&entry.value), entry.outline_generation)
            }
            None => self.capture_expression(Cow::Owned(local_name(name)), 0),
        }
    }

    pub(super) fn lookup_case_var(&self, id: usize) -> String {
        match self.bindings.case_bindings.get(&id) {
            Some(entry) => {
                self.capture_expression(binding_expression(&entry.value), entry.outline_generation)
            }
            None => self.capture_expression(Cow::Owned(case_local_name(id)), 0),
        }
    }

    pub(super) fn with_syntax_depth<Value>(
        &mut self,
        delta: usize,
        lower: impl FnOnce(&mut Self) -> Result<Value, CompileModuleError>,
    ) -> Result<Value, CompileModuleError> {
        let saved = self.syntax_depth;
        self.syntax_depth = saved.saturating_add(delta);
        let result = lower(self);
        self.syntax_depth = saved;
        result
    }

    pub(super) fn lower_top_level_outlined_function(
        &mut self,
        lower_body: impl FnOnce(&mut Self) -> Result<String, CompileModuleError>,
    ) -> Result<String, CompileModuleError> {
        let generation = self.next_outline_generation;
        self.next_outline_generation = self.next_outline_generation.saturating_add(1);
        let scope_id = self.next_scope_id;
        self.next_scope_id = self.next_scope_id.saturating_add(1);
        let outer_root_count = count_outer_roots(&self.bindings, &self.capture_frames.borrow());
        let enclosing_budget = self.frame_budget();
        let plan = select_capture_plan(CapturePlanInput {
            generation,
            outer_root_count,
            enclosing_used: enclosing_budget
                .active_locals()
                .saturating_add(enclosing_budget.reserved_expression_registers()),
        });
        let saved_uses_case_result = std::mem::take(&mut self.uses_case_result_local);
        let saved_budget = self.register_budget.snapshot();
        let saved_hoisting = std::mem::replace(&mut self.hoisting, HoistingScope::Disabled);
        let saved_hoisted_local = std::mem::replace(&mut self.next_hoisted_local, 0);
        let saved_expr_depth = std::mem::replace(&mut self.expr_depth, 0);
        let saved_syntax_depth = std::mem::replace(&mut self.syntax_depth, 0);
        let saved_scope_id = std::mem::replace(&mut self.current_scope_id, scope_id);
        let saved_locals_table =
            std::mem::replace(&mut self.locals_table, LocalsTableState::Unused);
        let saved_bindings = self.bindings.clone();
        let saved_generation = std::mem::replace(&mut self.outline_generation, generation);
        self.register_budget = FrameRegisterBudget::new();
        self.register_budget.reserve_locals(plan.initial_locals);
        self.capture_frames.borrow_mut().push(CaptureFrame {
            generation,
            packing: plan.packing,
            captured_roots: Vec::new(),
            root_slots: BTreeMap::new(),
        });

        let body_result = lower_body(self);

        let popped_frame = self.capture_frames.borrow_mut().pop();
        let pending_locals_table = self.take_pending_locals_table_declaration();
        let uses_case_result =
            std::mem::replace(&mut self.uses_case_result_local, saved_uses_case_result);
        self.register_budget.restore(saved_budget);
        self.hoisting = saved_hoisting;
        self.next_hoisted_local = saved_hoisted_local;
        self.expr_depth = saved_expr_depth;
        self.syntax_depth = saved_syntax_depth;
        self.current_scope_id = saved_scope_id;
        self.locals_table = saved_locals_table;
        self.bindings = saved_bindings;
        self.outline_generation = saved_generation;

        let mut body = body_result?;
        if uses_case_result {
            body = format!("local {CASE_RESULT_LOCAL}\n{body}");
        }
        if let Some(declaration) = pending_locals_table {
            body = format!("{declaration}\n{body}");
        }
        let signature = match popped_frame {
            Some(frame) => render_capture_signature(frame),
            None => CaptureSignature {
                parameters: String::new(),
                call_arguments: String::new(),
            },
        };
        let function = render_function_literal(FunctionLiteral {
            parameters: &signature.parameters,
            body: &body,
        });
        let index = self.outlined_functions.len();
        self.outlined_functions.push(function);
        let slot = outlined_function_slot(self.member_name, index);
        Ok(render_single_value_call(LuauCall {
            function: &slot,
            arguments: &signature.call_arguments,
        }))
    }
}
