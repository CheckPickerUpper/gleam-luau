mod emit_events;
mod emit_member;
mod insert_record;
mod lower;
mod marshal;
mod native_returns;
pub(super) mod runtime;
pub(crate) mod spec;
mod specialize;

use std::collections::{BTreeMap, btree_map::Entry};

use gleam_core::{
    ast::{Constant, TypedConstant},
    build::Module,
    type_::ValueConstructorVariant,
};

pub(super) use native_returns::emits_intrinsic_member;
use spec::IndexedIntrinsic;
pub(super) use spec::{IntrinsicDeclaration, IntrinsicParseOutcome, parse_roblox_intrinsic};
pub(crate) use spec::{
    SPEC_CALLBACK_SET, SPEC_ENUM_PREFIX, SPEC_EVENT_CONNECT, SPEC_EVENT_ONCE, SPEC_EVENT_WAIT,
    SPEC_EVENT_WAIT_TUPLE, SPEC_GET, SPEC_GET_ARRAY, SPEC_GET_OPTION, SPEC_METHOD,
    SPEC_METHOD_ARRAY, SPEC_METHOD_OPTION, SPEC_METHOD_TUPLE, SPEC_NEW, SPEC_SERVICE, SPEC_SET,
    SPEC_SET_OPTION, SPEC_YIELD_METHOD, SPEC_YIELD_METHOD_ARRAY, SPEC_YIELD_METHOD_OPTION,
    SPEC_YIELD_METHOD_TUPLE,
};

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub(in crate::luau) struct IntrinsicKey<'module> {
    pub(in crate::luau) module: &'module str,
    pub(in crate::luau) member: &'module str,
}

pub(super) struct RobloxIntrinsicIndex<'module> {
    entries: BTreeMap<IntrinsicKey<'module>, IndexedIntrinsic<'module>>,
}

impl<'module> RobloxIntrinsicIndex<'module> {
    #[must_use]
    pub(super) fn from_modules(modules: impl IntoIterator<Item = &'module Module>) -> Self {
        let modules = modules.into_iter().collect::<Vec<_>>();
        let mut entries = BTreeMap::new();
        for &module in &modules {
            for function in &module.ast.definitions.functions {
                let Some((_, function_name)) = &function.name else {
                    continue;
                };
                let Some((specifier, target, _)) = &function.external_javascript else {
                    continue;
                };
                match parse_roblox_intrinsic(IntrinsicDeclaration {
                    specifier: specifier.as_str(),
                    target: target.as_str(),
                    arity: function.arguments.len(),
                    return_type: function.return_type.as_ref(),
                }) {
                    IntrinsicParseOutcome::Intrinsic(indexed) => {
                        entries.insert(
                            IntrinsicKey {
                                module: module.name.as_str(),
                                member: function_name.as_str(),
                            },
                            indexed,
                        );
                    }
                    IntrinsicParseOutcome::NotAnIntrinsic | IntrinsicParseOutcome::Invalid(_) => {}
                }
            }
        }
        loop {
            let mut changed = false;
            for &module in &modules {
                for constant in &module.ast.definitions.constants {
                    let Some(target) = constant_alias_target(&constant.value) else {
                        continue;
                    };
                    let Some(&indexed) = entries.get(&target) else {
                        continue;
                    };
                    let key = IntrinsicKey {
                        module: module.name.as_str(),
                        member: constant.name.as_str(),
                    };
                    if let Entry::Vacant(slot) = entries.entry(key) {
                        slot.insert(indexed);
                        changed = true;
                    }
                }
            }
            if !changed {
                break;
            }
        }
        Self { entries }
    }

    #[must_use]
    fn find<'a>(&'a self, key: IntrinsicKey<'a>) -> Option<IndexedIntrinsic<'module>> {
        let entries: &'a BTreeMap<IntrinsicKey<'a>, IndexedIntrinsic<'module>> = &self.entries;
        entries.get(&key).copied()
    }
}

fn constant_alias_target(constant: &TypedConstant) -> Option<IntrinsicKey<'_>> {
    let Constant::Var {
        constructor: Some(constructor),
        ..
    } = constant
    else {
        return None;
    };
    match &constructor.variant {
        ValueConstructorVariant::ModuleFn { module, name, .. }
        | ValueConstructorVariant::ModuleConstant { module, name, .. } => Some(IntrinsicKey {
            module: module.as_str(),
            member: name.as_str(),
        }),
        ValueConstructorVariant::LocalVariable { .. } | ValueConstructorVariant::Record { .. } => {
            None
        }
    }
}
