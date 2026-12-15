mod generate_roblox;
mod output_directory;
mod rojo;
mod run_tests;
mod watch;
mod write_output;

use std::{
    fmt, io,
    path::{Path, PathBuf, StripPrefixError},
    str::Utf8Error,
};

use clap::{Args, Parser, Subcommand, ValueEnum};
use generate_roblox::{GenerateRobloxRequest, HierarchyError, generate_roblox};
use gleam_core::Error as GleamError;
use gleam_luau::{CompileModuleError, CompileProjectError, LuauRequireStyle};
use output_directory::CleanPolicy;
use rojo::{OutputDirectorySource, resolve_output_directory};
use run_tests::{RunTestsRequest, run_tests};
use watch::{WatchRequest, run_watch};
use write_output::{BuildRequest, BuildSummary, build_and_write};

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

    /// Remove existing `.gleam` files under `<out>/roblox/` before writing generated modules.
    #[arg(long = "clean")]
    clean: bool,
}

/// Options for `gleam-luau build`.
#[derive(Debug, Args)]
pub(super) struct BuildArguments {
    /// Path to the Gleam project directory containing `gleam.toml`.
    #[arg(short = 'p', long = "project", value_name = "DIR", default_value = ".")]
    pub(super) project: PathBuf,

    /// Output directory for generated `.luau` files, overriding Rojo detection.
    #[arg(short = 'o', long = "out", value_name = "DIR")]
    pub(super) output: Option<PathBuf>,

    /// Path to a Rojo `*.project.json` file used when `--out` is omitted.
    #[arg(long = "rojo", value_name = "FILE")]
    pub(super) rojo: Option<PathBuf>,

    /// Luau `require(...)` style used in emitted modules.
    #[arg(
        long = "require-style",
        value_enum,
        default_value_t = RequireStyleArgument::ModuleScript
    )]
    pub(super) require_style: RequireStyleArgument,

    /// Additional directory containing native `.luau` runtime files to copy alongside output.
    #[arg(long = "runtime-dir", value_name = "DIR")]
    pub(super) runtime_directories: Vec<PathBuf>,

    /// Remove existing `.luau` and `.d.ts` files inside the output directory before writing.
    #[arg(long = "clean")]
    pub(super) clean: bool,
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
    debounce_ms: u64,
}

/// CLI selector for the emitted Luau `require(...)` form.
#[derive(Clone, Copy, Debug, ValueEnum)]
pub(super) enum RequireStyleArgument {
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

/// Where a staged output file originated.
#[derive(Clone, Debug)]
pub(super) enum OutputOrigin {
    /// Emitted from a compiled Gleam module.
    CompiledModule {
        /// The Gleam module name, such as `roblox/part`.
        module_name: String,
    },
    /// Emitted TypeScript `.d.ts` declaration for a compiled Gleam module.
    CompiledDeclaration {
        /// The Gleam module name, such as `roblox/part`.
        module_name: String,
    },
    /// Copied from a native Luau runtime file on disk.
    RuntimeFile {
        /// The source file path that supplied the runtime bytes.
        source_path: PathBuf,
    },
}

impl fmt::Display for OutputOrigin {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::CompiledModule { module_name } => {
                write!(formatter, "compiled Gleam module {module_name:?}")
            }
            Self::CompiledDeclaration { module_name } => {
                write!(
                    formatter,
                    "compiled TypeScript declaration for {module_name:?}"
                )
            }
            Self::RuntimeFile { source_path } => {
                write!(formatter, "runtime file {}", source_path.display())
            }
        }
    }
}

/// Why `gleam-luau` could not complete the requested command.
#[derive(Debug, thiserror::Error)]
pub(crate) enum CliError {
    /// Compiling the Gleam project to Luau failed.
    #[error("{}", format_compile_error(.0))]
    Compile(#[from] Box<CompileProjectError>),
    /// A file could not be read.
    #[error("could not read {path:?}: {cause}")]
    ReadFile {
        /// The file that could not be read.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// A file could not be written.
    #[error("could not write {path:?}: {cause}")]
    WriteFile {
        /// The file that could not be written.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// A directory could not be created.
    #[error("could not create directory {path:?}: {cause}")]
    CreateDirectory {
        /// The directory path that could not be created.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// An existing generated file could not be removed during `--clean`.
    #[error("could not remove {path:?}: {cause}")]
    RemoveFile {
        /// The file path that could not be removed.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// An empty directory could not be removed during `--clean`.
    #[error("could not remove empty directory {path:?}: {cause}")]
    RemoveDirectory {
        /// The directory path that could not be removed.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// A directory could not be read.
    #[error("could not read directory {path:?}: {cause}")]
    ReadDirectory {
        /// The directory path that could not be read.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// A path could not be resolved on disk.
    #[error("could not resolve {path:?}: {cause}")]
    ResolvePath {
        /// The path that could not be canonicalized.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// A Rojo project file could not be parsed as JSON matching the Rojo tree format.
    #[error("could not parse Rojo project {path:?}: {cause}")]
    ParseRojoProject {
        /// Path to the Rojo project file.
        path: PathBuf,
        /// The JSON parsing error.
        #[source]
        cause: serde_json::Error,
    },
    /// An explicit `--rojo` project file mapped no directory `$path`.
    #[error(
        "Rojo project {rojo_path:?} has no directory `$path`; pass `--out` to choose an output directory"
    )]
    NoRojoOutputDirectory {
        /// Path to the Rojo project file.
        rojo_path: PathBuf,
    },
    /// A Rojo project file mapped more than one directory `$path`.
    #[error(
        "Rojo project {rojo_path:?} maps multiple directory `$path` entries ({}); pass `--out` to choose one",
        format_paths(candidates)
    )]
    AmbiguousRojoOutput {
        /// Path to the Rojo project file.
        rojo_path: PathBuf,
        /// The candidate output directories found in the Rojo tree.
        candidates: Vec<PathBuf>,
    },
    /// A native `.luau` runtime file was not valid UTF-8.
    #[error("runtime file {path:?} is not valid UTF-8: {cause}")]
    InvalidUtf8RuntimeFile {
        /// Path to the invalid runtime file.
        path: PathBuf,
        /// The UTF-8 decoding error.
        #[source]
        cause: Utf8Error,
    },
    /// An explicit `--runtime-dir` path is not a directory.
    #[error("runtime path {path:?} is not a directory")]
    RuntimePathNotDirectory {
        /// The supplied `--runtime-dir` path.
        path: PathBuf,
    },
    /// A directory tree could not be scanned.
    #[error("could not scan directory {directory:?}: {cause}")]
    WalkDirectory {
        /// The root directory being walked.
        directory: PathBuf,
        /// The walker error.
        #[source]
        cause: walkdir::Error,
    },
    /// A runtime file path did not sit beneath its runtime root.
    #[error("runtime file {path:?} is not inside {root:?}: {cause}")]
    StripRuntimePrefix {
        /// The discovered runtime file path.
        path: PathBuf,
        /// The runtime root directory.
        root: PathBuf,
        /// The prefix error.
        #[source]
        cause: StripPrefixError,
    },
    /// Two inputs targeted the same relative path under the output directory.
    #[error("output path collision at {relative_path:?}: {incoming} conflicts with {existing}")]
    OutputPathCollision {
        /// The colliding relative path under the output directory.
        relative_path: PathBuf,
        /// The input that already claimed the output path.
        existing: OutputOrigin,
        /// The second input targeting the same output path.
        incoming: OutputOrigin,
    },
    /// A Roblox API dump file could not be read.
    #[error("could not read Roblox API dump {path:?}: {cause}")]
    ReadApiDump {
        /// Path to the Roblox API dump file.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// A Roblox API dump file could not be parsed as JSON.
    #[error("could not parse Roblox API dump {path:?}: {cause}")]
    ParseApiDump {
        /// Path to the Roblox API dump file.
        path: PathBuf,
        /// The JSON parsing error.
        #[source]
        cause: serde_json::Error,
    },
    /// A Roblox API dump violated a required hierarchy invariant.
    #[error("invalid Roblox API dump {path:?}: {cause}")]
    InvalidApiDump {
        /// Path to the Roblox API dump file.
        path: PathBuf,
        /// The hierarchy resolution failure.
        #[source]
        cause: HierarchyError,
    },
    /// Two generated Roblox modules targeted the same relative `.gleam` path.
    #[error(
        "generated Roblox module collision at {relative_path:?}: {incoming} conflicts with {existing}"
    )]
    GenerateRobloxCollision {
        /// The colliding relative path under the output directory.
        relative_path: PathBuf,
        /// The module that already claimed the path.
        existing: String,
        /// The second module targeting the same path.
        incoming: String,
    },
    /// A temporary staging directory for running tests could not be created.
    #[error("could not create temporary test directory: {cause}")]
    CreateTempDir {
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
    /// Initializing the filesystem watcher for `gleam-luau watch` failed.
    #[error("could not initialize filesystem watcher: {cause}")]
    WatchInit {
        /// The watcher initialization error.
        #[source]
        cause: Box<notify::Error>,
    },
    /// Watching a project path for changes failed.
    #[error("could not watch {path:?}: {cause}")]
    WatchFilesystem {
        /// The path that could not be watched.
        path: PathBuf,
        /// The watcher registration error.
        #[source]
        cause: Box<notify::Error>,
    },
    /// The filesystem watcher stopped delivering events unexpectedly.
    #[error("file watcher stopped unexpectedly")]
    WatchChannelClosed,
}

/// Parses CLI arguments and runs the requested command.
pub(crate) fn run() -> Result<(), CliError> {
    let cli = Cli::parse();
    match cli.command {
        Command::Build(arguments) => run_build(&arguments),
        Command::Test(arguments) => run_tests(&RunTestsRequest {
            project_root: &arguments.project,
            filter: arguments.filter.as_deref(),
            runtime_directories: &arguments.runtime_directories,
        }),
        Command::Watch(arguments) => run_watch(&WatchRequest {
            build: &arguments.build,
            debounce_ms: arguments.debounce_ms,
        }),
        Command::GenerateRoblox(arguments) => run_generate_roblox(&arguments),
    }
}

/// Prints a formatted error message to standard error.
pub(crate) fn report_error(error: &CliError) {
    match error {
        CliError::Compile(compile_error) => match classify_compile_error(compile_error) {
            CompileErrorPresentation::GleamDiagnostic(diagnostic) => {
                eprintln!("{}", diagnostic.pretty_string().trim_end());
            }
            CompileErrorPresentation::Message(other) => {
                eprintln!("error: {other}");
            }
        },
        CliError::TestsFailed { .. } => {}
        CliError::ReadFile { .. }
        | CliError::WriteFile { .. }
        | CliError::CreateDirectory { .. }
        | CliError::RemoveFile { .. }
        | CliError::RemoveDirectory { .. }
        | CliError::ReadDirectory { .. }
        | CliError::ResolvePath { .. }
        | CliError::ParseRojoProject { .. }
        | CliError::NoRojoOutputDirectory { .. }
        | CliError::AmbiguousRojoOutput { .. }
        | CliError::InvalidUtf8RuntimeFile { .. }
        | CliError::RuntimePathNotDirectory { .. }
        | CliError::WalkDirectory { .. }
        | CliError::StripRuntimePrefix { .. }
        | CliError::OutputPathCollision { .. }
        | CliError::ReadApiDump { .. }
        | CliError::ParseApiDump { .. }
        | CliError::InvalidApiDump { .. }
        | CliError::GenerateRobloxCollision { .. }
        | CliError::CreateTempDir { .. }
        | CliError::LuauRuntime { .. }
        | CliError::WatchInit { .. }
        | CliError::WatchFilesystem { .. }
        | CliError::WatchChannelClosed => {
            eprintln!("error: {error}");
        }
    }
}

enum CompileErrorPresentation<'error> {
    GleamDiagnostic(&'error GleamError),
    Message(&'error CompileProjectError),
}

#[must_use]
fn classify_compile_error(error: &CompileProjectError) -> CompileErrorPresentation<'_> {
    match error {
        CompileProjectError::Module(CompileModuleError::Gleam { diagnostic }) => {
            CompileErrorPresentation::GleamDiagnostic(diagnostic)
        }
        CompileProjectError::Module(
            CompileModuleError::SourceModuleNotLoaded { .. }
            | CompileModuleError::Luau { .. }
            | CompileModuleError::ReservedRuntimeModuleName { .. },
        )
        | CompileProjectError::ResolvePath { .. }
        | CompileProjectError::NonUtf8Path { .. }
        | CompileProjectError::ReadFile { .. }
        | CompileProjectError::WalkSources { .. }
        | CompileProjectError::ParseManifest { .. }
        | CompileProjectError::UnresolvedPackage { .. }
        | CompileProjectError::ManifestRequirementChanged { .. }
        | CompileProjectError::PackageMismatch { .. }
        | CompileProjectError::RequiredModuleSourceMissing { .. }
        | CompileProjectError::RequiredFunctionSourceMissing { .. }
        | CompileProjectError::RequiredConstantSourceMissing { .. }
        | CompileProjectError::ReservedRuntimeModuleName { .. } => {
            CompileErrorPresentation::Message(error)
        }
    }
}

#[must_use]
fn format_compile_error(error: &CompileProjectError) -> String {
    match classify_compile_error(error) {
        CompileErrorPresentation::GleamDiagnostic(diagnostic) => {
            diagnostic.pretty_string().trim_end().to_owned()
        }
        CompileErrorPresentation::Message(other) => other.to_string(),
    }
}

fn run_build(arguments: &BuildArguments) -> Result<(), CliError> {
    let output_directory = resolve_output_directory(output_directory_source(arguments))?;
    let summary = build_and_write(&BuildRequest {
        project_root: &arguments.project,
        output_directory: &output_directory,
        require_style: LuauRequireStyle::from(arguments.require_style),
        runtime_directories: &arguments.runtime_directories,
        clean_policy: build_clean_policy(arguments),
    })?;

    println!("{}", format_build_summary(&summary, &output_directory));
    Ok(())
}

/// Formats a human-readable summary line describing the files written by a build.
#[must_use]
fn format_build_summary(summary: &BuildSummary, output_directory: &Path) -> String {
    let mut parts = vec![format_count(
        summary.compiled_modules,
        &CountLabel {
            singular: "module",
            plural: "modules",
        },
    )];
    if summary.declarations > 0 {
        parts.push(format_count(
            summary.declarations,
            &CountLabel {
                singular: "declaration",
                plural: "declarations",
            },
        ));
    }
    if summary.runtime_files > 0 {
        parts.push(format_count(
            summary.runtime_files,
            &CountLabel {
                singular: "runtime file",
                plural: "runtime files",
            },
        ));
    }
    let written = match parts.as_slice() {
        [only] => only.clone(),
        [first, second] => format!("{first} and {second}"),
        [first, second, third] => format!("{first}, {second}, and {third}"),
        [] | [_, _, _, _, ..] => parts.join(", "),
    };
    format!("Wrote {written} to {}", output_directory.display())
}

fn run_generate_roblox(arguments: &GenerateRobloxArguments) -> Result<(), CliError> {
    let summary = generate_roblox(&GenerateRobloxRequest {
        dump_path: &arguments.dump,
        output_directory: &arguments.output,
        clean_policy: generate_clean_policy(arguments),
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

#[must_use]
fn generate_clean_policy(arguments: &GenerateRobloxArguments) -> CleanPolicy {
    if arguments.clean {
        return CleanPolicy::Clean;
    }
    CleanPolicy::PreserveExisting
}

#[must_use]
fn output_directory_source(arguments: &BuildArguments) -> OutputDirectorySource<'_> {
    if let Some(output_directory) = arguments.output.as_deref() {
        return OutputDirectorySource::ExplicitDirectory(output_directory);
    }
    if let Some(rojo_path) = arguments.rojo.as_deref() {
        return OutputDirectorySource::RojoProject(rojo_path);
    }
    OutputDirectorySource::AutoDetect {
        project_root: &arguments.project,
    }
}

#[must_use]
fn build_clean_policy(arguments: &BuildArguments) -> CleanPolicy {
    if arguments.clean {
        return CleanPolicy::Clean;
    }
    CleanPolicy::PreserveExisting
}

/// Singular and plural nouns used when formatting item counts.
pub(super) struct CountLabel {
    /// Noun form used when the count is `1`.
    pub(super) singular: &'static str,
    /// Noun form used for counts other than `1`.
    pub(super) plural: &'static str,
}

#[must_use]
pub(super) fn format_count(count: usize, label: &CountLabel) -> String {
    if count == 1 {
        return format!("{count} {}", label.singular);
    }
    format!("{count} {}", label.plural)
}

#[must_use]
fn format_paths(paths: &[PathBuf]) -> String {
    paths
        .iter()
        .map(|path| path.display().to_string())
        .collect::<Vec<_>>()
        .join(", ")
}
