use gleam_core::{
    ast::{
        AssignmentKind, BinOp, CallArg, ClauseGuard, Constant, PipelineAssignmentKind, Statement,
        TypedClause, TypedClauseGuard, TypedConstant, TypedExpr, TypedPipelineAssignment,
        TypedStatement,
    },
    build::{Built, Module},
    strings::convert_string_escape_chars,
    type_::{ValueConstructor, ValueConstructorVariant},
};

use super::{
    ModuleEmitter,
    expression::{lower_integer_literal, render_float_literal},
    type_shape::MAX_INLINE_SHAPE_REGISTERS,
};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{
        module_model::{MAX_INLINE_EXPR_DEPTH, MemberKind, MemberReference, module_package},
        roblox_intrinsic::IntrinsicKey,
        shared_runtime::RuntimeFunction,
        stdlib_runtime::{StdlibFunctionTarget, is_stdlib_string_inspect},
        syntax::{
            EMPTY_LIST, FunctionLiteral, INLINE_LIST_MAX_ELEMENTS, LuauCall, quote_string,
            render_function_literal, render_list_values, render_single_value_call,
            render_tuple_literal,
        },
        variant_representation::{
            VariantConstructor, constructor_field_keys, native_variant, native_variant_literal,
            pair_field_values,
        },
    },
};

const MAX_INLINE_CONSTANT_REGISTERS: usize = 160;

#[derive(Clone, Copy)]
struct ConstantInlineBudget {
    depth: usize,
    live_registers: usize,
}

impl ConstantInlineBudget {
    const ROOT: Self = Self {
        depth: 0,
        live_registers: 0,
    };

    fn child(self, constant: &TypedConstant) -> Self {
        Self {
            depth: child_constant_depth(constant, self.depth),
            live_registers: self
                .live_registers
                .saturating_add(immediate_constant_registers(constant)),
        }
    }
}

struct ConstantSpills {
    statements: Vec<String>,
}

pub(super) enum ConstantValue {
    Inline(String),
    Initializer(String),
}

pub(super) fn constant_value_into_source(value: ConstantValue) -> String {
    match value {
        ConstantValue::Inline(source) | ConstantValue::Initializer(source) => source,
    }
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) fn lower_constant(
        &mut self,
        constant: &'module TypedConstant,
    ) -> Result<ConstantValue, CompileModuleError> {
        if constant_exceeds_inline_budget(constant, ConstantInlineBudget::ROOT) {
            return self.lower_deep_constant(constant);
        }
        self.lower_constant_node(constant, ConstantInlineBudget::ROOT, None)
    }

    fn lower_deep_constant(
        &mut self,
        constant: &'module TypedConstant,
    ) -> Result<ConstantValue, CompileModuleError> {
        let mut spills = ConstantSpills {
            statements: Vec::new(),
        };
        let root = constant_value_into_source(self.lower_constant_node(
            constant,
            ConstantInlineBudget::ROOT,
            Some(&mut spills),
        )?);
        if spills.statements.is_empty() {
            return Ok(ConstantValue::Initializer(root));
        }
        let mut body = String::from("local gleam_const = {}\n");
        for statement in spills.statements {
            body.push_str(&statement);
            body.push('\n');
        }
        body.push_str("return ");
        body.push_str(&root);
        let function = render_function_literal(FunctionLiteral {
            parameters: "",
            body: &body,
        });
        let call = render_single_value_call(LuauCall {
            function: &function,
            arguments: "",
        });
        Ok(ConstantValue::Initializer(call))
    }

    fn lower_constant_node(
        &mut self,
        constant: &'module TypedConstant,
        budget: ConstantInlineBudget,
        mut spills: Option<&mut ConstantSpills>,
    ) -> Result<ConstantValue, CompileModuleError> {
        if should_break_constant(constant, budget)
            && let Some(spills) = spills.as_deref_mut()
        {
            return self.spill_deep_constant(constant, spills);
        }
        let next_budget = budget.child(constant);
        match constant {
            Constant::Int {
                int_value,
                value,
                location,
            } => lower_integer_literal(int_value, value)
                .map(ConstantValue::Inline)
                .map_err(|reason| self.refuse(*location, reason)),
            Constant::Float { float_value, .. } => Ok(ConstantValue::Inline(render_float_literal(
                float_value.value(),
            ))),
            Constant::String { value, .. } => Ok(ConstantValue::Inline(quote_string(
                &convert_string_escape_chars(value),
            ))),
            Constant::Var {
                constructor: Some(constructor),
                ..
            } => self.lower_constant_var(constant, constructor),
            Constant::Tuple { elements, .. } => {
                self.lower_constant_tuple(elements, next_budget, spills)
            }
            Constant::List { elements, tail, .. } => {
                self.lower_constant_list(elements, tail.as_deref(), next_budget, spills)
            }
            Constant::Record { type_, name, .. }
                if let Some(variant) = native_variant(type_, name) =>
            {
                Ok(ConstantValue::Inline(
                    native_variant_literal(variant).to_owned(),
                ))
            }
            Constant::Record {
                type_,
                name,
                arguments,
                record_constructor: Some(constructor),
                ..
            } if let ValueConstructorVariant::Record {
                variant_index,
                arity,
                field_map,
                ..
            } = &constructor.variant =>
            {
                self.lower_constant_record_value(
                    VariantConstructor {
                        type_,
                        name,
                        index: *variant_index,
                        arity: *arity,
                        field_map: field_map.as_ref(),
                    },
                    arguments.as_deref(),
                    next_budget,
                    spills,
                )
            }
            Constant::BinaryOperator {
                operator: BinOp::Concatenate,
                left,
                right,
                ..
            } => {
                let left = constant_value_into_source(self.lower_constant_node(
                    left,
                    next_budget,
                    spills.as_deref_mut(),
                )?);
                let right = constant_value_into_source(self.lower_constant_node(
                    right,
                    next_budget,
                    spills,
                )?);
                Ok(ConstantValue::Initializer(format!("({left} .. {right})")))
            }
            Constant::BitArray { segments, .. } => self
                .lower_bit_array_constant(segments, |emitter, child| {
                    emitter
                        .lower_constant_node(child, next_budget, spills.as_deref_mut())
                        .map(constant_value_into_source)
                })
                .map(ConstantValue::Initializer),
            Constant::Record { .. }
            | Constant::RecordUpdate { .. }
            | Constant::Var { .. }
            | Constant::BinaryOperator { .. }
            | Constant::Invalid { .. }
            | Constant::Todo { .. } => Err(self.refuse_constant(constant)),
        }
    }

    fn spill_deep_constant(
        &mut self,
        constant: &'module TypedConstant,
        spills: &mut ConstantSpills,
    ) -> Result<ConstantValue, CompileModuleError> {
        let lowered = constant_value_into_source(self.lower_constant_node(
            constant,
            ConstantInlineBudget::ROOT,
            Some(spills),
        )?);
        let slot = spills.statements.len().saturating_add(1);
        let reference = format!("gleam_const[{slot}]");
        spills.statements.push(format!("{reference} = {lowered}"));
        Ok(ConstantValue::Initializer(reference))
    }

    fn lower_constant_record_value(
        &mut self,
        constructor: VariantConstructor<'module>,
        arguments: Option<&'module [CallArg<TypedConstant>]>,
        next_budget: ConstantInlineBudget,
        spills: Option<&mut ConstantSpills>,
    ) -> Result<ConstantValue, CompileModuleError> {
        let source = match arguments {
            Some(arguments) => {
                let values = self.lower_constant_fields(
                    arguments.iter().map(|arg| &arg.value),
                    next_budget,
                    spills,
                )?;
                let fields = pair_field_values(constructor_field_keys(&constructor), values);
                self.lower_variant_value(constructor.name, &fields)
            }
            None => self.lower_variant_constructor(constructor),
        };
        Ok(ConstantValue::Initializer(source))
    }

    fn lower_constant_var(
        &mut self,
        constant: &'module TypedConstant,
        constructor: &'module ValueConstructor,
    ) -> Result<ConstantValue, CompileModuleError> {
        let reference = match &constructor.variant {
            ValueConstructorVariant::ModuleConstant { module, name, .. } => {
                if let Some(inlined) = self.try_lower_intrinsic_value(
                    IntrinsicKey {
                        module,
                        member: name,
                    },
                    constructor.type_.clone(),
                    constant.location(),
                )? {
                    return Ok(ConstantValue::Initializer(inlined));
                }
                self.member_reference(MemberReference {
                    module,
                    name,
                    kind: MemberKind::Constant,
                })
            }
            ValueConstructorVariant::ModuleFn { module, name, .. } => {
                if let Some(inlined) = self.try_lower_intrinsic_value(
                    IntrinsicKey {
                        module,
                        member: name,
                    },
                    constructor.type_.clone(),
                    constant.location(),
                )? {
                    return Ok(ConstantValue::Initializer(inlined));
                }
                self.member_reference(MemberReference {
                    module,
                    name,
                    kind: MemberKind::Function,
                })
            }
            ValueConstructorVariant::LocalVariable { .. }
            | ValueConstructorVariant::Record { .. } => {
                return Err(self.refuse_constant(constant));
            }
        };
        Ok(ConstantValue::Inline(reference))
    }

    fn lower_constant_tuple(
        &mut self,
        elements: &'module [TypedConstant],
        next_budget: ConstantInlineBudget,
        spills: Option<&mut ConstantSpills>,
    ) -> Result<ConstantValue, CompileModuleError> {
        self.runtime_functions.insert(RuntimeFunction::Tuple);
        let values = self.lower_constant_fields(elements, next_budget, spills)?;
        Ok(ConstantValue::Initializer(render_tuple_literal(
            elements.len(),
            &values.join(", "),
        )))
    }

    fn lower_constant_list(
        &mut self,
        elements: &'module [TypedConstant],
        tail: Option<&'module TypedConstant>,
        next_budget: ConstantInlineBudget,
        mut spills: Option<&mut ConstantSpills>,
    ) -> Result<ConstantValue, CompileModuleError> {
        if elements.is_empty() {
            let Some(tail) = tail else {
                self.runtime_functions.insert(RuntimeFunction::EmptyList);
                return Ok(ConstantValue::Inline(EMPTY_LIST.to_owned()));
            };
            return self.lower_constant_node(tail, next_budget, spills);
        }
        if elements.len() > INLINE_LIST_MAX_ELEMENTS {
            self.runtime_functions
                .insert(RuntimeFunction::ListFromArray);
        }
        let lowered_elements = elements
            .iter()
            .map(|value| {
                self.lower_constant_node(value, next_budget, spills.as_deref_mut())
                    .map(constant_value_into_source)
            })
            .collect::<Result<Vec<_>, _>>()?;
        let Some(tail) = tail else {
            self.runtime_functions.insert(RuntimeFunction::EmptyList);
            return Ok(ConstantValue::Initializer(render_list_values(
                &lowered_elements,
                None,
            )));
        };
        let tail_value = self.lower_constant_node(tail, next_budget, spills)?;
        let lowered_tail = constant_value_into_source(tail_value);
        Ok(ConstantValue::Initializer(render_list_values(
            &lowered_elements,
            Some(&lowered_tail),
        )))
    }

    fn lower_constant_fields(
        &mut self,
        fields: impl IntoIterator<Item = &'module TypedConstant>,
        next_budget: ConstantInlineBudget,
        mut spills: Option<&mut ConstantSpills>,
    ) -> Result<Vec<String>, CompileModuleError> {
        fields
            .into_iter()
            .map(|field| {
                self.lower_constant_node(field, next_budget, spills.as_deref_mut())
                    .map(constant_value_into_source)
            })
            .collect()
    }

    fn refuse_constant(&self, constant: &TypedConstant) -> CompileModuleError {
        self.refuse(
            constant.location(),
            LuauRefusal::Constant {
                constant: Box::new(constant.clone()),
            },
        )
    }
}

#[derive(Clone, Copy)]
struct ChunkConstantContext<'a> {
    module: &'a Module,
    checked: &'a Built,
}

pub(in crate::luau) fn max_constant_registers(module: &Module, checked: &Built) -> usize {
    let definitions = &module.ast.definitions;
    let module_constants = definitions
        .constants
        .iter()
        .map(|constant| constant_registers(&constant.value))
        .fold(0, usize::max);
    let context = ChunkConstantContext { module, checked };
    let chunk_constants = definitions
        .functions
        .iter()
        .map(|function| statements_chunk_constant_registers(function.body.as_slice(), context))
        .fold(0, usize::max);
    module_constants.max(chunk_constants)
}

fn is_deep_breakable_constant(constant: &TypedConstant) -> bool {
    match constant {
        Constant::Tuple { .. }
        | Constant::BinaryOperator { .. }
        | Constant::BitArray { .. }
        | Constant::Record {
            arguments: Some(_), ..
        } => true,
        Constant::List { elements, .. } => !elements.is_empty(),
        Constant::Int { .. }
        | Constant::Float { .. }
        | Constant::String { .. }
        | Constant::Var { .. }
        | Constant::Record {
            arguments: None, ..
        }
        | Constant::RecordUpdate { .. }
        | Constant::Invalid { .. }
        | Constant::Todo { .. } => false,
    }
}

fn immediate_constant_registers(constant: &TypedConstant) -> usize {
    match constant {
        Constant::List { elements, .. } => {
            if elements.is_empty() {
                return 0;
            }
            if elements.len() <= INLINE_LIST_MAX_ELEMENTS {
                return elements.len().saturating_add(3);
            }
            elements.len().min(50).saturating_add(4)
        }
        Constant::Tuple { elements, .. } => elements.len().min(50).saturating_add(6),
        Constant::Record {
            arguments: Some(arguments),
            ..
        } => arguments.len().min(50).saturating_add(4),
        Constant::BitArray { segments, .. } => segments.len().min(50).saturating_add(6),
        Constant::BinaryOperator { .. } => 4,
        Constant::Int { .. }
        | Constant::Float { .. }
        | Constant::String { .. }
        | Constant::Var { .. }
        | Constant::Record {
            arguments: None, ..
        }
        | Constant::RecordUpdate { .. }
        | Constant::Invalid { .. }
        | Constant::Todo { .. } => 0,
    }
}

fn should_break_constant(constant: &TypedConstant, budget: ConstantInlineBudget) -> bool {
    if !is_deep_breakable_constant(constant) {
        return false;
    }
    if budget.depth >= MAX_INLINE_EXPR_DEPTH {
        return true;
    }
    budget.depth > 0
        && budget
            .live_registers
            .saturating_add(immediate_constant_registers(constant))
            > MAX_INLINE_CONSTANT_REGISTERS
}

fn child_constant_depth(constant: &TypedConstant, depth: usize) -> usize {
    if let Constant::List { elements, .. } = constant {
        if elements.is_empty() {
            return depth;
        }
        if elements.len() <= INLINE_LIST_MAX_ELEMENTS {
            return depth.saturating_add(elements.len());
        }
        return depth.saturating_add(1);
    }
    if is_deep_breakable_constant(constant) {
        return depth.saturating_add(1);
    }
    depth
}

fn constant_exceeds_inline_budget(constant: &TypedConstant, budget: ConstantInlineBudget) -> bool {
    if should_break_constant(constant, budget) {
        return true;
    }
    let next_budget = budget.child(constant);
    match constant {
        Constant::Tuple { elements, .. } => elements
            .iter()
            .any(|element| constant_exceeds_inline_budget(element, next_budget)),
        Constant::List { elements, tail, .. } => {
            elements
                .iter()
                .any(|element| constant_exceeds_inline_budget(element, next_budget))
                || optional_constant_exceeds_inline_budget(tail.as_deref(), next_budget)
        }
        Constant::Record {
            arguments: Some(arguments),
            ..
        } => arguments
            .iter()
            .any(|argument| constant_exceeds_inline_budget(&argument.value, next_budget)),
        Constant::BinaryOperator { left, right, .. } => {
            constant_exceeds_inline_budget(left, next_budget)
                || constant_exceeds_inline_budget(right, next_budget)
        }
        Constant::BitArray { segments, .. } => segments.iter().any(|segment| {
            constant_exceeds_inline_budget(&segment.value, next_budget)
                || optional_constant_exceeds_inline_budget(segment.size(), next_budget)
        }),
        Constant::Int { .. }
        | Constant::Float { .. }
        | Constant::String { .. }
        | Constant::Var { .. }
        | Constant::Record {
            arguments: None, ..
        }
        | Constant::RecordUpdate { .. }
        | Constant::Invalid { .. }
        | Constant::Todo { .. } => false,
    }
}

fn optional_constant_exceeds_inline_budget(
    constant: Option<&TypedConstant>,
    budget: ConstantInlineBudget,
) -> bool {
    match constant {
        Some(constant) => constant_exceeds_inline_budget(constant, budget),
        None => false,
    }
}

fn constant_registers(constant: &TypedConstant) -> usize {
    if constant_exceeds_inline_budget(constant, ConstantInlineBudget::ROOT) {
        return 4;
    }
    match constant {
        Constant::List { elements, tail, .. } => {
            if elements.len() > INLINE_LIST_MAX_ELEMENTS {
                let max_element = elements.iter().map(constant_registers).fold(0, usize::max);
                let tail_regs = match tail {
                    Some(tail) => constant_registers(tail),
                    None => 1,
                };
                return 54_usize.saturating_add(max_element.max(tail_regs));
            }
            let tail_regs = match tail {
                Some(tail) => elements.len().saturating_add(constant_registers(tail)),
                None => elements.len(),
            };
            elements
                .iter()
                .enumerate()
                .map(|(index, element)| {
                    index
                        .saturating_add(1)
                        .saturating_add(constant_registers(element))
                })
                .fold(tail_regs, usize::max)
                .saturating_add(2)
        }
        Constant::Tuple { elements, .. } => {
            let max_child = elements.iter().map(constant_registers).fold(0, usize::max);
            if elements.len() > 50 {
                return 56_usize.saturating_add(max_child);
            }
            elements.len().saturating_add(4).saturating_add(max_child)
        }
        Constant::Record {
            arguments: Some(arguments),
            ..
        } => {
            let max_child = arguments
                .iter()
                .map(|argument| constant_registers(&argument.value))
                .fold(0, usize::max);
            if arguments.len() > 50 {
                return 56_usize.saturating_add(max_child);
            }
            arguments.len().saturating_add(4).saturating_add(max_child)
        }
        Constant::BitArray { segments, .. } => {
            let max_child = segments
                .iter()
                .map(|segment| {
                    let value_regs = constant_registers(&segment.value);
                    let size_regs = match segment.size() {
                        Some(size) => constant_registers(size),
                        None => 0,
                    };
                    value_regs.max(size_regs)
                })
                .fold(0, usize::max);
            segments
                .len()
                .saturating_add(8)
                .max(segments.len().saturating_add(4).saturating_add(max_child))
        }
        Constant::BinaryOperator { left, right, .. } => constant_registers(left)
            .saturating_add(constant_registers(right))
            .saturating_add(2),
        Constant::Int { .. }
        | Constant::Float { .. }
        | Constant::String { .. }
        | Constant::Var { .. }
        | Constant::Record {
            arguments: None, ..
        }
        | Constant::RecordUpdate { .. }
        | Constant::Invalid { .. }
        | Constant::Todo { .. } => 2,
    }
}

fn statements_chunk_constant_registers(
    statements: &[TypedStatement],
    context: ChunkConstantContext<'_>,
) -> usize {
    statements
        .iter()
        .map(|statement| statement_chunk_constant_registers(statement, context))
        .fold(0, usize::max)
}

fn statement_chunk_constant_registers(
    statement: &TypedStatement,
    context: ChunkConstantContext<'_>,
) -> usize {
    match statement {
        Statement::Expression(expression) => expr_chunk_constant_registers(expression, context),
        Statement::Use(use_) => expr_chunk_constant_registers(&use_.call, context),
        Statement::Assert(assertion) => {
            expr_chunk_constant_registers(&assertion.value, context).max(
                optional_expr_chunk_constant_registers(assertion.message.as_ref(), context),
            )
        }
        Statement::Assignment(assignment) => {
            let value_regs = expr_chunk_constant_registers(&assignment.value, context);
            let message_regs = match &assignment.kind {
                AssignmentKind::Assert { message, .. } => {
                    optional_expr_chunk_constant_registers(message.as_ref(), context)
                }
                AssignmentKind::Let | AssignmentKind::Generated => 0,
            };
            value_regs.max(message_regs)
        }
    }
}

fn optional_expr_chunk_constant_registers(
    expression: Option<&TypedExpr>,
    context: ChunkConstantContext<'_>,
) -> usize {
    match expression {
        Some(expression) => expr_chunk_constant_registers(expression, context),
        None => 0,
    }
}

fn case_chunk_constant_registers(
    subjects: &[TypedExpr],
    clauses: &[TypedClause],
    context: ChunkConstantContext<'_>,
) -> usize {
    let subject_regs = subjects
        .iter()
        .map(|subject| expr_chunk_constant_registers(subject, context))
        .fold(0, usize::max);
    let clause_regs = clauses
        .iter()
        .map(|clause| {
            let guard_regs = match &clause.guard {
                Some(guard) => guard_constant_registers(guard),
                None => 0,
            };
            guard_regs.max(expr_chunk_constant_registers(&clause.then, context))
        })
        .fold(0, usize::max);
    subject_regs.max(clause_regs)
}

fn inspect_call_shape_registers(
    function: &TypedExpr,
    arguments: &[CallArg<TypedExpr>],
    context: ChunkConstantContext<'_>,
) -> usize {
    if arguments.len() == 1
        && let Some((module, function_name)) = function.module_function_name()
        && let Some(package) = module_package(context.module, context.checked, module)
        && is_stdlib_string_inspect(StdlibFunctionTarget {
            package,
            module,
            function: function_name,
        })
    {
        return MAX_INLINE_SHAPE_REGISTERS;
    }
    0
}

fn pipeline_chunk_constant_registers(
    first_value: &TypedPipelineAssignment,
    assignments: &[(TypedPipelineAssignment, PipelineAssignmentKind)],
    finally: &TypedExpr,
    context: ChunkConstantContext<'_>,
) -> usize {
    let stage_regs = std::iter::once(first_value.value.as_ref())
        .chain(
            assignments
                .iter()
                .map(|(assignment, _)| assignment.value.as_ref()),
        )
        .map(|stage| expr_chunk_constant_registers(stage, context))
        .fold(0, usize::max);
    stage_regs.max(expr_chunk_constant_registers(finally, context))
}

fn call_chunk_constant_registers(
    fun: &TypedExpr,
    arguments: &[CallArg<TypedExpr>],
    context: ChunkConstantContext<'_>,
) -> usize {
    let inspect_regs = inspect_call_shape_registers(fun, arguments, context);
    arguments
        .iter()
        .map(|argument| expr_chunk_constant_registers(&argument.value, context))
        .fold(
            expr_chunk_constant_registers(fun, context).max(inspect_regs),
            usize::max,
        )
}

fn expr_chunk_constant_registers(
    expression: &TypedExpr,
    context: ChunkConstantContext<'_>,
) -> usize {
    match expression {
        TypedExpr::Case {
            subjects, clauses, ..
        } => case_chunk_constant_registers(subjects, clauses, context),
        TypedExpr::Block { statements, .. }
        | TypedExpr::Fn {
            body: statements, ..
        } => statements_chunk_constant_registers(statements.as_slice(), context),
        TypedExpr::Pipeline {
            first_value,
            assignments,
            finally,
            ..
        } => pipeline_chunk_constant_registers(first_value, assignments, finally, context),
        TypedExpr::Call { fun, arguments, .. } => {
            call_chunk_constant_registers(fun, arguments, context)
        }
        TypedExpr::BinOp { left, right, .. } => expr_chunk_constant_registers(left, context)
            .max(expr_chunk_constant_registers(right, context)),
        TypedExpr::List { elements, tail, .. } => elements
            .iter()
            .map(|element| expr_chunk_constant_registers(element, context))
            .fold(
                optional_expr_chunk_constant_registers(tail.as_deref(), context),
                usize::max,
            ),
        TypedExpr::Tuple { elements, .. } => elements
            .iter()
            .map(|element| expr_chunk_constant_registers(element, context))
            .fold(0, usize::max),
        TypedExpr::RecordAccess { record, .. }
        | TypedExpr::PositionalAccess { record, .. }
        | TypedExpr::TupleIndex { tuple: record, .. }
        | TypedExpr::NegateBool { value: record, .. }
        | TypedExpr::NegateInt { value: record, .. } => {
            expr_chunk_constant_registers(record, context)
        }
        TypedExpr::RecordUpdate {
            updated_record,
            constructor,
            arguments,
            ..
        } => {
            let argument_regs = arguments
                .iter()
                .map(|argument| expr_chunk_constant_registers(&argument.value, context))
                .fold(0, usize::max);
            expr_chunk_constant_registers(updated_record, context)
                .max(expr_chunk_constant_registers(constructor, context))
                .max(argument_regs)
        }
        TypedExpr::Todo { message, .. } | TypedExpr::Panic { message, .. } => {
            optional_expr_chunk_constant_registers(message.as_deref(), context)
        }
        TypedExpr::Echo {
            expression,
            message,
            ..
        } => MAX_INLINE_SHAPE_REGISTERS
            .max(optional_expr_chunk_constant_registers(
                expression.as_deref(),
                context,
            ))
            .max(optional_expr_chunk_constant_registers(
                message.as_deref(),
                context,
            )),
        TypedExpr::BitArray { segments, .. } => segments
            .iter()
            .map(|segment| {
                expr_chunk_constant_registers(&segment.value, context).max(
                    optional_expr_chunk_constant_registers(segment.size(), context),
                )
            })
            .fold(0, usize::max),
        TypedExpr::Int { .. }
        | TypedExpr::Float { .. }
        | TypedExpr::String { .. }
        | TypedExpr::Var { .. }
        | TypedExpr::ModuleSelect { .. }
        | TypedExpr::Invalid { .. } => 0,
    }
}

fn guard_constant_registers(guard: &TypedClauseGuard) -> usize {
    match guard {
        ClauseGuard::Constant(constant) => constant_registers(constant),
        ClauseGuard::BinaryOperator { left, right, .. } => {
            guard_constant_registers(left).max(guard_constant_registers(right))
        }
        ClauseGuard::Block { value: inner, .. }
        | ClauseGuard::Not {
            expression: inner, ..
        }
        | ClauseGuard::TupleIndex { tuple: inner, .. }
        | ClauseGuard::FieldAccess {
            container: inner, ..
        } => guard_constant_registers(inner),
        ClauseGuard::Var { .. }
        | ClauseGuard::ModuleSelect { .. }
        | ClauseGuard::Invalid { .. } => 0,
    }
}
