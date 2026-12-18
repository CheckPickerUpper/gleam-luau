use gleam_core::Error as GleamError;
use gleam_core::Warning;
use gleam_core::build::Target;
use gleam_core::type_::{Error as GleamTypeError, Warning as GleamTypeWarning};
use gleam_luau::{CompileModuleError, GleamModule, LuauRefusal, compile_modules, compile_project};
use mlua::{Lua, Table};
use src_span::SrcSpan;

use crate::harness::{
    ModuleTestError, compile_demo, run_luau_module, test_directory, write_source,
};

#[test]
fn assertions_evaluate_once_bind_on_success_and_report_the_gleam_line_on_failure()
-> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(
        &lua,
        r#"pub fn bind(read: fn() -> List(String), report: fn(String) -> String) -> String {
  let suffix = "outer"
  let assert ["item:" <> suffix] = read() as report(suffix)
  suffix
}

pub fn terminal_bind(values: List(Int)) -> List(Int) {
  let assert [1, ..] = values
}

pub fn check(read: fn() -> Bool, report: fn() -> String) -> Nil {
  assert read() as report()
}

pub fn check_default(flag: Bool) -> Nil {
  assert flag
}
"#,
    )?;
    lua.load(
        r#"local module = ...
local empty_list = table.freeze(setmetatable({}, { __gleam_kind = "empty_list" }))
local reads, messages = 0, 0
local expected
local function read()
    reads += 1
    return { first = expected, rest = empty_list }
end
local function report(value)
    messages += 1
    return value
end
expected = "item:clue"
assert(module.bind(read, report) == "clue")
assert(reads == 1 and messages == 0)
expected = "other"
local ok, failure = pcall(module.bind, read, report)
assert(not ok and failure == "src/demo.gleam:3: let assert: outer", tostring(failure))
assert(reads == 2 and messages == 1)

local values = { first = 1, rest = { first = 2, rest = empty_list } }
assert(module.terminal_bind(values) == values)
ok, failure = pcall(module.terminal_bind, empty_list)
assert(not ok and failure == "src/demo.gleam:8: let assert: Pattern match failed, no pattern matched the value.", tostring(failure))

local flag = true
local function condition()
    reads += 1
    return flag
end
local function explain()
    return report("condition")
end
assert(module.check(condition, explain) == nil)
assert(reads == 3 and messages == 1)
flag = false
ok, failure = pcall(module.check, condition, explain)
assert(not ok and failure == "src/demo.gleam:12: assert: condition", tostring(failure))
assert(reads == 4 and messages == 2)
ok, failure = pcall(module.check_default, false)
assert(not ok and failure == "src/demo.gleam:16: assert: Assertion failed.", tostring(failure))
"#,
    )
    .call::<()>(exports)?;
    Ok(())
}

#[test]
fn panic_todo_and_echo_keep_their_gleam_locations_and_evaluate_arguments_in_order()
-> Result<(), ModuleTestError> {
    let directory = test_directory()?;
    let root = directory.path().join("project");
    let dependency = directory.path().join("reports");
    write_source(
        &root.join("gleam.toml"),
        r#"name = "diagnostics"
version = "1.0.0"
target = "javascript"

[dependencies]
reports = { path = "../reports" }
"#,
    )?;
    write_source(
        &root.join("manifest.toml"),
        r#"packages = [
  { name = "reports", version = "1.0.0", build_tools = ["gleam"], requirements = [], source = "local", path = "../reports" },
]

[requirements]
reports = { path = "../reports" }
"#,
    )?;
    write_source(
        &dependency.join("gleam.toml"),
        "name = \"reports\"\nversion = \"1.0.0\"\ntarget = \"javascript\"\n",
    )?;
    write_source(
        &dependency.join("src/reports.gleam"),
        r#"pub fn stopped() -> Nil {
  panic as "from reports"
}

pub type Item {
  Item(String)
  Missing
}

pub fn item(value: String) -> Item {
  Item(value)
}
"#,
    )?;
    write_source(
        &root.join("src/reporting.gleam"),
        r#"import reports

pub fn stopped() -> Nil {
  reports.stopped()
}

pub fn classify(value: String, blocked: Bool) -> String {
  case reports.item(value) {
    reports.Item("é" <> _) if blocked -> "first"
    reports.Item("\u{E9}" <> suffix) -> suffix
    reports.Item(_) | reports.Missing -> "other"
  }
}
"#,
    )?;
    write_source(
        &root.join("src/diagnostics.gleam"),
        include_str!("../fixtures/gleam/runtime_diagnostics.gleam"),
    )?;
    let modules = compile_project(&root).output?;
    let generated = root.join("luau");
    for (module, source) in modules {
        write_source(&generated.join(module).with_extension("luau"), &source)?;
    }
    let lua = Lua::new();
    lua.load("messages = {}; print = function(value) table.insert(messages, value) end")
        .exec()?;
    let exports: Table = lua.load(generated.join("diagnostics.luau")).call(())?;
    let reporting: Table = lua.load(generated.join("reporting.luau")).call(())?;
    lua.load(include_str!("../fixtures/luau/runtime_diagnostics.luau"))
        .call::<()>((exports, reporting))?;
    Ok(())
}

#[test]
fn two_sources_for_one_module_report_the_conflicting_path() {
    let compilation = compile_modules(&[
        GleamModule {
            module_name: "shared/inventory",
            source: "pub fn item_name() { \"Shield\" }",
        },
        GleamModule {
            module_name: "shared/inventory",
            source: "pub fn item_name() { \"Potion\" }",
        },
    ]);
    assert!(
        matches!(
            &compilation.output,
            Err(CompileModuleError::Gleam { diagnostic })
                if matches!(diagnostic.as_ref(), GleamError::DuplicateSourceFile { file }
                    if file == "src/shared/inventory.gleam")
        ),
        "{compilation:?}"
    );
}

#[test]
fn incomplete_source_returns_the_gleam_parser_diagnostic() {
    let source = "pub fn title() {";
    let compilation = compile_demo(source);
    assert!(
        matches!(
            &compilation.output,
            Err(CompileModuleError::Gleam { diagnostic })
                if matches!(diagnostic.as_ref(), GleamError::Parse { path, src, .. }
                    if path == "src/demo.gleam" && src == source)
        ),
        "{compilation:?}"
    );
}

#[test]
fn wrong_return_type_keeps_the_gleam_type_error_and_source() {
    let source = "pub fn title() -> String { 42 }";
    let compilation = compile_demo(source);
    assert!(
        matches!(
            &compilation.output,
            Err(CompileModuleError::Gleam { diagnostic })
                if matches!(diagnostic.as_ref(), GleamError::Type { failed_modules, .. }
                    if failed_modules.get("demo").is_some_and(|failure| {
                        failure.path == "src/demo.gleam" && failure.src == source
                        && matches!(failure.errors.first(), GleamTypeError::CouldNotUnify {
                            location: SrcSpan { start: 27, end: 29 }, ..
                        })
                    }))
        ),
        "{compilation:?}"
    );
}

#[test]
fn a_literal_that_would_round_keeps_its_spelling_and_the_gleam_warning() {
    let compilation = compile_demo("pub fn large() { 9007199254740993 }");
    let span = SrcSpan { start: 17, end: 33 };
    assert_eq!(
        compilation.output,
        Err(CompileModuleError::Luau {
            module_name: "demo".to_owned(),
            span,
            reason: LuauRefusal::IntegerOutsideSafeRange {
                literal: "9007199254740993".to_owned(),
            },
        }),
    );
    assert!(
        matches!(
            compilation.warnings.as_slice(),
            [Warning::Type { path, warning, .. }] if path == "src/demo.gleam"
                && matches!(warning.as_ref(), GleamTypeWarning::JavaScriptIntUnsafe { location } if *location == span)
        ),
        "{:?}",
        compilation.warnings
    );
}

#[test]
fn erlang_only_function_is_reported_before_it_can_disappear_from_the_module() {
    let compilation = compile_demo("@target(erlang)\npub fn skipped() { 42 }");
    assert!(
        matches!(
            &compilation.output,
            Err(CompileModuleError::Luau {
                module_name,
                span: SrcSpan { start: 16, .. },
                reason: LuauRefusal::TargetedDefinition { target: Target::Erlang },
            }) if module_name == "demo"
        ),
        "{compilation:?}"
    );
}

#[test]
fn javascript_external_function_reports_the_binding_location() {
    let compilation = compile_demo(
        "@external(javascript, \"./native.mjs\", \"title\")\npub fn title() -> String",
    );
    assert_eq!(
        compilation.output,
        Err(CompileModuleError::Luau {
            module_name: "demo".to_owned(),
            span: SrcSpan { start: 0, end: 46 },
            reason: LuauRefusal::ExternalFunction {
                module_specifier: "./native.mjs".to_owned(),
                export_name: "title".to_owned(),
            },
        }),
    );
}

#[test]
fn a_roblox_external_with_a_bare_path_reports_the_path_and_binding() {
    let compilation = compile_demo(
        "@external(javascript, \"roblox:Inventory\", \"itemName\")\npub fn item_name(slot: String) -> String",
    );
    assert!(
        matches!(
            &compilation.output,
            Err(CompileModuleError::Luau {
                module_name,
                span: SrcSpan { start: 0, end: 53 },
                reason: LuauRefusal::InvalidRobloxModulePath { path },
            }) if module_name == "demo" && path == "Inventory"
        ),
        "{compilation:?}"
    );
}
