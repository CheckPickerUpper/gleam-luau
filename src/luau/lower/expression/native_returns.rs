use gleam_core::ast::{FunctionLiteralKind, Statement, TypedExpr, TypedStatement};

use super::{ModuleEmitter, lower_function_parameter_form};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{
        lower::register_budget::SAFE_REGISTER_CEILING,
        module_model::{FunctionParameterForm, MAX_DIRECT_FUNCTION_PARAMS},
    },
};

struct NativeReturnValues<'module> {
    first: &'module TypedExpr,
    middle: &'module [TypedExpr],
    last: &'module TypedExpr,
}

struct NativeCallbackBody<'module> {
    leading: &'module [TypedStatement],
    returns: NativeReturnValues<'module>,
}

fn native_callback_body(body: &[TypedStatement]) -> Result<NativeCallbackBody<'_>, LuauRefusal> {
    let Some((Statement::Expression(TypedExpr::Tuple { elements, .. }), leading)) =
        body.split_last()
    else {
        return Err(LuauRefusal::NativeReturnsRequiresTuple);
    };
    let [first, middle @ .., last] = elements.as_slice() else {
        return Err(LuauRefusal::NativeReturnsRequiresTuple);
    };
    Ok(NativeCallbackBody {
        leading,
        returns: NativeReturnValues {
            first,
            middle,
            last,
        },
    })
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(in crate::luau) fn lower_native_returns(
        &mut self,
        callback: &'module TypedExpr,
    ) -> Result<String, CompileModuleError> {
        let location = callback.location();
        let TypedExpr::Fn {
            kind: FunctionLiteralKind::Anonymous { .. },
            arguments,
            body,
            ..
        } = callback
        else {
            return Err(self.refuse(location, LuauRefusal::NativeReturnsRequiresLiteral));
        };
        let FunctionParameterForm::Direct { header, .. } = lower_function_parameter_form(arguments)
        else {
            return Err(self.refuse(
                location,
                LuauRefusal::NativeReturnsTooManyParameters {
                    actual: arguments.len(),
                    maximum: MAX_DIRECT_FUNCTION_PARAMS,
                },
            ));
        };
        let body = native_callback_body(body.as_slice())
            .map_err(|reason| self.refuse(location, reason))?;
        self.with_syntax_depth(2, |emitter| {
            emitter.lower_direct_function_literal(arguments, &header, |emitter| {
                emitter.lower_native_callback_body(&body)
            })
        })
    }

    fn lower_native_callback_body(
        &mut self,
        body: &NativeCallbackBody<'module>,
    ) -> Result<String, CompileModuleError> {
        let mut statements = Vec::with_capacity(body.leading.len().saturating_add(1));
        for statement in body.leading {
            statements.push(self.lower_statement_for_effects(statement)?);
        }
        statements.push(self.lower_with_scoped_hoisting(|emitter| {
            emitter.lower_native_return_values(&body.returns)
        })?);
        Ok(statements.join("\n"))
    }

    fn lower_native_return_values(
        &mut self,
        values: &NativeReturnValues<'module>,
    ) -> Result<String, CompileModuleError> {
        let count = values.middle.len().saturating_add(2);
        let registers = count.saturating_add(4);
        let budget = self.frame_budget();
        if budget
            .active_locals()
            .saturating_add(budget.reserved_expression_registers())
            .saturating_add(registers)
            > SAFE_REGISTER_CEILING
        {
            return Err(self.refuse(
                values.last.location(),
                LuauRefusal::NativeReturnsTooWide {
                    values: count,
                    active_locals: budget.active_locals(),
                    limit: SAFE_REGISTER_CEILING,
                },
            ));
        }
        let mut expressions = Vec::with_capacity(count);
        expressions.push(values.first);
        expressions.extend(values.middle);
        if let Some(native_tail) = self.native_return_tail_call(values.last) {
            let mut expressions = self.lower_ordered_expressions(&expressions, registers)?;
            expressions.push(native_tail);
            return Ok(format!("return {}", expressions.join(", ")));
        }
        expressions.push(values.last);
        let mut expressions = self.lower_ordered_expressions(&expressions, registers)?;
        let Some(last) = expressions.last_mut() else {
            return Err(self.refuse(
                values.last.location(),
                LuauRefusal::UnexpectedOperandCount {
                    expected: count,
                    actual: 0,
                },
            ));
        };
        *last = format!("({last})");
        Ok(format!("return {}", expressions.join(", ")))
    }
}
