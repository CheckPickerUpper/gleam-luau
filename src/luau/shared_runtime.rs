use std::collections::{BTreeMap, BTreeSet, btree_map::Entry};

use super::{
    ExportScope, LuauRequireStyle, RuntimeFunction, module_require::render_gleam_require_argument,
    render_runtime_function,
};

pub(super) const SHARED_RUNTIME_MODULE: &str = "gleam_runtime";

pub(super) enum RuntimeExports {
    Single(&'static str),
    Multiple(&'static [&'static str]),
}

impl RuntimeExports {
    #[must_use]
    pub(super) fn as_slice(&self) -> &[&'static str] {
        match self {
            Self::Single(symbol) => std::slice::from_ref(symbol),
            Self::Multiple(symbols) => symbols,
        }
    }
}

#[derive(Clone, Copy)]
pub(super) enum RuntimeEmission {
    Inline,
    SharedModule,
}

#[derive(Debug, thiserror::Error)]
#[error("module `{module_name}` collides with a bundled runtime module name")]
pub(super) struct ReservedRuntimeModule {
    pub(super) module_name: String,
}

#[must_use]
pub(super) fn runtime_emission_for(exports: ExportScope) -> RuntimeEmission {
    match exports {
        ExportScope::Standalone => RuntimeEmission::Inline,
        ExportScope::Package => RuntimeEmission::SharedModule,
    }
}

#[must_use]
pub(super) fn render_shared_runtime_module(used: &BTreeSet<RuntimeFunction>) -> String {
    let mut source = String::new();
    for &function in used {
        source.push_str(&render_runtime_function(function));
        if !source.ends_with("\n\n") {
            source.push('\n');
        }
    }
    source.push_str("return {\n");
    for &function in used {
        let exports = function.exports();
        for &symbol in exports.as_slice() {
            source.push_str("    ");
            source.push_str(symbol);
            source.push_str(" = ");
            source.push_str(symbol);
            source.push_str(",\n");
        }
    }
    source.push_str("}\n");
    source
}

#[must_use]
pub(super) fn render_shared_runtime_imports(
    module_name: &str,
    used: &BTreeSet<RuntimeFunction>,
    require_style: LuauRequireStyle,
) -> String {
    if used.is_empty() {
        return String::new();
    }
    let importer_depth = module_name.matches('/').count();
    let require_argument =
        render_gleam_require_argument(require_style, importer_depth, SHARED_RUNTIME_MODULE);
    let mut source = String::new();
    source.push_str("local ");
    source.push_str(SHARED_RUNTIME_MODULE);
    source.push_str(" = require(");
    source.push_str(&require_argument);
    source.push_str(")\n");
    for &function in used {
        let exports = function.exports();
        for &symbol in exports.as_slice() {
            source.push_str("local ");
            source.push_str(symbol);
            source.push_str(" = ");
            source.push_str(SHARED_RUNTIME_MODULE);
            source.push('.');
            source.push_str(symbol);
            source.push('\n');
        }
    }
    source.push('\n');
    source
}

pub(super) fn insert_shared_runtime_module(
    output: &mut BTreeMap<String, String>,
    used: &BTreeSet<RuntimeFunction>,
) -> Result<(), ReservedRuntimeModule> {
    if used.is_empty() {
        return Ok(());
    }
    match output.entry(SHARED_RUNTIME_MODULE.to_owned()) {
        Entry::Occupied(entry) => Err(ReservedRuntimeModule {
            module_name: entry.key().clone(),
        }),
        Entry::Vacant(entry) => {
            entry.insert(render_shared_runtime_module(used));
            Ok(())
        }
    }
}
