use gleam_core::ast::{BinOp, CallArg, Statement, TypedExpr, TypedFunction, TypedStatement};

use super::{
    SelfTailLoop, SelfTailLoopStorage, SelfTailTarget, TailParameterSlot, bind_reusable_parameters,
    function_uses::count_self_uses, lower_reusable_parameter_update,
    parameter_rebinding::try_lower_in_place_iteration, render_tail_slot_names, reusable_tail_slots,
    self_tail_call,
};
use crate::{
    CompileModuleError,
    luau::{
        lower::{
            ModuleEmitter,
            frame_bindings::FrameBindings,
            register_budget::{
                BudgetSnapshot, RegisterDemand, estimate_case_demand, fits_frame_budget,
                match_inline_bool_case,
            },
            statements::ValueDestination,
        },
        module_model::MAX_SYNTAX_DEPTH,
        syntax::indent_lines,
    },
};

pub(in crate::luau::lower) struct NativeTailLoop<'module> {
    condition: &'module TypedExpr,
    predicate: LoopPredicate,
    iteration: TailIteration<'module>,
    exit: &'module TypedExpr,
    demand: RegisterDemand,
}

enum LoopPredicate {
    Truth,
    Negation,
    Equals(bool),
    DiffersFrom(bool),
}

struct TailIteration<'module> {
    statements: &'module [TypedStatement],
    arguments: &'module [CallArg<TypedExpr>],
}

fn find_tail_iteration<'module>(
    expression: &'module TypedExpr,
    target: SelfTailTarget<'_>,
) -> Option<TailIteration<'module>> {
    let terminal;
    let preceding;
    if let TypedExpr::Block { statements, .. } = expression {
        let (Statement::Expression(last), prefix) = statements.as_slice().split_last()? else {
            return None;
        };
        terminal = last;
        preceding = prefix;
    } else {
        terminal = expression;
        preceding = &[];
    }
    let (name, arguments) = self_tail_call(target.module_name, terminal)?;
    if name != target.function_name {
        return None;
    }
    Some(TailIteration {
        statements: preceding,
        arguments,
    })
}

pub(in crate::luau::lower) fn find_native_tail_loop<'module>(
    function: &'module TypedFunction,
    target: SelfTailTarget<'_>,
) -> Option<NativeTailLoop<'module>> {
    let [
        Statement::Expression(TypedExpr::Case {
            subjects,
            clauses,
            compiled_case,
            ..
        }),
    ] = function.body.as_slice()
    else {
        return None;
    };
    let (condition, indices) = match_inline_bool_case(subjects, compiled_case)?;
    let when_true = &clauses.get(indices.when_true_index)?.then;
    let when_false = &clauses.get(indices.when_false_index)?.then;
    let (iteration, exit, repeats_on) = match (
        find_tail_iteration(when_true, target),
        find_tail_iteration(when_false, target),
    ) {
        (Some(iteration), None) => (iteration, when_false, true),
        (None, Some(iteration)) => (iteration, when_true, false),
        (Some(_), Some(_)) | (None, None) => return None,
    };
    if count_self_uses(function, target) != 1
        || iteration.arguments.len() != function.arguments.len()
    {
        return None;
    }
    let predicate = match condition {
        TypedExpr::NegateBool { .. }
        | TypedExpr::BinOp {
            operator:
                BinOp::Eq
                | BinOp::NotEq
                | BinOp::LtInt
                | BinOp::LtEqInt
                | BinOp::LtFloat
                | BinOp::LtEqFloat
                | BinOp::GtInt
                | BinOp::GtEqInt
                | BinOp::GtFloat
                | BinOp::GtEqFloat,
            ..
        } => {
            if repeats_on {
                LoopPredicate::Truth
            } else {
                LoopPredicate::Negation
            }
        }
        TypedExpr::Int { .. }
        | TypedExpr::Float { .. }
        | TypedExpr::String { .. }
        | TypedExpr::Var { .. }
        | TypedExpr::Block { .. }
        | TypedExpr::Pipeline { .. }
        | TypedExpr::Fn { .. }
        | TypedExpr::List { .. }
        | TypedExpr::Call { .. }
        | TypedExpr::BinOp { .. }
        | TypedExpr::Case { .. }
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
        | TypedExpr::NegateInt { .. }
        | TypedExpr::Invalid { .. } => {
            if repeats_on == indices.checked_value {
                LoopPredicate::Equals(indices.checked_value)
            } else {
                LoopPredicate::DiffersFrom(indices.checked_value)
            }
        }
    };
    Some(NativeTailLoop {
        condition,
        predicate,
        iteration,
        exit,
        demand: estimate_case_demand(subjects, clauses, compiled_case),
    })
}

fn fits_native_tail_loop(
    native_loop: &NativeTailLoop<'_>,
    budget: BudgetSnapshot,
    syntax_depth: usize,
) -> bool {
    syntax_depth.saturating_add(1) < MAX_SYNTAX_DEPTH
        && fits_frame_budget(budget, native_loop.demand)
}

impl<'module> SelfTailLoop<'module> {
    pub(in crate::luau::lower) fn try_lower_native_body(
        &self,
        emitter: &mut ModuleEmitter<'module, '_>,
        function: &'module TypedFunction,
    ) -> Result<Option<String>, CompileModuleError> {
        let slots = match &self.storage {
            SelfTailLoopStorage::ReusableParameters { slots } => slots,
            SelfTailLoopStorage::ZeroArity
            | SelfTailLoopStorage::FreshParameters { .. }
            | SelfTailLoopStorage::PackedTable { .. } => return Ok(None),
        };
        let target = SelfTailTarget {
            module_name: emitter.source.module.name.as_str(),
            function_name: self.target,
        };
        let Some(native_loop) = find_native_tail_loop(function, target) else {
            return Ok(None);
        };
        if !fits_native_tail_loop(&native_loop, emitter.frame_budget(), emitter.syntax_depth) {
            return Ok(None);
        }
        lower_native_tail_loop(emitter, &native_loop, slots).map(Some)
    }
}

pub(in crate::luau::lower) fn lower_inlined_tail_loop<'module>(
    emitter: &mut ModuleEmitter<'module, '_>,
    native_loop: &NativeTailLoop<'module>,
    helper: &'module TypedFunction,
    arguments: &'module [CallArg<TypedExpr>],
) -> Result<Option<String>, CompileModuleError> {
    let slots = reusable_tail_slots(emitter.current_scope_id, helper.arguments.len());
    if !fits_native_tail_loop(
        native_loop,
        emitter.frame_budget().with_extra_locals(slots.len()),
        emitter.syntax_depth.saturating_add(1),
    ) {
        return Ok(None);
    }
    emitter
        .with_scoped_budget(|emitter| {
            emitter.with_syntax_depth(1, |emitter| {
                let names = render_tail_slot_names(slots.iter().copied());
                let initialization =
                    emitter.lower_fresh_bindings_with_hoisting(&names, slots.len(), |emitter| {
                        emitter.lower_call_arguments(arguments)
                    })?;
                emitter.bindings = FrameBindings::empty();
                bind_reusable_parameters(emitter, &helper.arguments, &slots);
                let body = lower_native_tail_loop(emitter, native_loop, &slots)?;
                Ok(format!(
                    "do\n{}\nend",
                    indent_lines(&format!("{initialization}\n{body}")),
                ))
            })
        })
        .map(Some)
}

fn lower_native_tail_loop<'module>(
    emitter: &mut ModuleEmitter<'module, '_>,
    native_loop: &NativeTailLoop<'module>,
    slots: &[TailParameterSlot],
) -> Result<String, CompileModuleError> {
    let (condition, iteration) = emitter.with_syntax_depth(1, |emitter| {
        let subject =
            emitter.without_hoisting(|emitter| emitter.lower_expression(native_loop.condition))?;
        let condition = match native_loop.predicate {
            LoopPredicate::Truth => subject,
            LoopPredicate::Negation => format!("not ({subject})"),
            LoopPredicate::Equals(value) => format!("({subject}) == {value}"),
            LoopPredicate::DiffersFrom(value) => format!("({subject}) ~= {value}"),
        };
        let iteration = emitter.with_scoped_budget(|emitter| {
            if let Some(body) = try_lower_in_place_iteration(
                emitter,
                native_loop.iteration.statements,
                slots,
                native_loop.iteration.arguments,
            )? {
                return Ok(body);
            }
            let mut lines =
                Vec::with_capacity(native_loop.iteration.statements.len().saturating_add(1));
            for statement in native_loop.iteration.statements {
                lines.push(emitter.lower_statement_for_effects(statement)?);
            }
            let update =
                emitter.lower_with_scoped_hoisting(
                    |emitter| match lower_reusable_parameter_update(
                        emitter,
                        slots,
                        native_loop.iteration.arguments,
                    )? {
                        Some(assignment) => Ok(assignment),
                        None => Ok(String::new()),
                    },
                )?;
            if !update.is_empty() {
                lines.push(update);
            }
            Ok(lines.join("\n"))
        })?;
        Ok((condition, iteration))
    })?;
    let exit = emitter.lower_value_statement(native_loop.exit, ValueDestination::Return)?;
    Ok(format!(
        "while {condition} do\n{}\nend\n{exit}",
        indent_lines(&iteration),
    ))
}
