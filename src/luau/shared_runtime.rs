use std::collections::{BTreeMap, BTreeSet, btree_map::Entry};

use gleam_core::ast::Publicity;

use super::{
    bit_array, diagnostics_runtime, equality,
    module_require::{GleamRequire, LuauRequireStyle, render_gleam_require_argument},
    roblox_intrinsic::runtime::{
        ArrayOperation, RobloxRuntimeHelper, render_roblox_runtime_function,
        roblox_runtime_helper_name,
    },
    syntax::{
        EMPTY_LIST, LIST_FIRST, LIST_FROM_ARRAY_HELPER, LIST_REST, TUPLE_HELPER, VARIANT_META,
    },
    variant_representation::{
        render_standard_variant_value, render_standard_variant_without_fields,
    },
};
use crate::variant_layout::StandardVariant;

pub(crate) const SHARED_RUNTIME_MODULE: &str = "gleam_runtime";
pub(crate) const RUNTIME_EMPTY_LIST_EXPORT: &str = EMPTY_LIST;
pub(crate) const RUNTIME_OPTION_SOME_EXPORT: &str = "gleam_some";
pub(crate) const RUNTIME_OPTION_NONE_EXPORT: &str = "gleam_none";
pub(crate) const RUNTIME_RESULT_OK_EXPORT: &str = "gleam_ok";
pub(crate) const RUNTIME_RESULT_ERROR_EXPORT: &str = "gleam_error";

#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub(crate) enum RuntimeDeclarationExport {
    EmptyList,
    Option,
    Result,
}

#[must_use]
pub(super) const fn runtime_functions_for_declaration_export(
    export: RuntimeDeclarationExport,
) -> &'static [RuntimeFunction] {
    match export {
        RuntimeDeclarationExport::EmptyList => &[RuntimeFunction::EmptyList],
        RuntimeDeclarationExport::Option => {
            &[RuntimeFunction::OptionSome, RuntimeFunction::OptionNone]
        }
        RuntimeDeclarationExport::Result => {
            &[RuntimeFunction::ResultOk, RuntimeFunction::ResultError]
        }
    }
}

#[derive(Clone, Copy)]
pub(crate) enum ExportScope {
    Standalone,
    Package,
}

#[must_use]
pub(super) fn export_scope_includes(scope: ExportScope, publicity: Publicity) -> bool {
    match scope {
        ExportScope::Standalone => publicity.is_public(),
        ExportScope::Package => publicity.is_importable(),
    }
}

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub(super) enum RuntimeFunction {
    EmptyList,
    VariantMeta,
    Tuple,
    OptionSome,
    OptionNone,
    ResultOk,
    ResultError,
    ListFromArray,
    DivideFloat,
    DivideInt,
    RemainderInt,
    Equal,
    Echo,
    BitArray,
    Roblox(RobloxRuntimeHelper),
}

#[must_use]
fn runtime_function_exports(function: RuntimeFunction) -> RuntimeExports {
    match function {
        RuntimeFunction::EmptyList => RuntimeExports::Single(RUNTIME_EMPTY_LIST_EXPORT),
        RuntimeFunction::VariantMeta => RuntimeExports::Single(VARIANT_META),
        RuntimeFunction::Tuple => RuntimeExports::Single(TUPLE_HELPER),
        RuntimeFunction::OptionSome => RuntimeExports::Single(RUNTIME_OPTION_SOME_EXPORT),
        RuntimeFunction::OptionNone => RuntimeExports::Single(RUNTIME_OPTION_NONE_EXPORT),
        RuntimeFunction::ResultOk => RuntimeExports::Single(RUNTIME_RESULT_OK_EXPORT),
        RuntimeFunction::ResultError => RuntimeExports::Single(RUNTIME_RESULT_ERROR_EXPORT),
        RuntimeFunction::ListFromArray => RuntimeExports::Single(LIST_FROM_ARRAY_HELPER),
        RuntimeFunction::DivideFloat => RuntimeExports::Single("gleam_divide_float"),
        RuntimeFunction::DivideInt => RuntimeExports::Single("gleam_divide_int"),
        RuntimeFunction::RemainderInt => RuntimeExports::Single("gleam_remainder_int"),
        RuntimeFunction::Equal => RuntimeExports::Single("gleam_equal"),
        RuntimeFunction::Echo => RuntimeExports::Single("gleam_echo"),
        RuntimeFunction::BitArray => RuntimeExports::Multiple(bit_array::BIT_ARRAY_EXPORTS),
        RuntimeFunction::Roblox(helper) => {
            RuntimeExports::Single(roblox_runtime_helper_name(helper))
        }
    }
}

#[must_use]
pub(super) fn runtime_function_name(function: RuntimeFunction) -> &'static str {
    match runtime_function_exports(function) {
        RuntimeExports::Single(name) => name,
        RuntimeExports::Multiple(_) => "gleam_bit_array_runtime",
    }
}

#[must_use]
const fn direct_dependencies(function: RuntimeFunction) -> &'static [RuntimeFunction] {
    match function {
        RuntimeFunction::OptionSome
        | RuntimeFunction::OptionNone
        | RuntimeFunction::ResultOk
        | RuntimeFunction::ResultError => &[RuntimeFunction::VariantMeta],
        RuntimeFunction::Roblox(helper) => match helper {
            RobloxRuntimeHelper::Array(
                ArrayOperation::FromList
                | ArrayOperation::Read
                | ArrayOperation::Write
                | ArrayOperation::Insert,
            ) => &[RuntimeFunction::Roblox(RobloxRuntimeHelper::ArrayNil)],
            RobloxRuntimeHelper::ArrayToList => &[RuntimeFunction::EmptyList],
            RobloxRuntimeHelper::OptionArrayToList => {
                &[RuntimeFunction::EmptyList, RuntimeFunction::VariantMeta]
            }
            RobloxRuntimeHelper::ToOption
            | RobloxRuntimeHelper::OptionFreezeArray
            | RobloxRuntimeHelper::Narrow
            | RobloxRuntimeHelper::FindChildAs
            | RobloxRuntimeHelper::WaitChildAs
            | RobloxRuntimeHelper::Pcall
            | RobloxRuntimeHelper::PcallYield => &[RuntimeFunction::VariantMeta],
            RobloxRuntimeHelper::PackTuple => &[RuntimeFunction::Tuple],
            RobloxRuntimeHelper::ArrayNil
            | RobloxRuntimeHelper::FromOption
            | RobloxRuntimeHelper::ListToArray
            | RobloxRuntimeHelper::FromOptionListToArray
            | RobloxRuntimeHelper::FreezeArray
            | RobloxRuntimeHelper::PropertyChanged
            | RobloxRuntimeHelper::CellUpdate
            | RobloxRuntimeHelper::CellTransition => &[],
        },
        RuntimeFunction::EmptyList
        | RuntimeFunction::VariantMeta
        | RuntimeFunction::Tuple
        | RuntimeFunction::ListFromArray
        | RuntimeFunction::DivideFloat
        | RuntimeFunction::DivideInt
        | RuntimeFunction::RemainderInt
        | RuntimeFunction::Equal
        | RuntimeFunction::Echo
        | RuntimeFunction::BitArray => &[],
    }
}

#[must_use]
pub(super) fn expand_runtime_dependencies(
    used: &BTreeSet<RuntimeFunction>,
) -> BTreeSet<RuntimeFunction> {
    let mut expanded = used.clone();
    let mut pending = used.iter().copied().collect::<Vec<_>>();
    while let Some(function) = pending.pop() {
        for &dependency in direct_dependencies(function) {
            if expanded.insert(dependency) {
                pending.push(dependency);
            }
        }
    }
    expanded
}

enum RuntimeExports {
    Single(&'static str),
    Multiple(&'static [&'static str]),
}

#[must_use]
fn runtime_exports_slice(exports: &RuntimeExports) -> &[&'static str] {
    match exports {
        RuntimeExports::Single(symbol) => std::slice::from_ref(symbol),
        RuntimeExports::Multiple(symbols) => symbols,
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
fn render_unary_variant_constructor(name: &str, variant: StandardVariant) -> String {
    format!(
        "local function {name}(gleam_value)\n    return {}\nend\n\n",
        render_standard_variant_value(variant, "gleam_value"),
    )
}

#[must_use]
fn render_tuple_helper() -> String {
    format!(
        concat!(
            "local {helper} = (function()\n",
            "    local metas = {{}}\n",
            "    return function(len, items)\n",
            "        local mt = metas[len]\n",
            "        if mt == nil then\n",
            "            mt = table.freeze({{\n",
            "                __gleam_kind = \"tuple\",\n",
            "                __gleam_len = len,\n",
            "                __len = function()\n",
            "                    return len\n",
            "                end,\n",
            "            }})\n",
            "            metas[len] = mt\n",
            "        end\n",
            "        return setmetatable(items, mt)\n",
            "    end\n",
            "end)()\n\n",
        ),
        helper = TUPLE_HELPER,
    )
}

#[must_use]
pub(super) fn render_runtime_function(function: RuntimeFunction) -> String {
    let calculation = match function {
        RuntimeFunction::EmptyList => {
            let name = runtime_function_name(function);
            return format!(
                "local {name} = table.freeze(setmetatable({{}}, table.freeze({{ __gleam_kind = \"empty_list\" }})))\n\n"
            );
        }
        RuntimeFunction::VariantMeta => {
            return format!(
                "local {VARIANT_META} = table.freeze({{ __gleam_kind = \"variant\" }})\n\n"
            );
        }
        RuntimeFunction::Tuple => {
            return render_tuple_helper();
        }
        RuntimeFunction::OptionSome => {
            return render_unary_variant_constructor(
                runtime_function_name(function),
                StandardVariant::OptionSome,
            );
        }
        RuntimeFunction::ResultOk => {
            return render_unary_variant_constructor(
                runtime_function_name(function),
                StandardVariant::ResultOk,
            );
        }
        RuntimeFunction::OptionNone => {
            let name = runtime_function_name(function);
            return format!(
                "local {name} = table.freeze({})\n\n",
                render_standard_variant_without_fields(StandardVariant::OptionNone),
            );
        }
        RuntimeFunction::ResultError => {
            return render_unary_variant_constructor(
                runtime_function_name(function),
                StandardVariant::ResultError,
            );
        }
        RuntimeFunction::ListFromArray => {
            return format!(
                concat!(
                    "local function {name}(gleam_items, gleam_count, gleam_tail)\n",
                    "    local gleam_list = gleam_tail\n",
                    "    for gleam_index = gleam_count, 1, -1 do\n",
                    "        gleam_list = {{ {first} = gleam_items[gleam_index], {rest} = gleam_list }}\n",
                    "    end\n",
                    "    return gleam_list\n",
                    "end\n\n",
                ),
                name = runtime_function_name(function),
                first = LIST_FIRST,
                rest = LIST_REST,
            );
        }
        RuntimeFunction::DivideFloat => "dividend / divisor",
        RuntimeFunction::DivideInt => "(math.modf(dividend / divisor))",
        RuntimeFunction::RemainderInt => "math.fmod(dividend, divisor)",
        RuntimeFunction::Equal => {
            return equality::render_value_equality(runtime_function_name(function));
        }
        RuntimeFunction::Echo => {
            return diagnostics_runtime::render_echo(runtime_function_name(function));
        }
        RuntimeFunction::BitArray => return bit_array::render_bit_array_runtime().to_owned(),
        RuntimeFunction::Roblox(helper) => return render_roblox_runtime_function(helper),
    };
    format!(
        concat!(
            "local function {name}(dividend, divisor)\n",
            "    if divisor == 0 then\n",
            "        return 0\n",
            "    end\n",
            "    return {calculation}\n",
            "end\n\n",
        ),
        name = runtime_function_name(function),
        calculation = calculation,
    )
}

#[must_use]
fn render_shared_runtime_module(used: &BTreeSet<RuntimeFunction>) -> String {
    let expanded = expand_runtime_dependencies(used);
    let mut source = String::new();
    for &function in &expanded {
        source.push_str(&render_runtime_function(function));
        if !source.ends_with("\n\n") {
            source.push('\n');
        }
    }
    source.push_str("return {\n");
    for &function in &expanded {
        let exports = runtime_function_exports(function);
        for &symbol in runtime_exports_slice(&exports) {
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
    let require_argument = render_gleam_require_argument(
        require_style,
        &GleamRequire {
            importer_module_name: module_name,
            target_module_name: SHARED_RUNTIME_MODULE,
        },
    );
    let mut source = String::new();
    source.push_str("local ");
    source.push_str(SHARED_RUNTIME_MODULE);
    source.push_str(" = require(");
    source.push_str(&require_argument);
    source.push_str(")\n");
    for &function in used {
        let exports = runtime_function_exports(function);
        for &symbol in runtime_exports_slice(&exports) {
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
