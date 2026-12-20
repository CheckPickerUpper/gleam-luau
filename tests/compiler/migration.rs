use crate::harness::{test_directory, write_source};
use std::{
    fs, io,
    path::Path,
    process::{Command, Output},
};

fn converter() -> Command {
    Command::new(env!("CARGO_BIN_EXE_gleam-luau"))
}

fn success(output: &Output) -> io::Result<()> {
    if output.status.success() {
        return Ok(());
    }
    Err(io::Error::other(format!(
        "{}\n{}",
        String::from_utf8_lossy(&output.stdout),
        String::from_utf8_lossy(&output.stderr)
    )))
}

fn convert(input: &Path, destination: &Path) -> io::Result<Output> {
    converter()
        .arg("convert")
        .arg(input)
        .arg("--out")
        .arg(destination)
        .output()
}

fn compare(original: &Path, candidate: &Path, scenario: &Path) -> io::Result<Output> {
    converter()
        .arg("compare")
        .arg(original)
        .arg(candidate)
        .arg("--scenario")
        .arg(scenario)
        .output()
}

#[test]
fn play_the_same_round_from_original_emitted_and_rebuilt_sources() -> io::Result<()> {
    let scratch = test_directory()?;
    let root = Path::new("examples/migration");
    let original = root.join("original");
    let scenario = root.join("play.luau");
    let project = scratch.path().join("converted");
    success(&convert(&original, &project)?)?;
    let native = project.join("native");
    assert!(project.join("src/round_impl.gleam").is_file());
    assert_ne!(
        fs::read(original.join("round.luau"))?,
        fs::read(native.join("round.luau"))?
    );
    assert!(project.join("src/scoring.gleam").is_file());
    let rebuilt = scratch.path().join("rebuilt");
    success(
        &converter()
            .arg("build")
            .arg("--project")
            .arg(&project)
            .arg("--out")
            .arg(&rebuilt)
            .args(["--require-style", "string-path", "--runtime-dir"])
            .arg(native)
            .output()?,
    )?;
    for tree in [project.join("luau"), rebuilt] {
        success(&compare(&original, &tree, &scenario)?)?;
    }
    Ok(())
}

#[test]
fn compare_language_features_through_the_original_exports() -> io::Result<()> {
    let scratch = test_directory()?;
    let input = scratch.path().join("original");
    let project = scratch.path().join("converted");
    let scenario = scratch.path().join("scenario.luau");
    write_source(
        &input.join("ops.luau"),
        r#"return {
   inferred = function(x) return x * 2 end,
   negate = function(a: number): number return -a end,
   invert = function(a: boolean): boolean return not a end,
   join = function(x: string): string return "hey" .. x end,
   all = function(a: boolean, b: boolean): boolean return a and b end,
   test = function(a: number): boolean return a > 0 and a < 1 end
}"#,
    )?;
    write_source(
        &input.join("logic.luau"),
        r"local m = {}
function m.optional(x: number?): number
    if x == nil then return 7 end
    return x + 1
end
function m.loop(limit)
    local total = 0
    for i = 4, 1, -1 do
        for k, v in ipairs({2, 0, 4, -1, 7}) do
            if v == 0 then continue end
            if v < 0 then break end
            total += v * i
            if total > limit then return total, i, k end
        end
    end
    return total
end
function m:make(start, ...)
    local state = {start, ...}
    local alias = state
    local total = start
    local function change(delta)
        total += delta
        alias[1] = if total == 0 then 0 elseif total < 0 then -math.abs(total) else total
        self.last = state[1]
        return state, nil, self.last
    end
    return change, alias
end
function m.multi(a, ...)
    local x, y = ...
    x, y = y, x
    return x, y, a, ...
end
function m.ops(x, text)
    return x ^ 2, x / 2, x // 2, x % 3, #text, string.upper(text) .. '!', (x ~= 0 and text or 'zero')
end
return m",
    )?;
    write_source(
        &scenario,
        r#"local ops = require("./ops")
for _, n in ipairs({-1, 0, 0.5, 1, 2}) do
    observe(ops.inferred(n), ops.negate(n), ops.test(n), ops.join("!"), ops.invert(n < 0), ops.all(n > 0, n < 1))
end
local m = require('./logic')
observe(m.optional(nil),m.optional(0))
for _, n in ipairs({0, 21, 90}) do observe(m.loop(n)) end
local change, alias = m:make(1, 3, nil, 5)
observe(alias, change(5))
observe(change(-7))
observe(alias, m.last)
observe(m.multi(7, 4, 9, nil, 1, nil))
for _, n in ipairs({0, 3, -4}) do observe(m.ops(n, "abc")) end"#,
    )?;
    success(&convert(&input, &project)?)?;
    assert!(project.join("src/logic_impl.gleam").is_file());
    let exports = fs::read_to_string(project.join("src/ops_impl.gleam"))?;
    assert!(exports.contains("export_inferred(v_x: Float) -> Float"));
    success(&compare(&input, &project.join("luau"), &scenario)?)
}

#[test]
fn generated_programs_match_their_originals() -> io::Result<()> {
    let scratch = test_directory()?;
    let input = scratch.path().join("original");
    let project = scratch.path().join("converted");
    let scenario = scratch.path().join("run.luau");
    let mut driver = Vec::new();
    for batch in 0..32 {
        let mut functions = Vec::new();
        driver.push(format!("do local m = require('./batch_{batch}')"));
        for shift in 0..8 {
            for (index, operator) in ["+", "-", "*", "<", ">=", "==", "~=", "<="]
                .iter()
                .enumerate()
            {
                let result = if index < 3 { "number" } else { "boolean" };
                let name = format!("f_{shift}_{index}");
                functions.push(format!("{name} = function(x: number): {result} local v = x + {batch} return (v * {shift}) {operator} x end"));
                driver.push(format!(
                    "for _, x in ipairs({{-9.25, 0, 1, 77.5}}) do observe(m.{name}(x)) end"
                ));
            }
        }
        driver.push("end".into());
        write_source(
            &input.join(format!("batch_{batch}.luau")),
            &format!("return {{ {} }}", functions.join(",\n")),
        )?;
    }
    write_source(&scenario, &driver.join("\n"))?;
    success(&convert(&input, &project)?)?;
    assert_eq!(fs::read_dir(project.join("src"))?.count(), 32);
    let output = compare(&input, &project.join("luau"), &scenario)?;
    success(&output)?;
    assert!(String::from_utf8_lossy(&output.stdout).contains("8192 observations matched"));
    Ok(())
}

#[test]
fn observation_changes_are_reported_at_the_first_difference() -> io::Result<()> {
    let scratch = test_directory()?;
    let input = scratch.path().join("original");
    let candidate = scratch.path().join("candidate");
    let scenario = scratch.path().join("run.luau");
    write_source(&scenario, "require('./play')(observe, advance)")?;
    let program = |action: &str| {
        format!("return function(record, tick) local a={{score=1}} record(a) {action} end")
    };
    write_source(&input.join("play.luau"), &program("record(a, nil, true)"))?;
    for change in [
        "record({score=1}, nil, true)",
        "record(a, true)",
        "record(true, nil, a)",
        "a.score=2 record(a, nil, true)",
        "tick(1) record(a, nil, true)",
        "",
    ] {
        write_source(&candidate.join("play.luau"), &program(change))?;
        let result = compare(&input, &candidate, &scenario)?;
        assert!(!result.status.success());
        assert!(String::from_utf8_lossy(&result.stderr).contains("observation 2 differs"));
    }
    Ok(())
}

#[test]
fn unresolved_or_invalid_input_cannot_publish_a_candidate() -> io::Result<()> {
    let scratch = test_directory()?;
    let input = scratch.path().join("original");
    let dest = scratch.path().join("converted");
    write_source(
        &input.join("maybe.luau"),
        "return {read = function(x: number?): number return x + 1 end}",
    )?;
    write_source(&input.join("invalid.luau"), "return +")?;
    assert!(!convert(&input, &dest)?.status.success());
    let report = fs::read_to_string(dest.join("report.json"))?;
    assert_eq!(report.matches("Blocked").count(), 2);
    assert!(!dest.join("luau").exists());
    assert!(!convert(&input, &dest)?.status.success());
    assert_eq!(report, fs::read_to_string(dest.join("report.json"))?);
    assert!(!convert(&input, &input.join("output"))?.status.success());
    assert!(!input.join("output").exists());
    Ok(())
}
