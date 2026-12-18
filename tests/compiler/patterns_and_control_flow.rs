use mlua::{Function, Lua, Table, chunk::Compiler};

use crate::harness::{ModuleTestError, run_luau_module};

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
    let exports = run_luau_module(
        &lua,
        include_str!("../fixtures/gleam/literal_patterns.gleam"),
    )?;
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
    let exports = run_luau_module(
        &lua,
        include_str!("../fixtures/gleam/literal_patterns.gleam"),
    )?;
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
