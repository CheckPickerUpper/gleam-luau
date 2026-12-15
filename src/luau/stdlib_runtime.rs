/// A bundled Luau runtime module emitted on demand for `gleam_stdlib`.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub(crate) enum StdlibRuntimeModule {
    /// Core `gleam_stdlib` externals excluding dicts.
    Runtime,
    /// Persistent CHAMP dictionary runtime for `gleam/dict`.
    Dict,
}

/// Output module name and embedded Luau source for a bundled `gleam_stdlib` runtime.
pub(crate) struct StdlibRuntimeFile {
    pub(crate) module_name: &'static str,
    pub(crate) source: &'static str,
}

const GLEAM_STDLIB_PACKAGE: &str = "gleam_stdlib";

const RUNTIME_FILE: StdlibRuntimeFile = StdlibRuntimeFile {
    module_name: "gleam_stdlib_runtime",
    source: include_str!("../../runtime/gleam_stdlib/gleam_stdlib_runtime.luau"),
};

const DICT_FILE: StdlibRuntimeFile = StdlibRuntimeFile {
    module_name: "gleam_stdlib_dict",
    source: include_str!("../../runtime/gleam_stdlib/gleam_stdlib_dict.luau"),
};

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
    // String and UtfCodepoint
    "string_length",
    "lowercase",
    "uppercase",
    "less_than",
    "string_grapheme_slice",
    "string_byte_slice",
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
    "inspect",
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
    // IO
    "print",
    "print_error",
    "console_log",
    "console_error",
    // BitArray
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
    // Dynamic and Decode
    "classify_dynamic",
    "list_to_array",
    "is_null",
    "index",
    "string",
    "int",
    "float",
    "list",
    "dict",
    "bit_array",
];

/// Returns the static module name and source text for a bundled stdlib runtime.
#[must_use]
pub(crate) const fn runtime_file(runtime: StdlibRuntimeModule) -> &'static StdlibRuntimeFile {
    match runtime {
        StdlibRuntimeModule::Runtime => &RUNTIME_FILE,
        StdlibRuntimeModule::Dict => &DICT_FILE,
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
    match external.module_specifier {
        "../dict.mjs" if DICT_EXPORTS.contains(&external.export_name) => {
            Some(StdlibRuntimeModule::Dict)
        }
        "../gleam_stdlib.mjs" | "../../gleam_stdlib.mjs"
            if RUNTIME_EXPORTS.contains(&external.export_name) =>
        {
            Some(StdlibRuntimeModule::Runtime)
        }
        _ => None,
    }
}
