use std::{fs, io, path::Path};

use gleam_core::requirement::Requirement;
use gleam_luau::{
    CompileModuleError, CompileProjectError, GleamModule, compile_modules, compile_project,
};
use mlua::{Function, Lua, Table};

use crate::harness::{ModuleTestError, test_directory, write_source};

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

pub fn read() -> Settings { defaults.default }
pub fn name(value: Settings) -> String { value.name }
pub fn position_is(value: Settings, x: Float, y: Float, z: Float) -> Bool { value.position == #(x, y, z) }
pub fn labels_are(value: Settings, first: String, second: String) -> Bool { value.labels == [first, second] }

pub fn description(value: Settings) -> String {
  case value {
    candidate if candidate == defaults.default -> defaults.describe(candidate)
    _ -> "Other"
  }
}

pub fn matches_title(value: #(String, Int)) -> Bool { defaults.matches_title(value) }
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
assert(module.name(settings) == "Checkpoint", "string constant concatenation")
assert(module.position_is(settings, 5.25, 0.75, -2.5), "tuple constant")
assert(module.labels_are(settings, "Checkpoint", "Spawn"), "list constant built from another module")
assert(not module.labels_are(settings, "Spawn", "Checkpoint"), "list order is kept")
assert(module.description(settings) == "Checkpoint", "function-valued constant and qualified guard")
assert(module.matches_title({ "Checkpoint", 1 }), "guard literal reads the initialized local constant")
assert(not module.matches_title({ "Spawn", 1 }), "false guard falls through")
"#,
    )
    .call::<()>(exports)?;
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
