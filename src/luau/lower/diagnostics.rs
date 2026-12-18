use std::sync::Arc;

use camino::Utf8Path;
use gleam_core::{ast::TypedExpr, build::Module, type_::Type};
use src_span::SrcSpan;

use super::{ModuleEmitter, expression_order::tail_hoisting_for};
use crate::{
    CompileModuleError, LuauRefusal,
    luau::{
        shared_runtime::{RuntimeFunction, runtime_function_name},
        syntax::{LuauCall, indent_lines, quote_string, render_single_value_call},
    },
};

#[derive(Clone, Copy)]
pub(super) struct RuntimeFailure {
    kind: &'static str,
    default_message: &'static str,
}

pub(super) const RUNTIME_FAILURE_LET_ASSERT: RuntimeFailure = RuntimeFailure {
    kind: "let assert",
    default_message: "Pattern match failed, no pattern matched the value.",
};

pub(super) const RUNTIME_FAILURE_ASSERT: RuntimeFailure = RuntimeFailure {
    kind: "assert",
    default_message: "Assertion failed.",
};

pub(super) const RUNTIME_FAILURE_PANIC: RuntimeFailure = RuntimeFailure {
    kind: "panic",
    default_message: "`panic` expression evaluated.",
};

pub(super) const RUNTIME_FAILURE_TODO: RuntimeFailure = RuntimeFailure {
    kind: "todo",
    default_message: "`todo` expression evaluated. This code has not yet been implemented.",
};

pub(super) struct EchoExpression<'module> {
    pub(super) expression: Option<&'module TypedExpr>,
    pub(super) message: Option<&'module TypedExpr>,
    pub(super) type_: Arc<Type>,
    pub(super) location: SrcSpan,
}

#[derive(Clone, Copy)]
pub(super) struct FailureCheck<'a> {
    pub(super) unmatched: &'a str,
    pub(super) failure: &'a str,
}

impl<'module> ModuleEmitter<'module, '_> {
    fn source_location(&self, location: SrcSpan) -> String {
        let module = self.source.module;
        let line = module
            .ast
            .type_info
            .line_numbers
            .line_number(location.start);
        let path = diagnostic_source_path(module, self.source.project_root);
        format!("{path}:{line}")
    }

    pub(super) fn lower_runtime_failure(
        &mut self,
        failure: RuntimeFailure,
        message: Option<&'module TypedExpr>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let prefix = format!("{}: {}: ", self.source_location(location), failure.kind);
        let message = match message {
            Some(message) => self.with_expression_registers(4, |emitter| {
                Ok(format!(
                    "{} .. {}",
                    quote_string(&prefix),
                    emitter.lower_expression(message)?,
                ))
            })?,
            None => quote_string(&format!("{prefix}{}", failure.default_message)),
        };
        Ok(format!("error({message}, 0)"))
    }

    pub(super) fn lower_echo(
        &mut self,
        value: &str,
        message: Option<&'module TypedExpr>,
        type_: Arc<Type>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let function = RuntimeFunction::Echo;
        self.runtime_functions.insert(function);
        let message = match message {
            Some(message) => self.lower_expression(message)?,
            None => "nil".to_owned(),
        };
        let location = quote_string(&self.source_location(location));
        let shape = self.lower_type_shape(type_);
        Ok(render_single_value_call(LuauCall {
            function: runtime_function_name(function),
            arguments: &format!("{value}, {message}, {location}, {shape}"),
        }))
    }

    pub(super) fn lower_echo_expression(
        &mut self,
        echo: EchoExpression<'module>,
    ) -> Result<String, CompileModuleError> {
        let EchoExpression {
            expression,
            message,
            type_,
            location,
        } = echo;
        let Some(expression) = expression else {
            return Err(self.refuse(location, LuauRefusal::EchoWithoutPipelineValue));
        };
        let Some(message_expr) = message else {
            let value =
                self.with_expression_registers(4, |emitter| emitter.lower_expression(expression))?;
            return self.lower_echo(&value, None, type_, location);
        };
        self.lower_ordered_with_tail(
            &[expression],
            tail_hoisting_for(
                message_expr,
                self.expression_depth(),
                self.frame_budget().with_extra_registers(4),
            ),
            4,
            |emitter, lowered| {
                let [value] = lowered.as_slice() else {
                    return Err(emitter.refuse(
                        location,
                        LuauRefusal::UnexpectedOperandCount {
                            expected: 1,
                            actual: lowered.len(),
                        },
                    ));
                };
                emitter.lower_echo(value, Some(message_expr), type_, location)
            },
        )
    }
}

pub(super) fn render_failure_check(check: FailureCheck<'_>) -> String {
    format!(
        "if {} then\n{}\nend",
        check.unmatched,
        indent_lines(check.failure),
    )
}

fn diagnostic_source_path(module: &Module, project_root: Option<&Utf8Path>) -> String {
    let path = module.input_path.as_path();
    let Some(root) = project_root else {
        return path.as_str().to_owned();
    };
    for (parents, ancestor) in root.ancestors().enumerate() {
        if let Ok(relative) = path.strip_prefix(ancestor) {
            return format!("{}{relative}", "../".repeat(parents));
        }
    }
    format!("{}:src/{}.gleam", module.ast.type_info.package, module.name)
}
