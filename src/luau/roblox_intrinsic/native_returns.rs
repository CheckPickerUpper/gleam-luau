use gleam_core::ast::{CallArg, TypedExpr};

use super::{
    IntrinsicKey,
    lower::{ArityMismatch, CallSite},
    spec::{
        ArityRule, GlobalCallTarget, IntrinsicDeclaration, IntrinsicLowering,
        IntrinsicParseOutcome, RobloxIntrinsic, SPEC_OPERATOR, YieldMode, index_intrinsic,
        render_global_call_target,
    },
};
use crate::{CompileModuleError, luau::lower::ModuleEmitter};

pub(in crate::luau) fn emits_intrinsic_member(declaration: IntrinsicDeclaration<'_>) -> bool {
    !matches!(
        parse_native_returns(declaration),
        Some(IntrinsicParseOutcome::Intrinsic(_))
    )
}

pub(super) fn parse_native_returns(
    declaration: IntrinsicDeclaration<'_>,
) -> Option<IntrinsicParseOutcome<'_>> {
    if declaration.specifier == SPEC_OPERATOR && declaration.target == "native_returns" {
        return Some(index_intrinsic(
            declaration,
            IntrinsicLowering::NativeReturns,
            ArityRule::Exact(1),
        ));
    }
    None
}

impl<'module> ModuleEmitter<'module, '_> {
    pub(super) fn lower_native_returns_call(
        &mut self,
        arguments: &'module [CallArg<TypedExpr>],
        site: &CallSite<'module>,
    ) -> Result<String, CompileModuleError> {
        let [callback] = arguments else {
            return Err(self.refuse_arity(ArityMismatch {
                location: site.location,
                directive: site.directive,
                expected: "1",
                actual: arguments.len(),
            }));
        };
        self.lower_native_returns(&callback.value)
    }

    pub(in crate::luau) fn native_return_tail_call(
        &self,
        expression: &'module TypedExpr,
    ) -> Option<String> {
        let TypedExpr::Call { fun, arguments, .. } = expression else {
            return None;
        };
        let [] = arguments.as_slice() else {
            return None;
        };
        let (module, member) = fun.module_function_name()?;
        let entry = self.source.intrinsics.find(IntrinsicKey {
            module: module.as_str(),
            member: member.as_str(),
        })?;
        let IntrinsicLowering::Operands(RobloxIntrinsic::GlobalCall {
            target: target @ GlobalCallTarget {
                namespace: Some(_), ..
            },
            yield_mode: YieldMode::Synchronous,
        }) = entry.lowering
        else {
            return None;
        };
        Some(format!("{}()", render_global_call_target(target)))
    }
}
