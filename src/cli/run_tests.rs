use std::{
    collections::BTreeMap,
    path::{Path, PathBuf},
    time::Instant,
};

use gleam_luau::compile_project_tests;
use mlua::{Function, Lua, Table};

use super::{
    CliError, CountLabel, format_count,
    output_directory::CleanPolicy,
    write_output::{StageOutputRequest, module_relative_path, print_warnings, write_staged_output},
};

/// Parameters for compiling and running a Gleam project's tests in an embedded Luau VM.
pub(super) struct RunTestsRequest<'args> {
    /// Path to the Gleam project directory containing `gleam.toml`.
    pub(super) project_root: &'args Path,
    /// Optional case-sensitive substring filter matched against `<module>.<function>`.
    pub(super) filter: Option<&'args str>,
    /// Additional directories of native `.luau` runtime files to copy alongside test output.
    pub(super) runtime_directories: &'args [PathBuf],
}

enum TestOutcome {
    Passed,
    Failed,
}

/// Compiles the project's tests, stages them into a temporary directory, and runs matching
/// `*_test` functions in an embedded Luau VM.
pub(super) fn run_tests(request: &RunTestsRequest<'_>) -> Result<(), CliError> {
    let compilation = compile_project_tests(request.project_root);
    print_warnings(&compilation.warnings);
    let compiled = compilation.output.map_err(Box::new)?;

    let staging_dir = tempfile::tempdir().map_err(|cause| CliError::CreateTempDir { cause })?;
    let empty_declarations = BTreeMap::new();
    write_staged_output(&StageOutputRequest {
        modules: &compiled.modules,
        dts_modules: &empty_declarations,
        package_roots: &compiled.package_roots,
        external_luau_modules: &compiled.external_luau_modules,
        runtime_directories: request.runtime_directories,
        output_directory: staging_dir.path(),
        clean_policy: CleanPolicy::PreserveExisting,
    })?;

    let lua = Lua::new();
    let mut outcomes = Vec::new();
    for test_module in &compiled.test_modules {
        let module_name = test_module.module_name.as_str();
        let matched_tests = test_module
            .test_functions
            .iter()
            .map(|function_name| {
                (
                    function_name.as_str(),
                    format!("{module_name}.{function_name}"),
                )
            })
            .filter(|(_, qualified_name)| matches_filter(qualified_name, request.filter))
            .collect::<Vec<_>>();
        if matched_tests.is_empty() {
            continue;
        }
        let module_path = staging_dir.path().join(module_relative_path(module_name));
        let module_table = match lua.load(module_path.as_path()).call::<Table>(()) {
            Ok(table) => table,
            Err(cause) => {
                println!("FAIL {module_name} (module load)\n  {cause}");
                outcomes.push(TestOutcome::Failed);
                continue;
            }
        };
        for (function_name, qualified_name) in matched_tests {
            let function = module_table
                .get::<Function>(function_name)
                .map_err(|cause| CliError::LuauRuntime {
                    module_name: module_name.to_owned(),
                    cause: Box::new(cause),
                })?;
            outcomes.push(execute_test_function(&qualified_name, &function));
        }
    }

    report_test_summary(&outcomes)
}

#[must_use]
fn matches_filter(qualified_name: &str, filter: Option<&str>) -> bool {
    match filter {
        Some(pattern) => qualified_name.contains(pattern),
        None => true,
    }
}

fn execute_test_function(qualified_name: &str, function: &Function) -> TestOutcome {
    let started = Instant::now();
    match function.call::<()>(()) {
        Ok(()) => {
            println!(
                "PASS {qualified_name} ({} ms)",
                started.elapsed().as_millis()
            );
            TestOutcome::Passed
        }
        Err(cause) => {
            println!(
                "FAIL {qualified_name} ({} ms)\n  {cause}",
                started.elapsed().as_millis()
            );
            TestOutcome::Failed
        }
    }
}

fn report_test_summary(outcomes: &[TestOutcome]) -> Result<(), CliError> {
    let mut passed = 0;
    let mut failed = 0;
    for outcome in outcomes {
        match outcome {
            TestOutcome::Passed => passed += 1,
            TestOutcome::Failed => failed += 1,
        }
    }
    let total = passed + failed;
    if total == 0 {
        println!("No matching tests found");
        return Ok(());
    }
    let test_label = format_count(
        total,
        &CountLabel {
            singular: "test",
            plural: "tests",
        },
    );
    println!("Ran {test_label}: {passed} passed, {failed} failed");
    if failed > 0 {
        return Err(CliError::TestsFailed { passed, failed });
    }
    Ok(())
}
