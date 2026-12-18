use mlua::{Function, Lua, MultiValue, Table, Value};

use crate::harness::{ModuleTestError, compile_demo, run_luau_module};

#[test]
fn public_export_keeps_its_name_and_calls_a_private_function() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(
        &lua,
        include_str!("../fixtures/gleam/module_functions.gleam"),
    )?;

    let greet: Function = exports.raw_get("end")?;
    assert_eq!(
        greet.call::<String>("O'Neil")?,
        "O'Neil: \"star\" \\ ★\nnext"
    );
    assert_eq!(exports.raw_get::<Value>("decorate")?, Value::Nil);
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
fn equality_compares_gleam_values_in_expressions_and_guards() -> Result<(), ModuleTestError> {
    let lua = Lua::new();
    let exports = run_luau_module(&lua, include_str!("../fixtures/gleam/value_equality.gleam"))?;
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
