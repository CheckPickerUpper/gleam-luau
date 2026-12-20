use gleam_core::{
    ast::{
        AssignmentKind, Pattern, Statement, TypedExpr, TypedFunction, TypedPattern, TypedStatement,
    },
    type_::ValueConstructorVariant,
};

use super::{DirectTailParameters, SelfTailTarget, self_tail_call};
use crate::luau::equality::has_scalar_equality;

pub(in crate::luau::lower) fn classify_direct_tail_parameters(
    target: SelfTailTarget<'_>,
    function: &TypedFunction,
) -> DirectTailParameters {
    if function
        .arguments
        .iter()
        .all(|argument| has_scalar_equality(&argument.type_))
        && function
            .body
            .as_slice()
            .iter()
            .all(|statement| statement_allows_parameter_reuse(target, statement))
    {
        return DirectTailParameters::ReuseLoopSlots;
    }
    DirectTailParameters::FreshEachIteration
}

fn statement_allows_parameter_reuse(
    target: SelfTailTarget<'_>,
    statement: &TypedStatement,
) -> bool {
    match statement {
        Statement::Expression(expression) => expression_allows_parameter_reuse(target, expression),
        Statement::Assignment(assignment) => match assignment.kind {
            AssignmentKind::Let | AssignmentKind::Generated => {
                pattern_allows_parameter_reuse(&assignment.pattern)
                    && expression_allows_parameter_reuse(target, &assignment.value)
            }
            AssignmentKind::Assert { .. } => false,
        },
        Statement::Assert(_) | Statement::Use(_) => false,
    }
}

fn expression_allows_parameter_reuse(target: SelfTailTarget<'_>, expression: &TypedExpr) -> bool {
    match expression {
        TypedExpr::Int { .. } | TypedExpr::Float { .. } | TypedExpr::String { .. } => true,
        TypedExpr::Var { constructor, .. } => match &constructor.variant {
            ValueConstructorVariant::LocalVariable { .. }
            | ValueConstructorVariant::Record { arity: 0, .. } => true,
            ValueConstructorVariant::Record { .. }
            | ValueConstructorVariant::ModuleFn { .. }
            | ValueConstructorVariant::ModuleConstant { .. } => false,
        },
        TypedExpr::Block { statements, .. } => statements
            .as_slice()
            .iter()
            .all(|statement| statement_allows_parameter_reuse(target, statement)),
        TypedExpr::Call { .. } => {
            let Some((name, arguments)) = self_tail_call(target.module_name, expression) else {
                return false;
            };
            name == target.function_name
                && arguments
                    .iter()
                    .all(|argument| expression_allows_parameter_reuse(target, &argument.value))
        }
        TypedExpr::BinOp { left, right, .. } => {
            expression_allows_parameter_reuse(target, left)
                && expression_allows_parameter_reuse(target, right)
        }
        TypedExpr::Case {
            subjects, clauses, ..
        } => {
            subjects
                .iter()
                .all(|subject| expression_allows_parameter_reuse(target, subject))
                && clauses.iter().all(|clause| {
                    clause.guard.is_none()
                        && clause
                            .patterns()
                            .flatten()
                            .all(pattern_allows_parameter_reuse)
                        && expression_allows_parameter_reuse(target, &clause.then)
                })
        }
        TypedExpr::Tuple { elements, .. } => elements
            .iter()
            .all(|element| expression_allows_parameter_reuse(target, element)),
        TypedExpr::NegateBool { value, .. } | TypedExpr::NegateInt { value, .. } => {
            expression_allows_parameter_reuse(target, value)
        }
        TypedExpr::Fn { .. }
        | TypedExpr::Pipeline { .. }
        | TypedExpr::List { .. }
        | TypedExpr::RecordAccess { .. }
        | TypedExpr::PositionalAccess { .. }
        | TypedExpr::ModuleSelect { .. }
        | TypedExpr::TupleIndex { .. }
        | TypedExpr::Todo { .. }
        | TypedExpr::Panic { .. }
        | TypedExpr::Echo { .. }
        | TypedExpr::BitArray { .. }
        | TypedExpr::RecordUpdate { .. }
        | TypedExpr::Invalid { .. } => false,
    }
}

fn pattern_allows_parameter_reuse(pattern: &TypedPattern) -> bool {
    match pattern {
        Pattern::Int { .. }
        | Pattern::Float { .. }
        | Pattern::String { .. }
        | Pattern::Variable { .. }
        | Pattern::Discard { .. } => true,
        Pattern::Assign { pattern, .. } => pattern_allows_parameter_reuse(pattern),
        Pattern::Constructor { arguments, .. } => arguments
            .iter()
            .all(|argument| pattern_allows_parameter_reuse(&argument.value)),
        Pattern::Tuple { elements, .. } => elements.iter().all(pattern_allows_parameter_reuse),
        Pattern::BitArraySize(_)
        | Pattern::List { .. }
        | Pattern::BitArray { .. }
        | Pattern::StringPrefix { .. }
        | Pattern::Invalid { .. } => false,
    }
}
