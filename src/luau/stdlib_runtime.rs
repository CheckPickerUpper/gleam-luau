use std::{borrow::Cow, collections::BTreeSet};

use super::module_require::{GleamRequire, LuauRequireStyle, render_gleam_require_argument};

/// A bundled Luau runtime module emitted on demand for `gleam_stdlib`.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub(crate) enum StdlibRuntimeModule {
    /// Core `gleam_stdlib` externals for numbers, IO, inspection, and dynamic decoding.
    Runtime,
    /// Persistent CHAMP dictionary runtime for `gleam/dict`.
    Dict,
    /// String, `StringTree`, `UtfCodepoint`, UAX #29 grapheme, and URI runtime.
    Strings,
    /// `BitArray`, Base64, and Base16 runtime for `gleam/bit_array`.
    BitArray,
    /// Shared structural equality and value-classification helpers for stdlib runtimes.
    StructuralEqual,
}

/// Output module name, embedded source, and dependencies for a bundled `gleam_stdlib` runtime.
pub(crate) struct StdlibRuntimeFile {
    pub(crate) module_name: &'static str,
    pub(crate) source: &'static str,
    pub(super) dependencies: &'static [StdlibRuntimeModule],
}

const GLEAM_STDLIB_PACKAGE: &str = "gleam_stdlib";

const RUNTIME_FILE: StdlibRuntimeFile = StdlibRuntimeFile {
    module_name: "gleam_stdlib_runtime",
    source: include_str!("../../runtime/gleam_stdlib/gleam_stdlib_runtime.luau"),
    dependencies: &[StdlibRuntimeModule::StructuralEqual],
};

const DICT_FILE: StdlibRuntimeFile = StdlibRuntimeFile {
    module_name: "gleam_stdlib_dict",
    source: include_str!("../../runtime/gleam_stdlib/gleam_stdlib_dict.luau"),
    dependencies: &[StdlibRuntimeModule::StructuralEqual],
};

const STRING_FILE: StdlibRuntimeFile = StdlibRuntimeFile {
    module_name: "gleam_stdlib_string",
    source: include_str!("../../runtime/gleam_stdlib/gleam_stdlib_string.luau"),
    dependencies: &[],
};

const BIT_ARRAY_FILE: StdlibRuntimeFile = StdlibRuntimeFile {
    module_name: "gleam_stdlib_bit_array",
    source: include_str!("../../runtime/gleam_stdlib/gleam_stdlib_bit_array.luau"),
    dependencies: &[],
};

const STRUCTURAL_EQUAL_FILE: StdlibRuntimeFile = StdlibRuntimeFile {
    module_name: "gleam_structural_equal",
    source: include_str!("../../runtime/gleam_stdlib/gleam_structural_equal.luau"),
    dependencies: &[],
};

const STRUCTURAL_EQUAL_BINDING: &str =
    "\nlocal gleamStructuralEqual = require(\"./gleam_structural_equal\")\n";

const DICT_EXPORTS: &[&str] = &[
    "make",
    "size",
    "has",
    "get",
    "insert",
    "map",
    "fold",
    "toTransient",
    "fromTransient",
    "destructiveTransientInsert",
    "destructiveTransientDelete",
    "destructiveTransientUpdateWith",
];

const STRING_EXPORTS: &[&str] = &[
    // String and UtfCodepoint
    "string_length",
    "lowercase",
    "uppercase",
    "less_than",
    "string_grapheme_slice",
    "string_byte_slice",
    "string_unit_slice",
    "crop_string",
    "contains_string",
    "starts_with",
    "ends_with",
    "split_once",
    "trim_start",
    "trim_end",
    "pop_grapheme",
    "graphemes",
    "codepoint",
    "string_to_codepoint_integer_list",
    "utf_codepoint_list_to_string",
    "utf_codepoint_to_int",
    "byte_size",
    "string_remove_prefix",
    "string_remove_suffix",
    // StringTree
    "add",
    "concat",
    "length",
    "split",
    "string_replace",
    // URI
    "pop_codeunit",
    "string_codeunit_slice",
    "parse_query",
    "percent_encode",
    "percent_decode",
];

const BIT_ARRAY_EXPORTS: &[&str] = &[
    "bit_array_from_string",
    "bit_array_bit_size",
    "bit_array_byte_size",
    "bit_array_slice",
    "bit_array_to_string",
    "bit_array_concat",
    "base64_encode",
    "base64_decode",
    "base16_encode",
    "base16_decode",
    "bit_array_to_int_and_size",
    "bit_array_starts_with",
];

const RUNTIME_EXPORTS: &[&str] = &[
    "identity",
    // Int
    "parse_int",
    "int_from_base_string",
    "to_string",
    "int_to_base_string",
    "bitwise_and",
    "bitwise_not",
    "bitwise_or",
    "bitwise_exclusive_or",
    "bitwise_shift_left",
    "bitwise_shift_right",
    // Float
    "parse_float",
    "float_to_string",
    "ceiling",
    "floor",
    "round",
    "truncate",
    "power",
    "random_uniform",
    "log",
    "exp",
    // Inspect
    "inspect",
    // IO
    "print",
    "print_error",
    "console_log",
    "console_error",
    // Dynamic and Decode
    "classify_dynamic",
    "list_to_array",
    "is_null",
    "is_string",
    "is_bool",
    "is_int",
    "is_float",
    "key_to_string",
    "lookup_field",
    "decode_list",
    "decode_bit_array",
    "index",
    "string",
    "int",
    "float",
    "list",
    "bit_array",
];

const DICT_STDLIB_EXPORTS: &[&str] = &["decode_dict", "dict"];

const DECODE_MJS_EXPORTS: &[&str] = &["identity"];

const GLEAM_STDLIB_SPECIFIERS: &[&str] = &["../gleam_stdlib.mjs", "../../gleam_stdlib.mjs"];

/// Routing entry pairing `gleam_stdlib` JS module specifiers and exports with a Luau runtime.
struct StdlibExternalRoute {
    module_specifiers: &'static [&'static str],
    exports: &'static [&'static str],
    runtime: StdlibRuntimeModule,
}

const STDLIB_EXTERNAL_ROUTES: &[StdlibExternalRoute] = &[
    StdlibExternalRoute {
        module_specifiers: &["../dict.mjs"],
        exports: DICT_EXPORTS,
        runtime: StdlibRuntimeModule::Dict,
    },
    StdlibExternalRoute {
        module_specifiers: GLEAM_STDLIB_SPECIFIERS,
        exports: DICT_STDLIB_EXPORTS,
        runtime: StdlibRuntimeModule::Dict,
    },
    StdlibExternalRoute {
        module_specifiers: &["./decode.mjs"],
        exports: DECODE_MJS_EXPORTS,
        runtime: StdlibRuntimeModule::Runtime,
    },
    StdlibExternalRoute {
        module_specifiers: GLEAM_STDLIB_SPECIFIERS,
        exports: STRING_EXPORTS,
        runtime: StdlibRuntimeModule::Strings,
    },
    StdlibExternalRoute {
        module_specifiers: GLEAM_STDLIB_SPECIFIERS,
        exports: BIT_ARRAY_EXPORTS,
        runtime: StdlibRuntimeModule::BitArray,
    },
    StdlibExternalRoute {
        module_specifiers: GLEAM_STDLIB_SPECIFIERS,
        exports: RUNTIME_EXPORTS,
        runtime: StdlibRuntimeModule::Runtime,
    },
];

/// Returns the static module name and source text for a bundled stdlib runtime.
#[must_use]
pub(crate) const fn runtime_file(runtime: StdlibRuntimeModule) -> &'static StdlibRuntimeFile {
    match runtime {
        StdlibRuntimeModule::Runtime => &RUNTIME_FILE,
        StdlibRuntimeModule::Dict => &DICT_FILE,
        StdlibRuntimeModule::Strings => &STRING_FILE,
        StdlibRuntimeModule::BitArray => &BIT_ARRAY_FILE,
        StdlibRuntimeModule::StructuralEqual => &STRUCTURAL_EQUAL_FILE,
    }
}

/// Expands a set of bundled stdlib runtimes with all transitive runtime dependencies.
#[must_use]
pub(super) fn expand_runtime_dependencies(
    used: &BTreeSet<StdlibRuntimeModule>,
) -> BTreeSet<StdlibRuntimeModule> {
    let mut expanded = used.clone();
    let mut pending = used.iter().copied().collect::<Vec<_>>();
    while let Some(runtime) = pending.pop() {
        for &dependency in runtime_file(runtime).dependencies {
            if expanded.insert(dependency) {
                pending.push(dependency);
            }
        }
    }
    expanded
}

/// Renders a bundled stdlib runtime's Luau source for the chosen `require(...)` style.
#[must_use]
pub(super) fn render_runtime_source(
    runtime: StdlibRuntimeModule,
    require_style: LuauRequireStyle,
) -> Cow<'static, str> {
    let file = runtime_file(runtime);
    match require_style {
        LuauRequireStyle::StringPath => Cow::Borrowed(file.source),
        LuauRequireStyle::ModuleScript => {
            if !file
                .dependencies
                .contains(&StdlibRuntimeModule::StructuralEqual)
            {
                return Cow::Borrowed(file.source);
            }
            let Some((before, after)) = file.source.split_once(STRUCTURAL_EQUAL_BINDING) else {
                return Cow::Borrowed(file.source);
            };
            let require_argument = render_gleam_require_argument(
                LuauRequireStyle::ModuleScript,
                &GleamRequire {
                    importer_module_name: file.module_name,
                    target_module_name: STRUCTURAL_EQUAL_FILE.module_name,
                },
            );
            Cow::Owned(format!(
                "{before}\nlocal gleamStructuralEqual = require({require_argument})\n{after}"
            ))
        }
    }
}

/// External JavaScript target metadata for resolving a bundled `gleam_stdlib` runtime.
#[derive(Clone, Copy)]
pub(crate) struct StdlibExternal<'a> {
    pub(crate) package_name: &'a str,
    pub(crate) module_specifier: &'a str,
    pub(crate) export_name: &'a str,
}

/// Qualified Gleam function identity for `gleam_stdlib` compiler hooks.
#[derive(Clone, Copy)]
pub(crate) struct StdlibFunctionTarget<'a> {
    pub(crate) package: &'a str,
    pub(crate) module: &'a str,
    pub(crate) function: &'a str,
}

/// Returns whether a Gleam function is `gleam_stdlib`'s `gleam/string.inspect`.
#[must_use]
pub(crate) fn is_stdlib_string_inspect(target: StdlibFunctionTarget<'_>) -> bool {
    target.package == GLEAM_STDLIB_PACKAGE
        && target.module == "gleam/string"
        && target.function == "inspect"
}

/// Maps a supported `gleam_stdlib` JavaScript external to its bundled Luau runtime module.
#[must_use]
pub(crate) fn resolve_stdlib_external(external: StdlibExternal<'_>) -> Option<StdlibRuntimeModule> {
    if external.package_name != GLEAM_STDLIB_PACKAGE {
        return None;
    }
    STDLIB_EXTERNAL_ROUTES
        .iter()
        .find(|route| {
            route.module_specifiers.contains(&external.module_specifier)
                && route.exports.contains(&external.export_name)
        })
        .map(|route| route.runtime)
}
