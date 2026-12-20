use std::cell::OnceCell;

use gleam_core::ast::{CallArg, Statement, TypedExpr, TypedFunction, TypedStatement};

use super::{
    DirectTailParameters, SelfTailTarget, classify_direct_tail_parameters,
    function_uses::ModuleFunctionUses,
    self_tail_call,
    while_loop::{NativeTailLoop, find_native_tail_loop, lower_inlined_tail_loop},
};
use crate::{
    CompileModuleError,
    luau::{
        lower::{ModuleEmitter, statements::ValueDestination},
        module_model::{MAX_DIRECT_TAIL_LOOP_ARITY, ModuleSource},
    },
};

pub(in crate::luau::lower) struct InlineTailHelper<'module> {
    helper: &'module TypedFunction,
    native_loop: NativeTailLoop<'module>,
    caller_prefix: &'module [TypedStatement],
    caller_tail: &'module TypedExpr,
    arguments: &'module [CallArg<TypedExpr>],
}

pub(in crate::luau::lower) fn select_inline_tail_helper<'module>(
    source: &ModuleSource<'module>,
    caller: &'module TypedFunction,
    uses: &OnceCell<ModuleFunctionUses<'module>>,
) -> Option<InlineTailHelper<'module>> {
    let (Statement::Expression(caller_tail), caller_prefix) =
        caller.body.as_slice().split_last()?
    else {
        return None;
    };
    let module = source.module.name.as_str();
    let (name, arguments) = self_tail_call(module, caller_tail)?;
    let helper = source
        .module
        .ast
        .definitions
        .functions
        .iter()
        .find(|function| {
            function
                .name
                .as_ref()
                .is_some_and(|(_, function_name)| function_name.as_str() == name)
        })?;
    let arity = helper.arguments.len();
    if !helper.publicity.is_private()
        || helper.external_javascript.is_some()
        || helper.external_erlang.is_some()
        || arity == 0
        || arity > MAX_DIRECT_TAIL_LOOP_ARITY
        || arity != arguments.len()
    {
        return None;
    }
    let target = SelfTailTarget {
        module_name: module,
        function_name: name,
    };
    match classify_direct_tail_parameters(target, helper) {
        DirectTailParameters::FreshEachIteration => return None,
        DirectTailParameters::ReuseLoopSlots => {}
    }
    let native_loop = find_native_tail_loop(helper, target)?;
    let module_uses = uses.get_or_init(|| ModuleFunctionUses::read(&source.module.ast));
    if module_uses.count(name) != 2 {
        return None;
    }
    Some(InlineTailHelper {
        helper,
        native_loop,
        caller_prefix,
        caller_tail,
        arguments,
    })
}

pub(in crate::luau::lower) fn lower_inline_tail_caller<'module>(
    emitter: &mut ModuleEmitter<'module, '_>,
    inline: &InlineTailHelper<'module>,
) -> Result<String, CompileModuleError> {
    let mut lines = Vec::with_capacity(inline.caller_prefix.len().saturating_add(1));
    for statement in inline.caller_prefix {
        lines.push(emitter.lower_statement_for_effects(statement)?);
    }
    match lower_inlined_tail_loop(
        emitter,
        &inline.native_loop,
        inline.helper,
        inline.arguments,
    )? {
        Some(body) => lines.push(body),
        None => {
            lines
                .push(emitter.lower_value_statement(inline.caller_tail, ValueDestination::Return)?);
        }
    }
    Ok(lines.join("\n"))
}
