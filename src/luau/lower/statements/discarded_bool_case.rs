use gleam_core::ast::{Statement, TypedExpr, TypedStatement};

use crate::{
    CompileModuleError,
    luau::{
        lower::{
            ModuleEmitter,
            register_budget::{estimate_case_demand, match_inline_bool_case},
        },
        module_model::MAX_SYNTAX_DEPTH,
        syntax::indent_lines,
        variant_representation::variant_constructor,
    },
};

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) fn try_lower_discarded_bool_case(
        &mut self,
        expression: &'module TypedExpr,
    ) -> Result<Option<String>, CompileModuleError> {
        let TypedExpr::Case {
            subjects,
            clauses,
            compiled_case,
            location,
            ..
        } = expression
        else {
            return Ok(None);
        };
        let Some((subject, indices)) = match_inline_bool_case(subjects, compiled_case) else {
            return Ok(None);
        };
        let when_true = self.case_clause(clauses, indices.when_true_index, *location)?;
        let when_false = self.case_clause(clauses, indices.when_false_index, *location)?;
        let (Some(true_statements), Some(false_statements)) = (
            nil_branch_statements(&when_true.then),
            nil_branch_statements(&when_false.then),
        ) else {
            return Ok(None);
        };
        if self.syntax_depth.saturating_add(1) >= MAX_SYNTAX_DEPTH
            || !self.can_inline_demand(estimate_case_demand(subjects, clauses, compiled_case))
        {
            return Ok(None);
        }

        self.without_hoisting(|emitter| {
            emitter.with_syntax_depth(1, |emitter| {
                let condition = emitter.lower_expression(subject)?;
                let true_body =
                    indent_lines(&emitter.lower_discarded_case_branch(true_statements)?);
                if false_statements.is_empty() {
                    return Ok(format!("if {condition} then\n{true_body}\nend"));
                }
                let false_body =
                    indent_lines(&emitter.lower_discarded_case_branch(false_statements)?);
                Ok(format!(
                    "if {condition} then\n{true_body}\nelse\n{false_body}\nend"
                ))
            })
        })
        .map(Some)
    }

    fn lower_discarded_case_branch(
        &mut self,
        statements: &'module [TypedStatement],
    ) -> Result<String, CompileModuleError> {
        self.with_scoped_budget(|emitter| {
            let lines = statements
                .iter()
                .map(|statement| emitter.lower_statement_for_effects(statement))
                .collect::<Result<Vec<_>, _>>()?;
            Ok(lines.join("\n"))
        })
    }
}

fn nil_branch_statements(expression: &TypedExpr) -> Option<&[TypedStatement]> {
    let result;
    let effects;
    if let TypedExpr::Block { statements, .. } = expression {
        let (Statement::Expression(value), preceding) = statements.as_slice().split_last()? else {
            return None;
        };
        result = value;
        effects = preceding;
    } else {
        result = expression;
        effects = &[];
    }
    let constructor = variant_constructor(result)?;
    if constructor.arity == 0 && constructor.type_.is_nil() {
        return Some(effects);
    }
    None
}
