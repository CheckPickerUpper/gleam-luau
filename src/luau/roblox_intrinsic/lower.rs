use std::{borrow::Cow, sync::Arc};

use gleam_core::{
    ast::{CallArg, TypedExpr},
    type_::{ModuleValueConstructor, Type, ValueConstructor, ValueConstructorVariant},
};
use src_span::SrcSpan;

use super::{
    IntrinsicKey,
    marshal::{LoweredArgument, LoweredArgumentValue, ParsedArgument, parse_argument},
    spec::{
        ConnectionMethod, IndexedIntrinsic, IntrinsicLowering, IntrinsicStatementForm,
        RobloxIntrinsic, YieldMode, YieldPosition, statement_form, yield_position,
    },
};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{
        lower::{
            ModuleEmitter,
            register_budget::SAFE_LOCAL_CEILING,
            statements::{ValueDestination, render_value_destination},
        },
        module_model::{MAX_DIRECT_CALL_ARGS, MAX_DIRECT_FUNCTION_PARAMS},
        syntax::{
            FunctionLiteral, indent_lines, is_luau_identifier, quote_string,
            render_function_literal,
        },
    },
};

const UNPACKED_INTRINSIC_REGISTERS: usize = 56;

#[derive(Clone, Copy)]
pub(super) enum EmitPosition {
    Expression,
    Statement,
}

#[derive(Clone, Copy)]
enum EvaluatedYieldSide {
    Leading,
    Trailing,
}

#[derive(Clone, Copy)]
enum EvaluatedYieldStorage {
    DirectBindings,
    PackedTable,
}

#[derive(Clone, Copy)]
enum PlannedIntrinsicArg {
    LiteralOptionNone,
    LiteralOptionSome,
    Expression,
}

struct PlannedArgument {
    kind: PlannedIntrinsicArg,
    value_type: Arc<Type>,
}

#[derive(Clone, Copy)]
struct OperandCounts {
    expected: usize,
    actual: usize,
    location: SrcSpan,
}

#[derive(Clone, Copy)]
struct YieldCallParts<'module> {
    yield_argument: &'module CallArg<TypedExpr>,
    other_arguments: &'module [CallArg<TypedExpr>],
    yield_side: EvaluatedYieldSide,
    registers: usize,
}

struct EvaluatedSlot {
    direct_name: String,
    table_index: usize,
}

#[must_use]
fn render_evaluated_slot(slot: EvaluatedSlot, storage: EvaluatedYieldStorage) -> String {
    match storage {
        EvaluatedYieldStorage::DirectBindings => slot.direct_name,
        EvaluatedYieldStorage::PackedTable => format!("gleam_eval_args[{}]", slot.table_index),
    }
}

enum SyntheticArgumentValue {
    LiteralOptionNone,
    LiteralOptionSome(EvaluatedSlot),
    Expression(EvaluatedSlot),
}

struct SyntheticArgument {
    value: SyntheticArgumentValue,
    value_type: Arc<Type>,
}

pub(super) struct ThreeArguments<'a> {
    pub(super) first: &'a LoweredArgument,
    pub(super) second: &'a LoweredArgument,
    pub(super) third: &'a LoweredArgument,
}

struct IntrinsicCall<'module> {
    entry: IndexedIntrinsic<'module>,
    arguments: &'module [CallArg<TypedExpr>],
    location: SrcSpan,
    return_type: Arc<Type>,
}

pub(super) struct CallSite<'module> {
    pub(super) directive: &'module str,
    pub(super) position: EmitPosition,
    pub(super) location: SrcSpan,
    pub(super) return_type: Arc<Type>,
}

#[derive(Clone, Copy)]
pub(super) struct ArityMismatch<'a> {
    pub(super) location: SrcSpan,
    pub(super) directive: &'a str,
    pub(super) expected: &'a str,
    pub(super) actual: usize,
}

#[derive(Clone, Copy)]
pub(super) struct AssignmentTarget<'a> {
    pub(super) receiver: &'a str,
    pub(super) slot: AssignmentSlot<'a>,
    pub(super) value: &'a str,
}

#[derive(Clone, Copy)]
pub(super) enum AssignmentSlot<'a> {
    MemberSuffix(&'a str),
    Index(&'a str),
}

#[derive(Clone, Copy)]
pub(super) struct ReceiverCall<'a> {
    pub(super) receiver: &'a str,
    pub(super) call_suffix: &'a str,
}

#[must_use]
fn intrinsic_call_registers(intrinsic: RobloxIntrinsic<'_>, argument_count: usize) -> usize {
    let forwarded_arguments = match intrinsic {
        RobloxIntrinsic::GlobalCall {
            yield_mode: YieldMode::Synchronous,
            ..
        } => argument_count,
        RobloxIntrinsic::GlobalCall {
            yield_mode: YieldMode::Yielding,
            ..
        }
        | RobloxIntrinsic::Method {
            yield_mode: YieldMode::Synchronous,
            ..
        } => argument_count.saturating_sub(1),
        RobloxIntrinsic::Method {
            yield_mode: YieldMode::Yielding,
            ..
        } => argument_count.saturating_sub(2),
        RobloxIntrinsic::Property(_)
        | RobloxIntrinsic::ZeroArity(_)
        | RobloxIntrinsic::TaskSpawn { .. }
        | RobloxIntrinsic::TaskDelay
        | RobloxIntrinsic::EventConnect { .. }
        | RobloxIntrinsic::EventOnce { .. }
        | RobloxIntrinsic::EventWait { .. }
        | RobloxIntrinsic::PropertyChangedConnect { .. }
        | RobloxIntrinsic::SignalConnect
        | RobloxIntrinsic::SignalOnce
        | RobloxIntrinsic::SignalWait
        | RobloxIntrinsic::Narrowing(_)
        | RobloxIntrinsic::Cell(_)
        | RobloxIntrinsic::Operator(_)
        | RobloxIntrinsic::InsertRecord(_)
        | RobloxIntrinsic::Pcall { .. }
        | RobloxIntrinsic::Identity
        | RobloxIntrinsic::Array(_) => return argument_count.saturating_add(2),
    };
    if forwarded_arguments > MAX_DIRECT_CALL_ARGS {
        return UNPACKED_INTRINSIC_REGISTERS;
    }
    argument_count.saturating_add(2)
}

#[must_use]
fn join_evaluated_values(evaluated_pairs: &[(String, String)]) -> String {
    evaluated_pairs
        .iter()
        .map(|(_, value)| value.as_str())
        .collect::<Vec<_>>()
        .join(", ")
}

#[must_use]
fn render_evaluated_yield_call(
    evaluated_pairs: Vec<(String, String)>,
    body: String,
    position: EmitPosition,
    storage: EvaluatedYieldStorage,
) -> String {
    match (position, storage) {
        (EmitPosition::Statement, EvaluatedYieldStorage::DirectBindings) => {
            let mut lines = evaluated_pairs
                .into_iter()
                .map(|(name, value)| format!("local {name} = {value}"))
                .collect::<Vec<_>>();
            lines.push(body);
            format!("do\n{}\nend", indent_lines(&lines.join("\n")))
        }
        (EmitPosition::Statement, EvaluatedYieldStorage::PackedTable) => {
            let values = join_evaluated_values(&evaluated_pairs);
            let block = format!("local gleam_eval_args = {{ {values} }}\n{body}");
            format!("do\n{}\nend", indent_lines(&block))
        }
        (EmitPosition::Expression, EvaluatedYieldStorage::DirectBindings) => {
            let parameters = evaluated_pairs
                .iter()
                .map(|(name, _)| name.as_str())
                .collect::<Vec<_>>()
                .join(", ");
            let values = join_evaluated_values(&evaluated_pairs);
            let return_body = format!("return {body}");
            let function = render_function_literal(FunctionLiteral {
                parameters: &parameters,
                body: &return_body,
            });
            format!("({function})({values})")
        }
        (EmitPosition::Expression, EvaluatedYieldStorage::PackedTable) => {
            let values = join_evaluated_values(&evaluated_pairs);
            let return_body = format!("return {body}");
            let function = render_function_literal(FunctionLiteral {
                parameters: "gleam_eval_args",
                body: &return_body,
            });
            format!("({function})({{ {values} }})")
        }
    }
}

#[must_use]
fn is_local_variable(expression: &TypedExpr) -> bool {
    matches!(
        expression,
        TypedExpr::Var {
            constructor: ValueConstructor {
                variant: ValueConstructorVariant::LocalVariable { .. },
                ..
            },
            ..
        }
    )
}

fn collect_planned_arguments<'module>(
    arguments: &'module [CallArg<TypedExpr>],
    expressions: &mut Vec<&'module TypedExpr>,
    planned: &mut Vec<PlannedArgument>,
) {
    for argument in arguments {
        let kind = match parse_argument(&argument.value) {
            ParsedArgument::LiteralOptionNone => PlannedIntrinsicArg::LiteralOptionNone,
            ParsedArgument::LiteralOptionSome(inner) => {
                expressions.push(inner);
                PlannedIntrinsicArg::LiteralOptionSome
            }
            ParsedArgument::Expression(expression) => {
                expressions.push(expression);
                PlannedIntrinsicArg::Expression
            }
        };
        planned.push(PlannedArgument {
            kind,
            value_type: argument.value.type_(),
        });
    }
}

#[must_use]
fn intrinsic_member_target(expression: &TypedExpr) -> Option<IntrinsicKey<'_>> {
    match expression {
        TypedExpr::Var { constructor, .. } => match &constructor.variant {
            ValueConstructorVariant::ModuleFn { module, name, .. }
            | ValueConstructorVariant::ModuleConstant { module, name, .. } => Some(IntrinsicKey {
                module: module.as_str(),
                member: name.as_str(),
            }),
            ValueConstructorVariant::LocalVariable { .. }
            | ValueConstructorVariant::Record { .. } => None,
        },
        TypedExpr::ModuleSelect {
            module_name,
            label,
            constructor,
            ..
        } => match constructor {
            ModuleValueConstructor::Fn { module, name, .. } => Some(IntrinsicKey {
                module: module.as_str(),
                member: name.as_str(),
            }),
            ModuleValueConstructor::Constant { .. } => Some(IntrinsicKey {
                module: module_name.as_str(),
                member: label.as_str(),
            }),
            ModuleValueConstructor::Record { .. } => None,
        },
        TypedExpr::Int { .. }
        | TypedExpr::Float { .. }
        | TypedExpr::String { .. }
        | TypedExpr::Fn { .. }
        | TypedExpr::List { .. }
        | TypedExpr::Call { .. }
        | TypedExpr::BinOp { .. }
        | TypedExpr::RecordAccess { .. }
        | TypedExpr::PositionalAccess { .. }
        | TypedExpr::Tuple { .. }
        | TypedExpr::TupleIndex { .. }
        | TypedExpr::Todo { .. }
        | TypedExpr::Panic { .. }
        | TypedExpr::Echo { .. }
        | TypedExpr::BitArray { .. }
        | TypedExpr::RecordUpdate { .. }
        | TypedExpr::NegateBool { .. }
        | TypedExpr::NegateInt { .. }
        | TypedExpr::Case { .. }
        | TypedExpr::Block { .. }
        | TypedExpr::Pipeline { .. }
        | TypedExpr::Invalid { .. } => None,
    }
}

#[must_use]
pub(super) fn render_receiver(expression: &str) -> String {
    if is_luau_identifier(expression) {
        return expression.to_owned();
    }
    format!("({expression})")
}

#[must_use]
pub(super) fn render_member_suffix(name: &str) -> String {
    if is_luau_identifier(name) {
        return format!(".{name}");
    }
    format!("[{}]", quote_string(name))
}

#[must_use]
fn render_assignment_statement(assignment: AssignmentTarget<'_>) -> String {
    let suffix = match assignment.slot {
        AssignmentSlot::MemberSuffix(suffix) => Cow::Borrowed(suffix),
        AssignmentSlot::Index(key) => Cow::Owned(format!("[{key}]")),
    };
    if is_luau_identifier(assignment.receiver) {
        return format!("{}{suffix} = {}", assignment.receiver, assignment.value);
    }
    let body = format!(
        "local gleam_target = {}\ngleam_target{suffix} = {}",
        assignment.receiver, assignment.value
    );
    format!("do\n{}\nend", indent_lines(&body))
}

#[must_use]
fn render_assignment_expression(assignment: AssignmentTarget<'_>) -> String {
    let (parameters, suffix, arguments) = match assignment.slot {
        AssignmentSlot::MemberSuffix(suffix) => (
            "gleam_target, gleam_value",
            suffix,
            format!("{}, {}", assignment.receiver, assignment.value),
        ),
        AssignmentSlot::Index(key) => (
            "gleam_target, gleam_key, gleam_value",
            "[gleam_key]",
            format!("{}, {key}, {}", assignment.receiver, assignment.value),
        ),
    };
    let body = format!("gleam_target{suffix} = gleam_value\nreturn nil");
    let function = render_function_literal(FunctionLiteral {
        parameters,
        body: &body,
    });
    format!("({function})({arguments})")
}

#[must_use]
pub(super) fn render_assignment(
    assignment: AssignmentTarget<'_>,
    position: EmitPosition,
) -> String {
    match position {
        EmitPosition::Statement => render_assignment_statement(assignment),
        EmitPosition::Expression => render_assignment_expression(assignment),
    }
}

#[must_use]
pub(super) fn render_receiver_call_statement(call: ReceiverCall<'_>) -> String {
    if is_luau_identifier(call.receiver) {
        return format!("{}{}", call.receiver, call.call_suffix);
    }
    let body = format!(
        "local gleam_target = {}\ngleam_target{}",
        call.receiver, call.call_suffix
    );
    format!("do\n{}\nend", indent_lines(&body))
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(in crate::luau) fn try_lower_intrinsic_call(
        &mut self,
        function: &'module TypedExpr,
        arguments: &'module [CallArg<TypedExpr>],
        location: SrcSpan,
        return_type: Arc<Type>,
    ) -> Result<Option<String>, CompileModuleError> {
        let Some(key) = intrinsic_member_target(function) else {
            return Ok(None);
        };
        let Some(entry) = self.source.intrinsics.find(key) else {
            return Ok(None);
        };
        let site = CallSite {
            directive: entry.directive,
            position: EmitPosition::Expression,
            location,
            return_type,
        };
        match entry.lowering {
            IntrinsicLowering::Operands(intrinsic) => self
                .lower_intrinsic_call_in_position(intrinsic, arguments, &site)
                .map(Some),
            IntrinsicLowering::NativeReturns => {
                if function.module_function_name().is_none() {
                    return Err(self.refuse(location, LuauRefusal::NativeReturnsRequiresLiteral));
                }
                self.lower_native_returns_call(arguments, &site).map(Some)
            }
        }
    }

    pub(in crate::luau) fn try_lower_intrinsic_statement(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<Option<String>, CompileModuleError> {
        let Some(call) = self.lookup_intrinsic_call(expression) else {
            return Ok(None);
        };
        let intrinsic = match call.entry.lowering {
            IntrinsicLowering::Operands(intrinsic) => intrinsic,
            IntrinsicLowering::NativeReturns => return Ok(None),
        };
        match statement_form(intrinsic) {
            IntrinsicStatementForm::ExpressionOnly => return Ok(None),
            IntrinsicStatementForm::Statement | IntrinsicStatementForm::NilMutation => {}
        }
        let site = CallSite {
            directive: call.entry.directive,
            position: EmitPosition::Statement,
            location: call.location,
            return_type: call.return_type,
        };
        self.lower_intrinsic_call_in_position(intrinsic, call.arguments, &site)
            .map(Some)
    }

    pub(in crate::luau) fn try_lower_intrinsic_nil_statement(
        &mut self,
        expression: &'module TypedExpr,
        destination: &ValueDestination<'_, 'module>,
    ) -> Result<Option<String>, CompileModuleError> {
        let Some(call) = self.lookup_intrinsic_call(expression) else {
            return Ok(None);
        };
        let intrinsic = match call.entry.lowering {
            IntrinsicLowering::Operands(intrinsic) => intrinsic,
            IntrinsicLowering::NativeReturns => return Ok(None),
        };
        match statement_form(intrinsic) {
            IntrinsicStatementForm::NilMutation => {}
            IntrinsicStatementForm::ExpressionOnly | IntrinsicStatementForm::Statement => {
                return Ok(None);
            }
        }
        let site = CallSite {
            directive: call.entry.directive,
            position: EmitPosition::Statement,
            location: call.location,
            return_type: call.return_type,
        };
        let statement = self.lower_intrinsic_call_in_position(intrinsic, call.arguments, &site)?;
        let rendered = render_value_destination(destination, "nil");
        Ok(Some(format!("{statement}\n{rendered}")))
    }

    fn lookup_intrinsic_call(
        &self,
        expression: &'module TypedExpr,
    ) -> Option<IntrinsicCall<'module>> {
        let TypedExpr::Call {
            fun,
            arguments,
            location,
            ..
        } = expression
        else {
            return None;
        };
        let key = intrinsic_member_target(fun)?;
        let entry = self.source.intrinsics.find(key)?;
        Some(IntrinsicCall {
            entry,
            arguments,
            location: *location,
            return_type: expression.type_(),
        })
    }

    fn lower_intrinsic_call_in_position(
        &mut self,
        intrinsic: RobloxIntrinsic<'module>,
        arguments: &'module [CallArg<TypedExpr>],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let registers = intrinsic_call_registers(intrinsic, arguments.len());
        let yield_placement = match yield_position(intrinsic) {
            YieldPosition::NoYield => {
                let lowered = self.lower_arguments(arguments, registers, site.location)?;
                return self.render_intrinsic_without_yield(intrinsic, &lowered, site);
            }
            YieldPosition::Leading => EvaluatedYieldSide::Leading,
            YieldPosition::Trailing => EvaluatedYieldSide::Trailing,
        };
        self.lower_yielding_intrinsic_call(intrinsic, arguments, yield_placement, registers, site)
    }

    fn lower_yielding_intrinsic_call(
        &mut self,
        intrinsic: RobloxIntrinsic<'module>,
        arguments: &'module [CallArg<TypedExpr>],
        yield_placement: EvaluatedYieldSide,
        registers: usize,
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let split = match yield_placement {
            EvaluatedYieldSide::Leading => arguments.split_first(),
            EvaluatedYieldSide::Trailing => arguments.split_last(),
        };
        let Some((yield_argument, rest)) = split else {
            return Err(self.refuse_arity(ArityMismatch {
                location: site.location,
                directive: site.directive,
                expected: "at least 1",
                actual: 0,
            }));
        };
        if is_local_variable(&yield_argument.value) {
            let lowered = self.lower_arguments(rest, registers, site.location)?;
            return self.render_intrinsic_without_yield(intrinsic, &lowered, site);
        }
        self.lower_with_evaluated_yield(
            intrinsic,
            YieldCallParts {
                yield_argument,
                other_arguments: rest,
                yield_side: yield_placement,
                registers,
            },
            site,
        )
    }

    fn choose_evaluated_yield_storage(&self, evaluated_count: usize) -> EvaluatedYieldStorage {
        if evaluated_count > MAX_DIRECT_FUNCTION_PARAMS
            || self.active_frame_locals().saturating_add(evaluated_count) > SAFE_LOCAL_CEILING
        {
            return EvaluatedYieldStorage::PackedTable;
        }
        EvaluatedYieldStorage::DirectBindings
    }

    fn lower_with_evaluated_yield(
        &mut self,
        intrinsic: RobloxIntrinsic<'module>,
        parts: YieldCallParts<'module>,
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let mut expr_refs = Vec::with_capacity(parts.other_arguments.len().saturating_add(1));
        let mut planned = Vec::with_capacity(parts.other_arguments.len());
        match parts.yield_side {
            EvaluatedYieldSide::Leading => {
                expr_refs.push(&parts.yield_argument.value);
                collect_planned_arguments(parts.other_arguments, &mut expr_refs, &mut planned);
            }
            EvaluatedYieldSide::Trailing => {
                collect_planned_arguments(parts.other_arguments, &mut expr_refs, &mut planned);
                expr_refs.push(&parts.yield_argument.value);
            }
        }
        let lowered_exprs = self.lower_ordered_expressions(&expr_refs, parts.registers)?;
        let counts = OperandCounts {
            expected: expr_refs.len(),
            actual: lowered_exprs.len(),
            location: site.location,
        };
        let mut expr_iter = lowered_exprs.into_iter();
        let mut evaluated_pairs = Vec::with_capacity(counts.expected);
        let mut synthetic = Vec::with_capacity(planned.len());
        match parts.yield_side {
            EvaluatedYieldSide::Leading => {
                let yield_value = self.next_lowered_operand(&mut expr_iter, counts)?;
                evaluated_pairs.push(("_gleam_yield".to_owned(), yield_value));
                self.push_planned_synthetic_arguments(
                    planned,
                    &mut expr_iter,
                    counts,
                    &mut evaluated_pairs,
                    &mut synthetic,
                )?;
            }
            EvaluatedYieldSide::Trailing => {
                self.push_planned_synthetic_arguments(
                    planned,
                    &mut expr_iter,
                    counts,
                    &mut evaluated_pairs,
                    &mut synthetic,
                )?;
                let yield_value = self.next_lowered_operand(&mut expr_iter, counts)?;
                evaluated_pairs.push(("_gleam_yield".to_owned(), yield_value));
            }
        }
        let storage = self.choose_evaluated_yield_storage(evaluated_pairs.len());
        let lowered_synthetic = synthetic
            .into_iter()
            .map(|argument| LoweredArgument {
                value: match argument.value {
                    SyntheticArgumentValue::LiteralOptionNone => {
                        LoweredArgumentValue::LiteralOptionNone
                    }
                    SyntheticArgumentValue::LiteralOptionSome(slot) => {
                        let rendered = render_evaluated_slot(slot, storage);
                        LoweredArgumentValue::LiteralOptionSome(rendered)
                    }
                    SyntheticArgumentValue::Expression(slot) => {
                        LoweredArgumentValue::Expression(render_evaluated_slot(slot, storage))
                    }
                },
                value_type: argument.value_type,
            })
            .collect::<Vec<_>>();
        let body = self.render_intrinsic_without_yield(intrinsic, &lowered_synthetic, site)?;
        Ok(render_evaluated_yield_call(
            evaluated_pairs,
            body,
            site.position,
            storage,
        ))
    }

    fn push_planned_synthetic_arguments(
        &self,
        planned: Vec<PlannedArgument>,
        expr_iter: &mut std::vec::IntoIter<String>,
        counts: OperandCounts,
        evaluated_pairs: &mut Vec<(String, String)>,
        synthetic: &mut Vec<SyntheticArgument>,
    ) -> Result<(), CompileModuleError> {
        for (index, argument) in planned.into_iter().enumerate() {
            let value = match argument.kind {
                PlannedIntrinsicArg::LiteralOptionNone => SyntheticArgumentValue::LiteralOptionNone,
                PlannedIntrinsicArg::LiteralOptionSome => {
                    let direct_name = format!("gleam_arg_{index}");
                    let lowered = self.next_lowered_operand(expr_iter, counts)?;
                    evaluated_pairs.push((direct_name.clone(), lowered));
                    SyntheticArgumentValue::LiteralOptionSome(EvaluatedSlot {
                        direct_name,
                        table_index: evaluated_pairs.len(),
                    })
                }
                PlannedIntrinsicArg::Expression => {
                    let direct_name = format!("gleam_arg_{index}");
                    let lowered = self.next_lowered_operand(expr_iter, counts)?;
                    evaluated_pairs.push((direct_name.clone(), lowered));
                    SyntheticArgumentValue::Expression(EvaluatedSlot {
                        direct_name,
                        table_index: evaluated_pairs.len(),
                    })
                }
            };
            synthetic.push(SyntheticArgument {
                value,
                value_type: argument.value_type,
            });
        }
        Ok(())
    }

    fn lower_arguments(
        &mut self,
        arguments: &'module [CallArg<TypedExpr>],
        registers: usize,
        location: SrcSpan,
    ) -> Result<Vec<LoweredArgument>, CompileModuleError> {
        let mut expr_refs = Vec::with_capacity(arguments.len());
        let mut planned = Vec::with_capacity(arguments.len());
        collect_planned_arguments(arguments, &mut expr_refs, &mut planned);
        let lowered_exprs = self.lower_ordered_expressions(&expr_refs, registers)?;
        let counts = OperandCounts {
            expected: expr_refs.len(),
            actual: lowered_exprs.len(),
            location,
        };
        let mut expr_iter = lowered_exprs.into_iter();
        let mut lowered = Vec::with_capacity(planned.len());
        for argument in planned {
            let value = match argument.kind {
                PlannedIntrinsicArg::LiteralOptionNone => LoweredArgumentValue::LiteralOptionNone,
                PlannedIntrinsicArg::LiteralOptionSome => LoweredArgumentValue::LiteralOptionSome(
                    self.next_lowered_operand(&mut expr_iter, counts)?,
                ),
                PlannedIntrinsicArg::Expression => LoweredArgumentValue::Expression(
                    self.next_lowered_operand(&mut expr_iter, counts)?,
                ),
            };
            lowered.push(LoweredArgument {
                value,
                value_type: argument.value_type,
            });
        }
        Ok(lowered)
    }

    fn next_lowered_operand(
        &self,
        expr_iter: &mut std::vec::IntoIter<String>,
        counts: OperandCounts,
    ) -> Result<String, CompileModuleError> {
        expr_iter.next().ok_or_else(|| {
            self.refuse(
                counts.location,
                LuauRefusal::UnexpectedOperandCount {
                    expected: counts.expected,
                    actual: counts.actual,
                },
            )
        })
    }

    pub(super) fn render_intrinsic_without_yield(
        &mut self,
        intrinsic: RobloxIntrinsic<'module>,
        arguments: &[LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        match intrinsic {
            RobloxIntrinsic::Property(property) => {
                self.render_property_intrinsic(property, arguments, site)
            }
            RobloxIntrinsic::Method {
                name, return_kind, ..
            } => self.render_method(name, return_kind, arguments, site),
            RobloxIntrinsic::ZeroArity(zero_arity) => {
                self.render_zero_arity_intrinsic(zero_arity, arguments, site)
            }
            RobloxIntrinsic::GlobalCall { target, .. } => {
                Ok(self.render_global_call(target, arguments, site.position))
            }
            RobloxIntrinsic::TaskSpawn { function } => {
                self.render_task_spawn(function, arguments, site)
            }
            RobloxIntrinsic::TaskDelay => self.render_task_delay(arguments, site),
            RobloxIntrinsic::EventConnect { name } => self.render_event_connection(
                &render_member_suffix(name),
                ConnectionMethod::CONNECT,
                arguments,
                site,
            ),
            RobloxIntrinsic::EventOnce { name } => self.render_event_connection(
                &render_member_suffix(name),
                ConnectionMethod::ONCE,
                arguments,
                site,
            ),
            RobloxIntrinsic::EventWait { name, return_kind } => {
                self.render_event_wait(name, return_kind, arguments, site)
            }
            RobloxIntrinsic::PropertyChangedConnect { name } => {
                self.render_property_changed_connect(name, arguments, site)
            }
            RobloxIntrinsic::SignalConnect => {
                self.render_event_connection("", ConnectionMethod::CONNECT, arguments, site)
            }
            RobloxIntrinsic::SignalOnce => {
                self.render_event_connection("", ConnectionMethod::ONCE, arguments, site)
            }
            RobloxIntrinsic::SignalWait => self.render_signal_wait(arguments, site),
            RobloxIntrinsic::Narrowing(narrowing) => {
                self.render_narrowing_intrinsic(narrowing, arguments, site)
            }
            RobloxIntrinsic::Cell(cell) => self.render_cell_intrinsic(cell, arguments, site),
            RobloxIntrinsic::Operator(operator) => {
                self.render_operator_intrinsic(operator, arguments, site)
            }
            RobloxIntrinsic::InsertRecord(fields) => {
                self.render_record_insertion(fields, arguments, site)
            }
            RobloxIntrinsic::Pcall { yield_mode } => self.render_pcall(yield_mode, arguments, site),
            RobloxIntrinsic::Identity => self.render_identity(arguments, site),
            RobloxIntrinsic::Array(operation) => {
                Ok(self.render_array_operation(operation, arguments, site.position))
            }
        }
    }

    pub(super) fn expect_one_argument<'a>(
        &self,
        arguments: &'a [LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<&'a LoweredArgument, CompileModuleError> {
        let [first] = arguments else {
            return Err(self.refuse_arity(ArityMismatch {
                location: site.location,
                directive: site.directive,
                expected: "1",
                actual: arguments.len(),
            }));
        };
        Ok(first)
    }

    pub(super) fn expect_two_arguments<'a>(
        &self,
        arguments: &'a [LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<(&'a LoweredArgument, &'a LoweredArgument), CompileModuleError> {
        let [first, second] = arguments else {
            return Err(self.refuse_arity(ArityMismatch {
                location: site.location,
                directive: site.directive,
                expected: "2",
                actual: arguments.len(),
            }));
        };
        Ok((first, second))
    }

    pub(super) fn expect_three_arguments<'a>(
        &self,
        arguments: &'a [LoweredArgument],
        site: &CallSite<'module>,
    ) -> Result<ThreeArguments<'a>, CompileModuleError> {
        let [first, second, third] = arguments else {
            return Err(self.refuse_arity(ArityMismatch {
                location: site.location,
                directive: site.directive,
                expected: "3",
                actual: arguments.len(),
            }));
        };
        Ok(ThreeArguments {
            first,
            second,
            third,
        })
    }

    pub(super) fn refuse_arity(&self, mismatch: ArityMismatch<'_>) -> CompileModuleError {
        self.refuse(
            mismatch.location,
            LuauRefusal::InvalidRobloxIntrinsicArity {
                directive: mismatch.directive.to_owned(),
                expected: mismatch.expected.to_owned(),
                actual: mismatch.actual,
            },
        )
    }
}
