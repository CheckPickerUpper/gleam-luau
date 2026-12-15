mod lower;
mod marshal;
mod runtime;
mod spec;

use std::collections::BTreeMap;

use gleam_core::build::Module;

pub(super) use runtime::{RobloxRuntimeHelper, render_roblox_runtime_function};
pub(super) use spec::{
    IndexedIntrinsic, IntrinsicDeclaration, IntrinsicParseOutcome, parse_roblox_intrinsic,
};

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
struct IntrinsicKey<'module> {
    module: &'module str,
    function: &'module str,
}

pub(super) struct RobloxIntrinsicIndex<'module> {
    entries: BTreeMap<IntrinsicKey<'module>, IndexedIntrinsic<'module>>,
}

impl<'module> RobloxIntrinsicIndex<'module> {
    #[must_use]
    pub(super) fn from_modules(modules: impl IntoIterator<Item = &'module Module>) -> Self {
        let mut entries = BTreeMap::new();
        for module in modules {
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
                }) {
                    IntrinsicParseOutcome::Intrinsic(indexed) => {
                        entries.insert(
                            IntrinsicKey {
                                module: module.name.as_str(),
                                function: function_name.as_str(),
                            },
                            indexed,
                        );
                    }
                    IntrinsicParseOutcome::NotAnIntrinsic | IntrinsicParseOutcome::Invalid(_) => {}
                }
            }
        }
        Self { entries }
    }

    #[must_use]
    fn find(&self, key: IntrinsicKey<'module>) -> Option<IndexedIntrinsic<'module>> {
        self.entries.get(&key).copied()
    }
}
