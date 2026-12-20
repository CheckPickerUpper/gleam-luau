mod build_project;
mod diagnostics;
mod generate_roblox;
mod luau_requires;
mod migration;
mod module_file_reading;
mod output_directory;
mod rojo;
mod run_tests;
mod watch;

use std::{path::PathBuf, time::Instant};

use build_project::{
    BuildError, BuildRequest, PreviousBuild, build_and_write, format_build_summary,
    report_build_error,
};
use clap::{Args, Parser, Subcommand, ValueEnum};
use diagnostics::{CountLabel, format_count, report_compile_error};
use generate_roblox::{GenerateRobloxCommandError, GenerateRobloxRequest, generate_roblox};
use gleam_luau::LuauRequireStyle;
use output_directory::CleanPolicy;
use rojo::{OutputDirectorySelection, resolve_output_directory, select_output_directory_source};
use run_tests::{RunTestsRequest, TestError, run_tests};
use watch::{WatchBuildOptions, WatchError, WatchRequest, run_watch};

/// Command-line interface for `gleam-luau`.
#[derive(Debug, Parser)]
#[command(
    name = "gleam-luau",
    version,
    about = "Compile Gleam projects to Luau for Roblox"
)]
struct Cli {
    /// The command to execute.
    #[command(subcommand)]
    command: Command,
}

/// Top-level subcommands supported by `gleam-luau`.
#[derive(Debug, Subcommand)]
enum Command {
    /// Convert a Luau source tree to a new Gleam project.
    Convert(migration::Conversion),
    /// Compare a scenario against two Luau trees in isolated VMs.
    Compare(migration::Comparison),
    /// Compile a Gleam project into a directory of `.luau` files.
    Build(BuildArguments),
    /// Run `*_test` functions in a Gleam project's `test/` directory.
    Test(TestArguments),
    /// Watch a Gleam project and rebuild `.luau` files when sources change.
    Watch(WatchArguments),
    /// Generate typed `gleam_roblox` Gleam modules from a Roblox `Full-API-Dump.json`.
    GenerateRoblox(GenerateRobloxArguments),
}

/// Options for `gleam-luau generate-roblox`.
#[derive(Debug, Args)]
struct GenerateRobloxArguments {
    /// Path to Roblox's `Full-API-Dump.json`.
    #[arg(long = "dump", value_name = "FILE")]
    dump: PathBuf,

    /// Output directory for generated `.gleam` source files.
    #[arg(long = "out", value_name = "DIR")]
    output: PathBuf,

    /// Remove stale `.gleam` files under `<out>/roblox/` after writing generated modules.
    #[arg(
        long = "clean",
        value_enum,
        num_args = 0,
        default_value_t = CleanPolicy::PreserveExisting,
        default_missing_value = "clean"
    )]
    clean_policy: CleanPolicy,
}

/// Options for `gleam-luau build`.
#[derive(Debug, Args)]
struct BuildArguments {
    /// Path to the Gleam project directory containing `gleam.toml`.
    #[arg(short = 'p', long = "project", value_name = "DIR", default_value = ".")]
    project: PathBuf,

    /// Output directory for generated `.luau` files, overriding Rojo detection.
    #[arg(short = 'o', long = "out", value_name = "DIR")]
    output: Option<PathBuf>,

    /// Path to a Rojo `*.project.json` file used when `--out` is omitted.
    #[arg(long = "rojo", value_name = "FILE")]
    rojo: Option<PathBuf>,

    /// Luau `require(...)` style used in emitted modules.
    #[arg(
        long = "require-style",
        value_enum,
        default_value_t = RequireStyleArgument::ModuleScript
    )]
    require_style: RequireStyleArgument,

    /// Additional directory containing native `.luau` runtime files to copy alongside output.
    #[arg(long = "runtime-dir", value_name = "DIR")]
    runtime_directories: Vec<PathBuf>,

    /// Remove existing `.luau`, `.lua` and `.d.ts` files inside the output directory before
    /// writing.
    #[arg(
        long = "clean",
        value_enum,
        num_args = 0,
        default_value_t = CleanPolicy::PreserveExisting,
        default_missing_value = "clean"
    )]
    clean_policy: CleanPolicy,
}

/// Options for `gleam-luau test`.
#[derive(Debug, Args)]
struct TestArguments {
    /// Path to the Gleam project directory containing `gleam.toml`.
    #[arg(short = 'p', long = "project", value_name = "DIR", default_value = ".")]
    project: PathBuf,

    /// Run only tests whose `<module>.<function>` name contains this substring.
    #[arg(long = "filter", value_name = "SUBSTRING")]
    filter: Option<String>,

    /// Additional directory containing native `.luau` runtime files to copy alongside test output.
    #[arg(long = "runtime-dir", value_name = "DIR")]
    runtime_directories: Vec<PathBuf>,
}

/// Options for `gleam-luau watch`.
#[derive(Debug, Args)]
struct WatchArguments {
    /// Build options reused on each rebuild.
    #[command(flatten)]
    build: BuildArguments,

    /// Quiet period in milliseconds after the last relevant change before rebuilding.
    #[arg(long = "debounce-ms", value_name = "MS", default_value_t = 100)]
    debounce_milliseconds: u64,
}

/// CLI selector for the emitted Luau `require(...)` form.
#[derive(Clone, Copy, Debug, ValueEnum)]
enum RequireStyleArgument {
    /// Resolve modules as Roblox `ModuleScript` instances from `script` or `game`.
    #[value(name = "module-script")]
    ModuleScript,
    /// Pass relative string paths to `require(...)` for Lune and string-path loaders.
    #[value(name = "string-path")]
    StringPath,
}

impl From<RequireStyleArgument> for LuauRequireStyle {
    fn from(style: RequireStyleArgument) -> Self {
        match style {
            RequireStyleArgument::ModuleScript => Self::ModuleScript,
            RequireStyleArgument::StringPath => Self::StringPath,
        }
    }
}

/// Why `gleam-luau` could not complete the requested command.
#[derive(Debug, thiserror::Error)]
pub(crate) enum CliError {
    /// Migration failed or the executions diverged.
    #[error(transparent)]
    Migration(#[from] migration::Failure),
    /// `gleam-luau build` failed.
    #[error(transparent)]
    Build(#[from] BuildError),
    /// `gleam-luau test` failed or reported failing tests.
    #[error(transparent)]
    Test(#[from] TestError),
    /// `gleam-luau watch` failed.
    #[error(transparent)]
    Watch(#[from] WatchError),
    /// `gleam-luau generate-roblox` failed.
    #[error(transparent)]
    GenerateRoblox(#[from] GenerateRobloxCommandError),
}

/// Parses CLI arguments and runs the requested command.
pub(crate) fn run(now: &dyn Fn() -> Instant) -> Result<(), CliError> {
    let cli = Cli::parse();
    match cli.command {
        Command::Convert(request) => request.run()?,
        Command::Compare(request) => request.run()?,
        Command::Build(arguments) => run_build(&arguments)?,
        Command::Test(arguments) => run_tests(&RunTestsRequest {
            project_root: &arguments.project,
            filter: arguments.filter.as_deref(),
            runtime_directories: &arguments.runtime_directories,
            now,
        })?,
        Command::Watch(arguments) => run_watch(&WatchRequest {
            build: WatchBuildOptions {
                project_root: &arguments.build.project,
                output_directory: arguments.build.output.as_deref(),
                rojo_path: arguments.build.rojo.as_deref(),
                require_style: LuauRequireStyle::from(arguments.build.require_style),
                runtime_directories: &arguments.build.runtime_directories,
                clean_policy: arguments.build.clean_policy,
            },
            debounce: std::time::Duration::from_millis(arguments.debounce_milliseconds),
            now,
        })?,
        Command::GenerateRoblox(arguments) => run_generate_roblox(&arguments)?,
    }
    Ok(())
}

/// Prints a formatted error message to standard error.
pub(crate) fn report_error(error: &CliError) {
    match error {
        CliError::Build(build_error) => report_build_error(build_error),
        CliError::Test(test_error) => report_test_error(test_error),
        CliError::Watch(watch_error) => report_watch_error(watch_error),
        CliError::Migration(error) => eprintln!("error: {error}"),
        CliError::GenerateRoblox(generate_error) => eprintln!("error: {generate_error}"),
    }
}

fn report_test_error(error: &TestError) {
    match error {
        TestError::Compile(compile_error) => report_compile_error(compile_error),
        TestError::TestsFailed { .. } => {}
        TestError::Stage(_)
        | TestError::CreateTemporaryDirectory { .. }
        | TestError::WriteTestRunner { .. }
        | TestError::LuauRuntime { .. } => {
            eprintln!("error: {error}");
        }
    }
}

fn report_watch_error(error: &WatchError) {
    match error {
        WatchError::Build(build_error) => report_build_error(build_error),
        WatchError::OutputDirectory(_)
        | WatchError::WatcherCreation { .. }
        | WatchError::WatchFilesystem { .. }
        | WatchError::WatchChannelClosed { .. } => eprintln!("error: {error}"),
    }
}

fn run_build(arguments: &BuildArguments) -> Result<(), BuildError> {
    let output_directory =
        resolve_output_directory(select_output_directory_source(OutputDirectorySelection {
            project_root: &arguments.project,
            output_directory: arguments.output.as_deref(),
            rojo_path: arguments.rojo.as_deref(),
        }))?;
    let summary = build_and_write(&BuildRequest {
        project_root: &arguments.project,
        output_directory: &output_directory,
        require_style: LuauRequireStyle::from(arguments.require_style),
        runtime_directories: &arguments.runtime_directories,
        clean_policy: arguments.clean_policy,
        previous_build: PreviousBuild::Unknown,
    })
    .outcome?;

    println!("{}", format_build_summary(&summary, &output_directory));
    Ok(())
}

fn run_generate_roblox(
    arguments: &GenerateRobloxArguments,
) -> Result<(), GenerateRobloxCommandError> {
    let summary = generate_roblox(&GenerateRobloxRequest {
        dump_path: &arguments.dump,
        output_directory: &arguments.output,
        clean_policy: arguments.clean_policy,
    })?;
    let modules_label = format_count(
        summary.total_modules,
        &CountLabel {
            singular: "module",
            plural: "modules",
        },
    );
    let classes_label = format_count(
        summary.classes,
        &CountLabel {
            singular: "class",
            plural: "classes",
        },
    );
    let enums_label = format_count(
        summary.enums,
        &CountLabel {
            singular: "enum",
            plural: "enums",
        },
    );
    println!(
        "Generated {modules_label} ({classes_label}, {enums_label}) in {}",
        arguments.output.display()
    );
    Ok(())
}
