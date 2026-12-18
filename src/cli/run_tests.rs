use std::{
    collections::BTreeMap,
    fs,
    io::{self, Write},
    path::{Path, PathBuf},
    time::Instant,
};

use gleam_luau::{CompileProjectError, compile_project_tests};
use mlua::{Function, Lua, Table};

use super::{
    build_project::{PreviousBuild, StageError, StageOutputRequest, write_staged_output},
    diagnostics::{CountLabel, format_compile_error, format_count, print_warnings},
    output_directory::CleanPolicy,
};

/// Why `gleam-luau test` could not complete or reported failing tests.
#[derive(Debug, thiserror::Error)]
pub(crate) enum TestError {
    /// Compiling the Gleam project and its tests to Luau failed.
    #[error("{}", format_compile_error(.0))]
    Compile(#[from] Box<CompileProjectError>),
    /// Staging compiled modules and runtime files into the temporary directory failed.
    #[error(transparent)]
    Stage(#[from] StageError),
    /// A temporary staging directory for running tests could not be created.
    #[error("could not create temporary test directory: {cause}")]
    CreateTemporaryDirectory {
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// The file that loads each test module could not be written beside the staged modules.
    #[error("could not write the test loader {path:?}: {cause}")]
    WriteTestRunner {
        /// Where the loader was to be written.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// The embedded Luau runtime reported an error while inspecting a test module.
    #[error("Luau runtime error in {module_name:?}: {cause}")]
    LuauRuntime {
        /// The Gleam test module being inspected.
        module_name: String,
        /// The Luau VM error.
        #[source]
        cause: Box<mlua::Error>,
    },
    /// One or more Gleam tests failed during `gleam-luau test`.
    #[error("{failed} of {} tests failed", passed + failed)]
    TestsFailed {
        /// Number of tests that passed.
        passed: usize,
        /// Number of tests that failed.
        failed: usize,
    },
}

/// Parameters for compiling and running a Gleam project's tests in an embedded Luau VM.
pub(super) struct RunTestsRequest<'args> {
    /// Path to the Gleam project directory containing `gleam.toml`.
    pub(super) project_root: &'args Path,
    /// Optional case-sensitive substring filter matched against `<module>.<function>`.
    pub(super) filter: Option<&'args str>,
    /// Additional directories of native `.luau` runtime files to copy alongside test output.
    pub(super) runtime_directories: &'args [PathBuf],
    /// Clock used to measure test execution duration.
    pub(super) now: &'args dyn Fn() -> Instant,
}

/// The file that loads each test module. The hyphens keep it apart from every Gleam module.
const TEST_RUNNER_FILE: &str = "gleam-luau-test-runner.luau";

/// Requires the module path it is called with.
const TEST_RUNNER_SOURCE: &str = "local path = ...\nreturn require(path)\n";

/// Writes the loader beside the staged modules, refusing to replace a staged file.
fn write_test_runner(runner_path: &Path) -> Result<(), TestError> {
    let mut file = fs::OpenOptions::new()
        .write(true)
        .create_new(true)
        .open(runner_path)
        .map_err(|cause| TestError::WriteTestRunner {
            path: runner_path.to_path_buf(),
            cause,
        })?;
    file.write_all(TEST_RUNNER_SOURCE.as_bytes())
        .map_err(|cause| TestError::WriteTestRunner {
            path: runner_path.to_path_buf(),
            cause,
        })
}

enum TestOutcome {
    Passed,
    Failed,
}

/// Compiles the project's tests, stages them into a temporary directory, and runs matching
/// `*_test` functions in an embedded Luau VM.
pub(super) fn run_tests(request: &RunTestsRequest<'_>) -> Result<(), TestError> {
    let compilation = compile_project_tests(request.project_root);
    print_warnings(&compilation.warnings);
    let compiled = compilation.output.map_err(Box::new)?;

    let staging_directory =
        tempfile::tempdir().map_err(|cause| TestError::CreateTemporaryDirectory { cause })?;
    let empty_declarations = BTreeMap::new();
    write_staged_output(&StageOutputRequest {
        project_root: request.project_root,
        modules: &compiled.modules,
        declaration_modules: &empty_declarations,
        package_roots: &compiled.package_roots,
        external_luau_modules: &compiled.external_luau_modules,
        runtime_directories: request.runtime_directories,
        output_directory: staging_directory.path(),
        clean_policy: CleanPolicy::PreserveExisting,
        previous_build: PreviousBuild::Unknown,
    })?;

    // Each test module is loaded the way a module loads another, by a require from a file at
    // the top of the staging folder, so the module's own requires resolve as they do in the
    // game whether Rojo builds it from `name.luau` or `name/init.luau`. Luau resolves a
    // require from the file that holds it, so the loader is a real file.
    let runner_path = staging_directory.path().join(TEST_RUNNER_FILE);
    write_test_runner(&runner_path)?;
    let lua = Lua::new();
    let load_module = lua
        .load(runner_path.as_path())
        .into_function()
        .map_err(|cause| TestError::LuauRuntime {
            module_name: TEST_RUNNER_FILE.to_owned(),
            cause: Box::new(cause),
        })?;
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
        let module_table = match load_module.call::<Table>(format!("./{module_name}")) {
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
                .map_err(|cause| TestError::LuauRuntime {
                    module_name: module_name.to_owned(),
                    cause: Box::new(cause),
                })?;
            outcomes.push(execute_test_function(
                &qualified_name,
                &function,
                request.now,
            ));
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

fn execute_test_function(
    qualified_name: &str,
    function: &Function,
    now: &dyn Fn() -> Instant,
) -> TestOutcome {
    let started = now();
    match function.call::<()>(()) {
        Ok(()) => {
            let elapsed = now().saturating_duration_since(started);
            println!("PASS {qualified_name} ({} ms)", elapsed.as_millis());
            TestOutcome::Passed
        }
        Err(cause) => {
            let elapsed = now().saturating_duration_since(started);
            println!(
                "FAIL {qualified_name} ({} ms)\n  {cause}",
                elapsed.as_millis()
            );
            TestOutcome::Failed
        }
    }
}

fn report_test_summary(outcomes: &[TestOutcome]) -> Result<(), TestError> {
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
        return Err(TestError::TestsFailed { passed, failed });
    }
    Ok(())
}
