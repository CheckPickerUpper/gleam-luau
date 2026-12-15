//! Exercises Gleam compilation through the public API and the Luau VM.

use std::{env, fs, io, path::Path};

use gleam_core::Error as GleamError;
use gleam_core::Warning;
use gleam_core::build::Target;
use gleam_core::requirement::Requirement;
use gleam_core::type_::{Error as GleamTypeError, Warning as GleamTypeWarning};
use gleam_luau::{
    CompileModuleError, CompileProjectError, GleamModule, LuauRefusal, ModuleCompilation,
    compile_module, compile_modules, compile_project,
};
use mlua::{Function, Lua, MultiValue, Table, Value, chunk::Compiler};
use src_span::SrcSpan;

#[derive(Debug, thiserror::Error)]
enum ModuleTestError {
    #[error(transparent)]
    Compilation(#[from] CompileModuleError),
    #[error(transparent)]
    Project(#[from] CompileProjectError),
    #[error(transparent)]
    Luau(#[from] mlua::Error),
    #[error(transparent)]
    Filesystem(#[from] io::Error),
}

fn compile_demo(source: &str) -> ModuleCompilation {
    compile_module(GleamModule {
        module_name: "demo",
        source,
    })
}

fn run_luau_module(lua: &Lua, gleam_source: &str) -> Result<Table, ModuleTestError> {
    let luau_source = compile_demo(gleam_source).output?;
    Ok(lua.load(&luau_source).call(())?)
}

fn test_directory() -> io::Result<tempfile::TempDir> {
    match env::var_os("TEST_SCRATCH") {
        Some(scratch) => tempfile::tempdir_in(scratch),
        None => tempfile::tempdir(),
    }
}

fn write_source(path: &Path, source: &str) -> io::Result<()> {
    if let Some(parent) = path.parent() {
        fs::create_dir_all(parent)?;
    }
    fs::write(path, source)
}

#[test]
fn public_export_keeps_its_name_and_calls_a_private_function() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(&lua, include_str!("fixtures/gleam/module_functions.gleam"))?;

    let greet: Function = exports.raw_get("end")?;
    assert_eq!(
        greet.call::<String>("O'Neil")?,
        "O'Neil: \"star\" \\ ★\nnext"
    );
    assert_eq!(exports.raw_get::<Value>("decorate")?, Value::Nil);
    Ok(())
}

#[test]
fn signed_hexadecimal_literal_keeps_its_exact_integer_value() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(&lua, "pub fn limit() { -0x1f_ffff_ffff_ffff }")?;

    let limit: Function = exports.raw_get("limit")?;
    assert_eq!(limit.call::<i64>(())?, -9_007_199_254_740_991);
    Ok(())
}

#[test]
fn gleam_boolean_constructors_return_native_luau_booleans() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(&lua, "pub fn visible() { True } pub fn hidden() { False }")?;

    let visible: Function = exports.raw_get("visible")?;
    let hidden: Function = exports.raw_get("hidden")?;
    assert_eq!(visible.call::<Value>(())?, Value::Boolean(true));
    assert_eq!(hidden.call::<Value>(())?, Value::Boolean(false));
    Ok(())
}

#[test]
fn a_present_nil_payload_stays_distinct_from_an_absent_value() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(
        &lua,
        "pub type Lookup(a) {
  Found(value: a)
  Missing
}

pub fn present() -> Lookup(Nil) {
  Found(value: Nil)
}

pub fn absent() -> Lookup(Nil) {
  Missing
}

pub fn describe(lookup: Lookup(Nil)) -> String {
  case lookup {
    Found(value: Nil) -> \"found\"
    Missing -> \"missing\"
  }
}
",
    )?;
    let present: Function = exports.raw_get("present")?;
    let absent: Function = exports.raw_get("absent")?;
    let describe: Function = exports.raw_get("describe")?;

    assert_eq!(
        describe.call::<String>(present.call::<Value>(())?)?,
        "found"
    );
    assert_eq!(
        describe.call::<String>(absent.call::<Value>(())?)?,
        "missing"
    );
    Ok(())
}

#[test]
fn a_gleam_call_keeps_one_value_from_a_luau_callback() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(
        &lua,
        "pub fn relay(callback: fn() -> String) -> String { callback() }",
    )?;
    let relay: Function = exports.raw_get("relay")?;
    let callback: Function = lua
        .load("return function() return 'first', 'second' end")
        .call(())?;

    let values: MultiValue = relay.call(callback)?;
    assert_eq!(
        values.into_vec(),
        [Value::String(lua.create_string("first")?)]
    );
    Ok(())
}

#[test]
fn a_gleam_closure_keeps_its_local_binding_when_called_from_luau() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(
        &lua,
        r#"pub fn listen(notify: fn(String) -> Nil) -> fn(String) -> Nil {
  let prefix = "Part renamed to "
  notify("Listening")
  fn(name) {
    notify(prefix <> name)
    Nil
  }
}
"#,
    )?;
    let messages = lua.create_table()?;
    let notify: Function = lua
        .load("local messages = ...\nreturn function(message) table.insert(messages, message) end")
        .call(messages.clone())?;

    let listen: Function = exports.raw_get("listen")?;
    let on_name_changed: Function = listen.call(notify)?;
    assert_eq!(messages.raw_get::<String>(1)?, "Listening");
    let returned: MultiValue = on_name_changed.call("GleamPart")?;
    assert_eq!(returned.into_vec(), [Value::Nil]);
    assert_eq!(
        messages
            .sequence_values::<String>()
            .collect::<mlua::Result<Vec<_>>>()?,
        ["Listening", "Part renamed to GleamPart"],
    );
    Ok(())
}

#[test]
fn a_tail_pipeline_walks_a_long_list_and_each_iteration_captures_its_own_arguments()
-> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(
        &lua,
        r#"pub fn empty() -> List(String) {
  []
}

pub fn prepend(name: String, names: List(String)) -> List(String) {
  [name, ..names]
}

pub fn visit(names: List(String), report: fn(String, fn() -> String) -> Nil) -> Nil {
  walk(names, report, leading: "a", trailing: "b")
}

fn walk(
  names: List(String),
  report: fn(String, fn() -> String) -> Nil,
  leading left: String,
  trailing right: String,
) -> Nil {
  case names {
    [] -> Nil
    [name, ..rest] -> {
      report(name, fn() { left <> right })
      rest |> walk(report, leading: right, trailing: left)
    }
  }
}
"#,
    )?;
    let result: (usize, String, String) = lua
        .load(
            r"local exports = ...
local names = exports.empty()
for index = 25000, 1, -1 do
    names = exports.prepend(tostring(index), names)
end
local count = 0
local saved = {}
exports.visit(names, function(name, read_prefix)
    count += 1
    assert(name == tostring(count))
    if count <= 2 then
        saved[count] = read_prefix
    end
end)
return count, saved[1](), saved[2]()
",
        )
        .call(exports)?;
    assert_eq!(result, (25_000, "ab".to_owned(), "ba".to_owned()));
    Ok(())
}

#[test]
fn a_pipeline_evaluates_each_stage_once_and_in_order() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(
        &lua,
        r#"fn frame(opening start: String, content item: String, closing end: String) -> String {
  start <> item <> end
}

pub fn caption(read: fn(String) -> String) -> String {
  let outer_frame = frame(opening: "[", content: _, closing: "]")
  let item = "Sword"
    |> read
    |> frame(opening: read("<"), content: _, closing: read(">"))
    |> read
  outer_frame(item)
}
"#,
    )?;
    let observed: (String, String) = lua
        .load(
            r#"local module = ...
local reads = {}
local caption = module.caption(function(text)
    table.insert(reads, text)
    return text
end)
return caption, table.concat(reads, ",")
"#,
        )
        .call(exports)?;

    assert_eq!(
        observed,
        ("[<Sword>]".to_owned(), "Sword,<,>,<Sword>".to_owned())
    );
    Ok(())
}

#[test]
fn a_use_body_runs_only_when_the_caller_invokes_the_callback() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(
        &lua,
        r#"pub fn describe(
  fetch: fn(fn(String) -> String) -> String,
  publish: fn(String) -> String,
) -> String {
  use name <- fetch()
  publish("Found " <> name)
}
"#,
    )?;
    let observed: (String, String, String) = lua
        .load(
            r#"local module = ...
local published = {}
local function publish(message)
    table.insert(published, message)
    return message .. "!"
end

local missing = module.describe(function(_continue)
    return "Missing"
end, publish)
local found = module.describe(function(callback)
    return callback("Shield")
end, publish)

return missing, found, table.concat(published, ",")
"#,
        )
        .call(exports)?;

    assert_eq!(
        observed,
        (
            "Missing".to_owned(),
            "Found Shield!".to_owned(),
            "Found Shield".to_owned()
        ),
    );
    Ok(())
}

#[test]
fn a_list_case_selects_an_exact_length_after_evaluating_elements_in_order()
-> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(
        &lua,
        r#"pub fn describe(read: fn(String) -> String) -> String {
  let length = case [read("arch"), read("gate")] {
    [_] -> "one"
    [first, second] -> first <> "+" <> second
    [_, _, _, ..] -> "many"
    [] -> "empty"
  }
  "parts: " <> length
}
"#,
    )?;
    let result: (String, String) = lua
        .load(
            r#"local exports = ...
local seen = {}
local caption = exports.describe(function(name)
    table.insert(seen, name)
    return name
end)
return caption, table.concat(seen, ",")
"#,
        )
        .call(exports)?;
    assert_eq!(
        result,
        ("parts: arch+gate".to_owned(), "arch,gate".to_owned())
    );
    Ok(())
}

#[test]
fn gleam_calls_a_named_export_from_an_existing_luau_module() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let luau = compile_demo(
        r#"
@external(javascript, "roblox:./tests/fixtures/luau/inventory_item_names", "itemName")
pub fn item_name(slot: String) -> String

pub fn describe_item(slot: String) -> String {
  item_name(slot) <> "!"
}
"#,
    )
    .output?;
    // mlua anchors relative requires at the package root for chunks named after Rust files.
    let exports: Table = lua.load(&luau).set_name(concat!("@", file!())).call(())?;

    let describe_item: Function = exports.raw_get("describe_item")?;
    assert_eq!(describe_item.call::<String>("Shield")?, "Item Shield!");

    let item_name: Function = exports.raw_get("item_name")?;
    let values: MultiValue = item_name.call("Potion")?;
    assert_eq!(
        values.into_vec(),
        [Value::String(lua.create_string("Item Potion")?)]
    );
    Ok(())
}

#[test]
fn a_gleam_module_calls_qualified_and_renamed_imports_from_another_module()
-> Result<(), ModuleTestError> {
    let output = compile_modules(&[
        GleamModule {
            module_name: "ui/backpack",
            source: r#"
import shared/inventory.{item_label as catalog_label} as catalog

pub fn describe_item(slot: String) -> String {
  catalog.item_name(slot) <> " / " <> catalog_label(slot)
}
"#,
        },
        GleamModule {
            module_name: "shared/inventory",
            source: r#"
pub fn item_name(slot: String) -> String {
  "Item " <> slot
}

@internal
pub fn item_label(slot: String) -> String {
  slot <> " (common)"
}
"#,
        },
    ])
    .output?;
    let directory = test_directory()?;
    for (module_name, source) in output {
        let module_file = directory.path().join(module_name).with_extension("luau");
        write_source(&module_file, &source)?;
    }
    let lua = Lua::new();
    let exports: Table = lua.load(directory.path().join("ui/backpack.luau")).eval()?;
    let describe_item: Function = exports.raw_get("describe_item")?;
    assert_eq!(
        describe_item.call::<String>("Shield")?,
        "Item Shield / Shield (common)"
    );
    Ok(())
}

#[test]
fn a_gleam_project_calls_a_function_from_hex_in_luau() -> Result<(), ModuleTestError> {
    let directory = test_directory()?;
    let root = directory.path();
    write_hex_project(root)?;

    let luau = root.join("luau");
    let output = compile_project(root).output?;
    assert!(output.keys().eq(["gleam/function", "hex_identity"]));
    let entrypoint = luau.join("hex_identity.luau");
    for (module, source) in output {
        write_source(&luau.join(module).with_extension("luau"), &source)?;
    }

    let lua = Lua::new();
    let exports: Table = lua.load(entrypoint.as_path()).call(())?;
    let item_title: Function = exports.raw_get("item_title")?;
    assert_eq!(item_title.call::<String>("Shield")?, "Item Shield");

    fs::remove_file(luau.join("gleam/function.luau"))?;
    let missing = Lua::new().load(entrypoint.as_path()).call::<Table>(());
    assert!(
        matches!(&missing, Err(mlua::Error::RuntimeError(reason)) if reason.contains("gleam/function")),
        "{missing:?}"
    );
    Ok(())
}

#[test]
fn modules_reuse_checkpoint_constants() -> Result<(), ModuleTestError> {
    let directory = test_directory()?;
    let root = directory.path();
    write_source(
        &root.join("gleam.toml"),
        r#"name = "checkpoint_game"
version = "0.1.0"
target = "javascript"

[dependencies]
checkpoint_settings = { path = "checkpoint_settings" }
"#,
    )?;
    write_source(
        &root.join("manifest.toml"),
        r#"packages = [
  { name = "checkpoint_settings", version = "0.1.0", build_tools = ["gleam"], requirements = [], source = "local", path = "checkpoint_settings" },
]

[requirements]
checkpoint_settings = { path = "checkpoint_settings" }
"#,
    )?;
    write_source(
        &root.join("checkpoint_settings/gleam.toml"),
        r#"name = "checkpoint_settings"
version = "0.1.0"
target = "javascript"
"#,
    )?;
    write_source(
        &root.join("checkpoint_settings/src/presets/labels.gleam"),
        "pub const labels = [\"Spawn\"]\n",
    )?;
    write_source(
        &root.join("checkpoint_settings/src/presets/defaults.gleam"),
        r#"import presets/labels

pub type Settings {
  Settings(name: String, position: #(Float, Float, Float), labels: List(String))
}

pub const default = Settings(
  position: position,
  labels: [name, ..labels.labels],
  name:,
)

pub const alias = default
pub const describe = title

const name = "Check" <> "point"
const position = #(5.25, 0.75, -2.5)

fn title(settings: Settings) -> String {
  settings.name
}

pub fn matches_title(value: #(String, Int)) -> Bool {
  case value {
    candidate if candidate == #(name, 1) -> True
    _ -> False
  }
}
"#,
    )?;
    write_source(
        &root.join("src/checkpoint_game.gleam"),
        r#"import presets/defaults.{type Settings, alias as settings}

pub const checkpoint = settings

pub fn read() -> Settings {
  defaults.default
}

pub fn description(value: Settings) -> String {
  case value {
    candidate if candidate == defaults.default -> defaults.describe(candidate)
    _ -> "Other"
  }
}

pub fn matches_title(value: #(String, Int)) -> Bool {
  defaults.matches_title(value)
}
"#,
    )?;

    let output = compile_project(root).output?;
    let luau = root.join("luau");
    for (name, source) in output {
        write_source(&luau.join(name).with_extension("luau"), &source)?;
    }
    let lua = Lua::new();
    let exports: Table = lua
        .load(luau.join("checkpoint_game.luau").as_path())
        .call(())?;
    lua.load(
        r#"local module = ...
local settings = module.checkpoint
assert(rawequal(settings, module.read()), "aliased and qualified constants share their value")
assert(rawequal(module.read(), module.read()), "each read reuses the initialized constant")
assert(settings[1] == "Checkpoint", "string constant concatenation")
assert(settings[2][1] == 5.25 and settings[2][2] == 0.75 and settings[2][3] == -2.5)
assert(settings[3].first == "Checkpoint" and settings[3].rest.first == "Spawn")
assert(module.description(settings) == "Checkpoint", "function-valued constant and qualified guard")
assert(module.matches_title({ "Checkpoint", 1 }), "guard literal reads the initialized local constant")
assert(not module.matches_title({ "Spawn", 1 }), "false guard falls through")
"#,
    )
    .call::<()>(exports)?;
    Ok(())
}

fn write_hex_project(root: &Path) -> io::Result<()> {
    let dependency = root.join("build/packages/gleam_stdlib");
    let fixture = Path::new("tests/fixtures/gleam/hex_identity");
    for file in ["gleam.toml", "manifest.toml", "src/hex_identity.gleam"] {
        write_source(&root.join(file), &fs::read_to_string(fixture.join(file))?)?;
    }
    for file in [
        "gleam.toml",
        "src/gleam/function.gleam",
        "src/gleam/io.gleam",
    ] {
        let source = fs::read_to_string(fixture.join("gleam_stdlib").join(file))?;
        write_source(&dependency.join(file), &source)?;
    }

    Ok(())
}

#[test]
fn a_project_reports_when_its_locked_hex_requirement_changed() -> Result<(), ModuleTestError> {
    let directory = test_directory()?;
    let root = directory.path().canonicalize()?;
    write_hex_project(&root)?;
    let config = root.join("gleam.toml");
    let manifest = root.join("manifest.toml");
    let requested = Requirement::hex("== 1.0.5").map_err(CompileModuleError::from)?;
    let locked = Requirement::hex("== 1.1.0").map_err(CompileModuleError::from)?;
    fs::write(
        &config,
        r#"name = "hex_identity"

[dependencies]
gleam_stdlib = "== 1.0.5"
"#,
    )?;

    let result = compile_project(&root).output;
    assert!(
        matches!(&result, Err(CompileProjectError::ManifestRequirementChanged {
            config: config_path,
            manifest: manifest_path,
            package,
            requested: configured,
            recorded: Some(recorded),
        }) if config_path == &config && manifest_path == &manifest && package == "gleam_stdlib"
            && configured.as_ref() == &requested && recorded.as_ref() == &locked),
        "{result:?}"
    );
    Ok(())
}

#[test]
fn a_standalone_module_keeps_package_internal_functions_out_of_its_exports()
-> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(
        &lua,
        r#"
@internal
pub fn item_name() -> String {
  "Shield"
}

pub fn describe_item() -> String {
  item_name() <> "!"
}
"#,
    )?;
    let describe_item: Function = exports.raw_get("describe_item")?;
    assert_eq!(describe_item.call::<String>(())?, "Shield!");
    assert_eq!(exports.raw_get::<Value>("item_name")?, Value::Nil);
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
fn tuples_keep_their_positions_and_evaluate_elements_in_order() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(
        &lua,
        "pub fn make(read: fn(Int) -> Int, gap: fn(Int) -> Nil) {
  #(read(1), gap(2), read(3))
}

pub fn unpack(tuple: #(Int, Nil, Int), combine: fn(Int, Nil, Int) -> Int) {
  let #(first, middle, last) = tuple
  combine(first, middle, last)
}

pub fn unpack_literal(read: fn(Int) -> Int, gap: fn(Int) -> Nil) {
  let #(first, _, last) = #(read(1), gap(2), read(3))
  first * 100 + last
}

pub fn nest(first: Bool, tuple: #(Int, Nil, Int)) {
  #(first, tuple)
}

pub fn choose(tuple: #(Bool, #(Int, Nil, Int))) {
  case tuple {
    #(True, #(first, Nil, _)) -> first
    #(False, inner) -> inner.2
  }
}

pub fn keep_alias(value: Int) {
  let #(first, _) as pair = #(value, Nil)
  first + pair.0
}

pub fn empty_and_singleton(value: String) {
  let #() = #()
  let #(item) = #(value)
  #(item)
}
",
    )?;
    lua.load(
        r#"local module = ...
local reads = {}
local function read(index)
    table.insert(reads, index)
    return index * 10, 999
end

local function gap(index)
    table.insert(reads, index)
    return nil, 999
end

local tuple = module.make(read, gap)
assert(table.concat(reads, ",") == "1,2,3", "tuple literal evaluation order")
assert(tuple[4] == nil, "extra Luau return value escaped into the tuple")
assert(module.unpack(tuple, function(first, middle, last)
    assert(middle == nil, "the middle Nil slot was lost")
    return first * 100 + last
end) == 1030, "unpacked tuple values")

table.clear(reads)
assert(module.unpack_literal(read, gap) == 1030, "unpacked literal values")
assert(table.concat(reads, ",") == "1,2,3", "unpacked literal evaluation order")
assert(module.choose(module.nest(true, tuple)) == 10, "nested tuple pattern")
assert(module.choose(module.nest(false, tuple)) == 30, "tuple indexing")
assert(module.keep_alias(9) == 18, "binding the whole tuple and its first slot")
assert(module.empty_and_singleton("only")[1] == "only", "empty and singleton tuple patterns")
"#,
    )
    .call::<()>(exports)?;
    Ok(())
}

#[test]
fn false_case_guards_keep_matching() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(
        &lua,
        r#"pub type Offer {
  Offer(value: #(Int, Bool))
  Missing
}

pub fn offer(amount: Int, blocked: Bool) -> Offer {
  Offer(value: #(amount, blocked))
}

pub fn missing() -> Offer {
  Missing
}

pub fn describe(
  read: fn() -> Offer,
  floor: Int,
  report: fn(String) -> String,
) -> String {
  let floor = case read() {
    Offer(value: floor) if floor.0 < 0 -> report("negative")
    Offer(value:) if !value.1 && value.0 == floor -> report("exact")
    Offer(value:) if value.0 > floor -> {
      let label = case value.1 {
        True -> "blocked above"
        False -> "above"
      }
      report(label)
    }
    Offer(..) -> report("fallback")
    Missing -> report("missing")
  }
  floor
}
"#,
    )?;
    lua.load(
        r#"local module = ...
local cases = {
    { offer = module.offer(-1, false), expected = "negative" },
    { offer = module.offer(6, false), expected = "exact" },
    { offer = module.offer(8, false), expected = "above" },
    { offer = module.offer(8, true), expected = "blocked above" },
    { offer = module.offer(3, false), expected = "fallback" },
    { offer = module.offer(6, true), expected = "fallback" },
    { offer = module.missing(), expected = "missing" },
}

for _, case in cases do
    local reads, reports = 0, 0
    local actual = module.describe(function()
        reads += 1
        return case.offer
    end, 6, function(label)
        reports += 1
        return label
    end)
    assert(actual == case.expected, "expected " .. case.expected .. ", got " .. tostring(actual))
    assert(reads == 1, "the case subject must be evaluated once")
    assert(reports == 1, "only the selected branch must run")
end
"#,
    )
    .call::<()>(exports)?;
    Ok(())
}

#[test]
fn literal_and_prefix_patterns_choose_the_first_matching_unguarded_path()
-> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(&lua, include_str!("fixtures/gleam/literal_patterns.gleam"))?;
    lua.load(
        r#"local module = ...
assert(module.integer(-42) == "negative")
assert(module.integer(3) == "two or three")
assert(module.integer(4) == "other")
assert(module.fraction(-1.25) == "negative")
assert(module.fraction(1.25) == "positive")
assert(module.fraction(1.2) == "other")
local prefix = "a.*é\n"
assert(module.string(prefix .. "exact", true) == "literal")
assert(module.string(prefix .. "exact", false) == prefix .. "|exact")
assert(module.string(prefix .. "skip", false) == prefix)
assert(module.string(prefix, false) == prefix .. "|")
assert(module.string("b:abc", false) == "b:|abc")
assert(module.string("not at start " .. prefix, false) == "other")
assert(module.string("abcé\n", false) == "other")
assert(module.overlapping("item:deep:clue", true) == "deep")
assert(module.overlapping("item:deep:clue", false) == "deep:clue")
assert(module.overlapping("item:clue", false) == "clue")
assert(module.matching_prefix_only("item:label", false))
assert(not module.matching_prefix_only("item:clue", false))
assert(module.exact_suffix("item:label", false))
assert(not module.exact_suffix("item:label-longer", false))
assert(not module.exact_suffix("item:label", true))
assert(module.escaped_prefix("éclue", true) == "first")
assert(module.escaped_prefix("éclue", false) == "é|clue")
assert(module.escaped_prefix("clue", false) == "other")
assert(module.escaped_literal("é", true) == "first")
assert(module.escaped_literal("é", false) == "second")
assert(module.signed_zero(0.0, true) == "first")
assert(module.signed_zero(-0.0, false) == "second")
assert(module.signed_zero(0.1, false) == "other")
"#,
    )
    .call::<()>(exports)?;
    Ok(())
}

#[test]
fn prefix_paths_that_do_not_use_the_suffix_allocate_nothing_per_match()
-> Result<(), ModuleTestError> {
    let lua = Lua::new();
    lua.set_compiler(Compiler::new().set_optimization_level(2));
    let exports = run_luau_module(&lua, include_str!("fixtures/gleam/literal_patterns.gleam"))?;
    let (match_all, warm, subjects): (Function, Table, Table) = lua
        .load(
            r#"local module = ...
local subjects = {}
for index = 1, 1000 do
    subjects[index] = "item:" .. string.rep("x", 120) .. index
end
local function match_all(inputs)
    for _, value in inputs do
        assert(module.matching_prefix_only(value, true))
        assert(module.assert_prefix_only(value) == value)
        assert(not module.exact_suffix(value, false))
        assert(module.unused_suffix(value))
        assert(module.assert_unused_suffix(value) == value)
    end
end
return match_all, {"item:warm"}, subjects
"#,
        )
        .call(exports)?;
    match_all.call::<()>(warm)?;
    lua.gc_collect()?;
    lua.gc_stop();
    let before = lua.used_memory();
    match_all.call::<()>(subjects)?;
    let after = lua.used_memory();
    assert_eq!(after, before);
    Ok(())
}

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
local reads, messages = 0, 0
local expected
local function read()
    reads += 1
    return { first = expected }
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

local values = { first = 1, rest = { first = 2 } }
assert(module.terminal_bind(values) == values)
ok, failure = pcall(module.terminal_bind, nil)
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
        include_str!("fixtures/gleam/runtime_diagnostics.gleam"),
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
    lua.load(include_str!("fixtures/luau/runtime_diagnostics.luau"))
        .call::<()>((exports, reporting))?;
    Ok(())
}

#[test]
fn equality_compares_gleam_values_in_expressions_and_guards() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(&lua, include_str!("fixtures/gleam/value_equality.gleam"))?;
    lua.load(
        r#"local module = ...
local cases = {
    { "tuple elements including Nil", module.tuple(4), module.tuple(4), true },
    { "tuple values after Nil", module.tuple(4), module.tuple(8), false },
    { "list elements", module.list(1, 2), module.list(1, 2), true },
    { "list order", module.list(1, 2), module.list(2, 1), false },
    { "empty lists", module.empty_list(), module.empty_list(), true },
    { "Nil list elements", module.list_with_nil(), module.list_with_nil(), true },
    { "one Nil versus empty", module.list_with_nil(), module.empty_list(), false },
    { "empty versus one Nil", module.empty_list(), module.list_with_nil(), false },
    { "custom type fields", module.reserved(4), module.reserved(4), true },
    { "nested fields differ", module.reserved(4), module.reserved(8), false },
    { "tags differ with identical fields", module.reserved(4), module.held(4), false },
    { "zero-field constructor", module.available(), module.available(), true },
}

for _, case in cases do
    local label, first, second, expected = table.unpack(case, 1, 4)
    for _, compare in { module.compare, module.compare_in_guards } do
        local result = compare(first, second)
        assert(result[1] == expected, label .. " equality")
        assert(result[2] == not expected, label .. " inequality")
    end
end

assert(module.matches_literals(module.tuple(4), module.list(1, 2), module.reserved(4)))
assert(not module.matches_literals(module.tuple(8), module.list(1, 2), module.reserved(4)))
assert(not module.matches_literals(module.tuple(4), module.list(1, 3), module.reserved(4)))
assert(not module.matches_literals(module.tuple(4), module.empty_list(), module.reserved(4)))
assert(not module.matches_literals(module.tuple(4), module.list(1, 2), module.held(4)))

local reads = {}
assert(module.compare_calls(function(index)
    table.insert(reads, index)
    return module.tuple(4)
end))
assert(table.concat(reads, ",") == "1,2", "equality operands must run once, left to right")

local long = module.prepend(50000, module.tuple(4), module.empty_list())
local same = module.prepend(50000, module.tuple(4), module.empty_list())
local longer = module.prepend(1, module.tuple(4), same)
assert(module.compare(long, same)[1], "equal long lists of tuples")
assert(module.compare_in_guards(long, longer)[2], "different long list lengths in guards")
"#,
    )
    .call::<()>(exports)?;
    Ok(())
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
            reason: LuauRefusal::ExternalFunction,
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
