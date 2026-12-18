use std::{
    collections::{BTreeMap, BTreeSet, btree_map::Entry},
    ffi::OsStr,
    fmt, fs, io,
    path::{Path, PathBuf, StripPrefixError},
    str::Utf8Error,
};

use gleam_luau::{
    CompileProjectError, DeclarationFile, DeclarationModule, LuauRequireStyle, ModuleFilePlacement,
    RequiredNativeModules, UncheckedRequire, compile_project_details_with_require_style,
    declaration_header, folder_module_name, render_declaration_module,
};
use mlua::Lua;
use walkdir::WalkDir;

use super::{
    diagnostics::{
        CountLabel, format_compile_error, format_count, print_warnings, report_compile_error,
    },
    luau_requires::{LuauModuleSource, NativeRequireRefusal, collect_native_luau_requires},
    module_file_reading::{
        FolderNaming, ModuleFileKind, ModuleFileReading, ModuleReading, OtherPlacement,
        find_named_folder, find_other_placement, folder_module_file, luau_module_file,
        module_file_endings, read_module_file, typescript_declaration_file,
    },
    output_directory::{
        CleanPolicy, EndingReading, FolderLink, LinkDestination, OutputDirectoryError,
        file_name_with_ending, find_existing_directory, find_folders_left_after_removal,
        folders_above, has_ending, matches_any_ending, read_ending, read_folder_contents,
        remove_files_and_emptied_folders, resolve_canonical_path, resolve_existing_prefix,
        to_absolute_path, write_output_files,
    },
    rojo::RojoError,
};

/// Where a staged output file originated.
#[derive(Clone, Debug)]
pub(crate) enum OutputOrigin {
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

/// Why staging runtime files or writing compiled outputs failed.
#[derive(Debug, thiserror::Error)]
pub(crate) enum StageError {
    /// Cleaning or writing files in an output directory failed.
    #[error(transparent)]
    OutputDirectory(#[from] OutputDirectoryError),
    /// A file could not be read.
    #[error("could not read {path:?}: {cause}")]
    ReadFile {
        /// The file that could not be read.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// A required runtime module's path holds something other than a regular file, such as a
    /// named pipe or a folder.
    #[error("runtime file {path:?} is not a regular file; replace it with a file")]
    RuntimeFileNotRegular {
        /// The path in the runtime folder.
        path: PathBuf,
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
    /// A native runtime file's `require`s cannot be followed.
    #[error(transparent)]
    NativeRequires(#[from] NativeRequireRefusal),
    /// A runtime file's path under its folder is not UTF-8, so no `require` can name it.
    #[error("runtime file {relative_path:?} has a name that is not UTF-8 text")]
    RuntimeFileNameNotUtf8 {
        /// The file's path under its runtime folder.
        relative_path: PathBuf,
    },
    /// Both `name.luau` and `name/init.luau` exist, and Rojo would build one module from either.
    #[error("{module_name}.luau and {module_name}/init.luau both exist; keep one of them")]
    FolderModuleCollision {
        /// The slash-separated module name both files supply.
        module_name: String,
    },
    /// A file this build writes that a tool takes as the output folder's own, such as a
    /// top-level `init.luau`, which turns the output folder itself into a module.
    #[error("{origin} would sit at {path:?}, turning the output folder itself into a module")]
    OutputFolderModule {
        /// The file that would sit there.
        origin: Box<OutputOrigin>,
        /// Where it would sit, relative to the output folder.
        path: PathBuf,
    },
    /// A file already in the output folder that a tool takes as the output folder's own.
    #[error(
        "{kept_file:?} is already in the output folder and turns the output folder itself into \
         a module; {removal}"
    )]
    KeptOutputFolderModule {
        /// The file, relative to the output folder.
        kept_file: PathBuf,
        /// How the file can be removed.
        removal: KeptFileRemoval,
    },
    /// A file already in the output folder that Rojo or TypeScript reads as the same module as
    /// a file this build writes at another path, so the tool would read two of one name.
    #[error(
        "{kept_file:?} is already in the output folder and builds the same module as \
         {placed_file:?}, which this build writes; {removal}"
    )]
    KeptFileBuildsModule {
        /// The file already in the output folder, relative to it.
        kept_file: PathBuf,
        /// The file this build writes for the module, relative to the output folder.
        placed_file: PathBuf,
        /// How the file can be removed.
        removal: KeptFileRemoval,
    },
    /// A file already in the output folder at a path this build writes, that is not provably
    /// the tool's output, so writing would destroy it.
    #[error(
        "{kept_file:?} is already in the output folder, and this build writes its own file \
         there; {removal}"
    )]
    KeptFileWrittenOver {
        /// The file already in the output folder, relative to it.
        kept_file: PathBuf,
        /// How the file can be removed.
        removal: KeptFileRemoval,
    },
    /// Something other than a regular file, such as a named pipe, at a path this build writes,
    /// which writing would block on or change.
    #[error(
        "{kept_file:?} in the output folder is not a regular file, and this build writes its \
         own file there; delete it"
    )]
    NotRegularFileWrittenOver {
        /// The entry in the output folder, relative to it.
        kept_file: PathBuf,
    },
    /// A file already in the output folder where this build needs a folder to write modules
    /// into; writing over it fails partway.
    #[error(
        "{path:?} in the output folder is a file, and this build writes modules into a folder \
         of that name; delete or rename it"
    )]
    FileWhereFolderNeeded {
        /// The file, relative to the output folder.
        path: PathBuf,
    },
    /// A file already in the output folder that Rojo builds into an instance named like a
    /// folder this build writes modules into, so a lookup of that name can find either.
    #[error(
        "{kept_file:?} is already in the output folder and builds an instance named like the \
         folder {folder:?}, which this build writes modules into; {removal}"
    )]
    KeptFileNamesFolder {
        /// The file already in the output folder, relative to it.
        kept_file: PathBuf,
        /// The folder this build writes, relative to the output folder.
        folder: PathBuf,
        /// How the file can be removed.
        removal: KeptFileRemoval,
    },
    /// A file already in the output folder that Rojo builds into an instance named by text
    /// inside it, such as a nested `name.project.json`, so the build cannot see which module it
    /// may stand for.
    #[error(
        "{kept_file:?} is already in the output folder, and Rojo names what it builds from the \
         project name inside it, which may be a module this build writes; delete it"
    )]
    KeptFileNamedInside {
        /// The file already in the output folder, relative to it.
        kept_file: PathBuf,
    },
    /// A script file this build writes that Rojo builds into an instance named like a folder
    /// this build writes modules into, so a lookup of that name can find either.
    #[error(
        "{origin} would sit at {path:?} and build an instance named like the folder {folder:?}, \
         which this build writes modules into; rename one of them"
    )]
    WrittenFileNamesFolder {
        /// Where the file comes from.
        origin: Box<OutputOrigin>,
        /// The file's path, relative to the output folder.
        path: PathBuf,
        /// The folder this build writes, relative to the output folder.
        folder: PathBuf,
    },
    /// The output folder is, or holds, a folder the build reads from, which writing, and
    /// `--clean` above all, would change.
    #[error(
        "the output folder {output_directory:?} is or holds the {kind} {source_folder:?}, which \
         the build reads from; write the output to a folder of its own"
    )]
    OutputFolderHoldsSource {
        /// The output folder's canonical path.
        output_directory: PathBuf,
        /// The canonical path of the folder the build reads from.
        source_folder: PathBuf,
        /// What the build reads from that folder.
        kind: SourceFolderKind,
    },
    /// The output folder sits inside a folder whose every file the build reads, so the output
    /// would mix with the build's own sources: a runtime folder would copy the previous
    /// build's output back in, and `--clean` would delete beside the Gleam sources.
    #[error(
        "the output folder {output_directory:?} sits inside the {kind} {source_folder:?}, so \
         the output would mix with what the build reads; write the output to a folder outside \
         it"
    )]
    OutputFolderInsideSourceFolder {
        /// The output folder's path, canonical as far as it exists.
        output_directory: PathBuf,
        /// The source folder's path, canonical as far as it exists.
        source_folder: PathBuf,
        /// What the build reads from that folder.
        kind: SourceFolderKind,
    },
    /// A runtime file that is really a file of the output folder, reached through a link in a
    /// runtime folder, so every build would copy the previous build's output back in.
    #[error(
        "runtime file {runtime_file:?} is {real_path:?}, inside the output folder \
         {output_directory:?}, so each build would copy its own output back in; remove the \
         link that leads there"
    )]
    RuntimeFileInsideOutputFolder {
        /// The runtime file as the build found it.
        runtime_file: PathBuf,
        /// The file's canonical path.
        real_path: PathBuf,
        /// The output folder's path, canonical as far as it exists.
        output_directory: PathBuf,
    },
    /// A file this build writes sits at, or below, a link in the output folder, so writing it
    /// would follow the link to wherever it leads.
    #[error(
        "{origin} would be written at {path:?}, but {link:?} in the output folder is a link to \
         {target:?}, which the write would follow; replace the link with a folder or file of \
         its own"
    )]
    WriteThroughLink {
        /// The file that would be written.
        origin: Box<OutputOrigin>,
        /// Where it would be written, relative to the output folder.
        path: PathBuf,
        /// The link, relative to the output folder.
        link: PathBuf,
        /// The path the link holds.
        target: PathBuf,
    },
    /// Two files this build writes that Rojo or TypeScript reads as one module, such as a
    /// compiled `app.luau` beside a runtime file `app.client.luau`.
    #[error(
        "{first} would sit at {first_path:?} and {second} at {second_path:?}, which build one \
         module; keep one of them"
    )]
    ModuleWrittenTwice {
        /// Where the first file comes from.
        first: Box<OutputOrigin>,
        /// The first file's path, relative to the output folder.
        first_path: PathBuf,
        /// Where the second file comes from.
        second: Box<OutputOrigin>,
        /// The second file's path, relative to the output folder.
        second_path: PathBuf,
    },
    /// Modules named by `roblox:` externals or native `require`s that the build neither
    /// compiles nor finds in any runtime folder, so the output would fail to load them.
    #[error("{}", describe_missing_runtime_modules(.missing, .searched_roots))]
    MissingRuntimeModules {
        /// Each missing module with the modules naming it.
        missing: Vec<MissingRuntimeModule>,
        /// Every runtime folder searched, explicit and discovered.
        searched_roots: Vec<PathBuf>,
    },
    /// A `require` names a runtime file that Rojo builds under another name, such as
    /// `foo.server.luau`, which Rojo builds into a `Script` named `foo`, so no instance has the
    /// required name.
    #[error(
        "{required_module:?}, required by {}, is supplied by {found_file:?}, but Rojo builds \
         that file into an instance at {built_location:?}, so the require finds nothing; \
         require a module script by the name Rojo gives it",
        .requiring_modules.join(", ")
    )]
    RequiredModuleBuiltElsewhere {
        /// The Gleam or native modules whose `require` names it.
        requiring_modules: Vec<String>,
        /// The slash-separated module name the `require`s name.
        required_module: String,
        /// The file found for that name, relative to the output folder.
        found_file: PathBuf,
        /// Where Rojo builds the file's instance, relative to the output folder.
        built_location: PathBuf,
    },
    /// Nothing is at an explicit `--runtime-dir` path.
    #[error("runtime folder {path:?} does not exist")]
    RuntimeDirectoryMissing {
        /// The supplied `--runtime-dir` path.
        path: PathBuf,
    },
    /// An explicit `--runtime-dir` path is not a directory.
    #[error("runtime path {path:?} is not a directory")]
    RuntimePathNotDirectory {
        /// The supplied `--runtime-dir` path.
        path: PathBuf,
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
        existing: Box<OutputOrigin>,
        /// The second input targeting the same output path.
        incoming: Box<OutputOrigin>,
    },
    /// One input writes a file at a path another input needs as a folder.
    #[error(
        "output path collision: {file_origin} writes the file {file_path:?}, and {nested_origin} \
         writes {nested_path:?} inside a folder of that name"
    )]
    StagedFileHoldsStagedPath {
        /// The file's path, relative to the output folder.
        file_path: PathBuf,
        /// The input that writes the file.
        file_origin: Box<OutputOrigin>,
        /// The path under the file's path, relative to the output folder.
        nested_path: PathBuf,
        /// The input that writes the path under it.
        nested_origin: Box<OutputOrigin>,
    },
}

/// How a kept file that blocks the build can be removed.
#[derive(Clone, Copy, Debug, strum::Display)]
pub(crate) enum KeptFileRemoval {
    /// `--clean` removes files with the file's ending.
    #[strum(serialize = "delete it or build with --clean")]
    ByHandOrClean,
    /// `--clean` leaves files with the file's ending, such as `.json`.
    #[strum(serialize = "delete it")]
    ByHand,
}

/// What the build reads from a folder the output folder must stay out of.
#[derive(Clone, Copy, Debug, strum::Display)]
pub(crate) enum SourceFolderKind {
    /// The Gleam project, holding `gleam.toml` and the sources.
    #[strum(serialize = "project folder")]
    Project,
    /// The project's `src` folder, holding the Gleam modules.
    #[strum(serialize = "source folder")]
    ProjectSources,
    /// A folder of native runtime files, named with `--runtime-dir` or found beside a package.
    #[strum(serialize = "runtime folder")]
    Runtime,
}

/// A module the output requires that no runtime folder holds.
#[derive(Debug)]
pub(crate) struct MissingRuntimeModule {
    /// The slash-separated module name, without `.luau`.
    module_name: String,
    /// The Gleam or native modules whose `require` names it.
    required_by: Vec<String>,
}

fn describe_missing_runtime_modules(
    missing: &[MissingRuntimeModule],
    searched_roots: &[PathBuf],
) -> String {
    let modules = missing
        .iter()
        .map(|module| {
            format!(
                "{}.luau (required by {})",
                module.module_name,
                module.required_by.join(", ")
            )
        })
        .collect::<Vec<_>>()
        .join("; ");
    format!(
        "no runtime folder holds {modules}; {}",
        describe_searched_roots(searched_roots)
    )
}

fn describe_searched_roots(searched_roots: &[PathBuf]) -> String {
    match searched_roots {
        [] => "the project has no runtime folder".to_owned(),
        roots => format!(
            "searched {}",
            roots
                .iter()
                .map(|root| root.display().to_string())
                .collect::<Vec<_>>()
                .join(", ")
        ),
    }
}

/// Why `gleam-luau build` (or a watch rebuild) could not complete.
#[derive(Debug, thiserror::Error)]
pub(crate) enum BuildError {
    /// Compiling the Gleam project to Luau failed.
    #[error("{}", format_compile_error(.0))]
    Compile(#[from] Box<CompileProjectError>),
    /// Resolving the output directory from Rojo configuration failed.
    #[error(transparent)]
    Rojo(#[from] RojoError),
    /// Staging or writing compiled output files failed.
    #[error(transparent)]
    Stage(#[from] StageError),
}

/// Parameters for compiling a Gleam project and writing its Luau output.
pub(super) struct BuildRequest<'args> {
    /// Path to the Gleam project directory containing `gleam.toml`.
    pub(super) project_root: &'args Path,
    /// Directory where compiled modules and runtime files are written.
    pub(super) output_directory: &'args Path,
    /// Luau `require(...)` style used for generated modules.
    pub(super) require_style: LuauRequireStyle,
    /// Additional directories of native `.luau` runtime files to copy into the output.
    pub(super) runtime_directories: &'args [PathBuf],
    /// Whether existing `.luau`, `.lua` and `.d.ts` files in the output directory are cleaned
    /// first.
    pub(super) clean_policy: CleanPolicy,
    /// The record of an earlier build in this process, whose files the build may write over.
    pub(super) previous_build: PreviousBuild<'args>,
}

/// The files of one build's output in its output folder.
pub(super) struct WrittenFiles {
    /// The output folder, canonical as far as it exists.
    pub(super) output_directory: PathBuf,
    /// Each file of the build's output, relative to the output folder.
    pub(super) files: BTreeSet<PathBuf>,
}

/// The record of an earlier build in this process. A file it lists is the tool's own at that
/// path whatever it now holds, so watch restores a build file the user edits.
#[derive(Clone, Copy)]
pub(super) enum PreviousBuild<'record> {
    /// No record exists, as for a single `build`, so only a file's header proves that it is
    /// the tool's output.
    Unknown,
    /// The files of the last successful build's output.
    Wrote { written: &'record WrittenFiles },
}

/// Counts of files written by a completed build.
#[must_use]
pub(super) struct BuildSummary {
    /// Number of compiled Gleam modules written.
    pub(super) compiled_modules: usize,
    /// Number of TypeScript `.d.ts` declaration files written.
    pub(super) declarations: usize,
    /// Number of native `.luau` runtime files copied alongside compiled output.
    pub(super) runtime_files: usize,
    /// Every path in the output folder the build writes, creates or removes, relative to it,
    /// with what the build leaves there.
    pub(super) left_paths: BTreeMap<PathBuf, LeftPath>,
}

/// What a build leaves at one path in the output folder.
pub(super) enum LeftPath {
    /// A file holding these bytes.
    File { contents: Vec<u8> },
    /// A folder.
    Folder,
    /// Nothing: the build removes what is there.
    Nothing,
}

/// What one build did, and the runtime folders it found whether or not it then succeeded.
#[must_use]
pub(super) struct BuildRun {
    /// The files written, or why the build stopped.
    pub(super) outcome: Result<BuildSummary, BuildError>,
    /// The runtime folders the build found, explicit and discovered.
    pub(super) runtime_folders: RuntimeFolderSearch,
}

/// Whether a build got as far as finding its runtime folders.
pub(super) enum RuntimeFolderSearch {
    /// The build stopped before looking, so it knows of no folders.
    StoppedBefore,
    /// The folders the build found, explicit and discovered.
    Found {
        /// Each folder's canonical path.
        folders: BTreeSet<PathBuf>,
    },
}

/// The runtime folders a build reads: those named with `--runtime-dir`, whose files are all
/// staged, and those found beside packages, whose files are staged when required.
struct RuntimeFolders {
    explicit: BTreeSet<PathBuf>,
    discovered: BTreeSet<PathBuf>,
    /// Every place a runtime folder is discovered at, whether or not one is there yet, which
    /// the output folder must stay out of, since a later build would find one there.
    places: BTreeSet<PathBuf>,
}

/// Inputs for staging compiled modules, declarations, and runtime files into a directory.
pub(super) struct StageOutputRequest<'args> {
    /// Path to the Gleam project directory, which the output directory must stay out of.
    pub(super) project_root: &'args Path,
    /// Compiled Luau modules keyed by Gleam module name.
    pub(super) modules: &'args BTreeMap<String, String>,
    /// Emitted TypeScript `.d.ts` declarations keyed by Gleam module name.
    pub(super) declaration_modules: &'args BTreeMap<String, DeclarationModule>,
    /// Canonical package root directories for discovering native runtime folders.
    pub(super) package_roots: &'args [PathBuf],
    /// Where each relative `roblox:` external leads, with the Gleam modules naming it.
    pub(super) external_luau_modules: &'args RequiredNativeModules,
    /// Additional directories of native `.luau` runtime files to copy into the output.
    pub(super) runtime_directories: &'args [PathBuf],
    /// Directory where staged files are written.
    pub(super) output_directory: &'args Path,
    /// Whether existing generated files in the output directory are cleaned first.
    pub(super) clean_policy: CleanPolicy,
    /// What an earlier build in this process wrote, whose files the write may write over.
    pub(super) previous_build: PreviousBuild<'args>,
}

struct StagedFile {
    origin: OutputOrigin,
    contents: Vec<u8>,
}

/// The name of the folder beside a package that holds its native Luau runtime files.
pub(super) const RUNTIME_FOLDER_NAME: &str = "runtime";

/// The name of the folder inside a Gleam project that holds its modules.
pub(super) const PROJECT_SOURCE_FOLDER_NAME: &str = "src";

/// The extension of a Gleam module's source file.
pub(super) const GLEAM_SOURCE_EXTENSION: &str = "gleam";

/// The name of the folder Gleam builds a project into, inside the project.
pub(super) const GLEAM_BUILD_FOLDER_NAME: &str = "build";

/// The name of the folder that holds packages: Gleam's own inside its build folder, and a
/// workspace's.
const PACKAGES_FOLDER_NAME: &str = "packages";

/// What the write keeps in the output folder and which folders the output will hold. All
/// paths are relative to the output folder.
struct OutputLayout {
    /// The files already in the output folder that `--clean` leaves.
    kept_files: BTreeSet<PathBuf>,
    /// The files `--clean` removes.
    cleaned_files: BTreeSet<PathBuf>,
    /// Every link in the output folder, which the write never removes or follows.
    links: BTreeMap<PathBuf, FolderLink>,
    /// Every folder the output will hold; a module sharing a name with one is written inside
    /// it.
    module_folders: BTreeSet<PathBuf>,
    /// Every folder already in the output folder, before the write removes any.
    existing_folders: BTreeSet<PathBuf>,
}

/// Compiles the project, gathers required native runtime files, and writes all outputs.
pub(super) fn build_and_write(request: &BuildRequest<'_>) -> BuildRun {
    let compilation =
        compile_project_details_with_require_style(request.project_root, request.require_style);
    print_warnings(&compilation.warnings);
    let compiled = match compilation.output {
        Ok(compiled) => compiled,
        Err(error) => {
            return BuildRun {
                outcome: Err(BuildError::Compile(Box::new(error))),
                runtime_folders: RuntimeFolderSearch::StoppedBefore,
            };
        }
    };

    let stage_request = StageOutputRequest {
        project_root: request.project_root,
        modules: &compiled.modules,
        declaration_modules: &compiled.dts_modules,
        package_roots: &compiled.package_roots,
        external_luau_modules: &compiled.external_luau_modules,
        runtime_directories: request.runtime_directories,
        output_directory: request.output_directory,
        clean_policy: request.clean_policy,
        previous_build: request.previous_build,
    };
    let folders = match find_runtime_folders(&stage_request) {
        Ok(folders) => folders,
        Err(error) => {
            return BuildRun {
                outcome: Err(BuildError::Stage(error)),
                runtime_folders: RuntimeFolderSearch::StoppedBefore,
            };
        }
    };
    let outcome = stage_and_write(&stage_request, &folders).map_err(BuildError::Stage);
    BuildRun {
        outcome,
        runtime_folders: RuntimeFolderSearch::Found {
            folders: folders
                .explicit
                .into_iter()
                .chain(folders.discovered)
                .collect(),
        },
    }
}

fn stage_and_write(
    request: &StageOutputRequest<'_>,
    folders: &RuntimeFolders,
) -> Result<BuildSummary, StageError> {
    let output_directory = refuse_output_overlapping_sources(request, folders)?;
    // Every later step reads and writes the output folder where it resolves, so a written
    // path such as `gone/../out` reads the folder it writes.
    let request = &StageOutputRequest {
        output_directory: &output_directory,
        ..*request
    };
    let mut staged_files = stage_output_files(request, folders)?;
    refuse_runtime_files_inside_output(&staged_files, &output_directory)?;
    let ownership = OutputOwnership {
        output_directory: &output_directory,
        previously_written: find_previously_written(request.previous_build, &output_directory),
    };
    let layout = read_output_layout(request, &ownership, &staged_files)?;
    place_folder_modules(&mut staged_files, &layout.module_folders)?;
    stage_declarations(
        &mut staged_files,
        request.declaration_modules,
        &layout.module_folders,
    )?;
    refuse_files_holding_staged_paths(&staged_files)?;
    refuse_entries_blocking_write(&staged_files, &layout)?;
    let kept_files = split_replaced_kept_files(
        &KeptFileOwnership {
            output: &ownership,
            staged_files: &staged_files,
        },
        layout.kept_files,
    )?;
    // A link is never removed, so one to a file stays beside the output like a kept file.
    let mut staying_files = kept_files.left;
    staying_files.extend(
        layout
            .links
            .iter()
            .filter_map(|(path, link)| match link.destination {
                LinkDestination::File | LinkDestination::Nothing => Some(path.clone()),
                LinkDestination::Folder => None,
            }),
    );
    refuse_shadowing_files(&staged_files, &staying_files)?;
    refuse_writes_through_links(&staged_files, &layout.links)?;
    let mut removed_files = layout.cleaned_files;
    removed_files.extend(kept_files.replaced);
    let removed_folders = clean_and_write_staged_files(&StagedWrite {
        output_directory: request.output_directory,
        staged_files: &staged_files,
        removed_files: &removed_files,
    })?;
    // Later entries replace earlier ones: a removed folder can be created again for a file
    // written inside it.
    let left_paths: BTreeMap<PathBuf, LeftPath> = removed_files
        .into_iter()
        .chain(removed_folders)
        .map(|path| (path, LeftPath::Nothing))
        .chain(
            folders_above(staged_files.keys())
                .into_iter()
                .map(|folder| (folder, LeftPath::Folder)),
        )
        .chain(staged_files.iter().map(|(path, staged)| {
            (
                path.clone(),
                LeftPath::File {
                    contents: staged.contents.clone(),
                },
            )
        }))
        .collect();
    Ok(summarize_staged_files(&staged_files, left_paths))
}

/// Refuses a runtime file that is really a file of the output folder, reached through a link
/// in a runtime folder: each build would copy its previous output back in.
///
/// # Errors
///
/// Returns [`StageError::RuntimeFileInsideOutputFolder`] naming the first such file.
fn refuse_runtime_files_inside_output(
    staged_files: &BTreeMap<PathBuf, StagedFile>,
    output_directory: &Path,
) -> Result<(), StageError> {
    for staged in staged_files.values() {
        match &staged.origin {
            OutputOrigin::RuntimeFile { source_path } => {
                let real_path = resolve_canonical_path(source_path)?;
                if real_path.starts_with(output_directory) {
                    return Err(StageError::RuntimeFileInsideOutputFolder {
                        runtime_file: source_path.clone(),
                        real_path,
                        output_directory: output_directory.to_path_buf(),
                    });
                }
            }
            OutputOrigin::CompiledModule { .. } | OutputOrigin::CompiledDeclaration { .. } => {}
        }
    }
    Ok(())
}

/// Refuses an output folder that is, or holds, the project folder, its `src` folder or a
/// runtime folder, which writing the output, and `--clean` above all, would change, and an
/// output folder inside `src` or a runtime folder, whose files would sit among the sources
/// the build reads. Every path is compared canonical, so a link to one of these folders is
/// refused too. An output folder elsewhere inside the project, such as `build/luau`, is the
/// usual layout and stays allowed: the build reads only `src` and the project's two TOML files
/// from the project folder.
///
/// # Errors
///
/// Returns [`StageError::OutputFolderHoldsSource`] naming the output folder and the first
/// folder it holds, and [`StageError::OutputFolderInsideSourceFolder`] naming the folder
/// holding it. Otherwise returns the output folder's path, canonical as far as it exists.
fn refuse_output_overlapping_sources(
    request: &StageOutputRequest<'_>,
    folders: &RuntimeFolders,
) -> Result<PathBuf, StageError> {
    // The first build creates the output folder, so it is placed by where it will sit.
    let output_directory =
        resolve_existing_prefix(&to_absolute_path(request.output_directory)?)?.path;
    let project_folder = resolve_canonical_path(request.project_root)?;
    let source_folder =
        resolve_existing_prefix(&project_folder.join(PROJECT_SOURCE_FOLDER_NAME))?.path;
    let sources = [
        (&project_folder, SourceFolderKind::Project),
        (&source_folder, SourceFolderKind::ProjectSources),
    ]
    .into_iter()
    .chain(
        // The discovered folders are among the places, which also cover a runtime folder
        // created later, such as one this very write would create.
        folders
            .explicit
            .iter()
            .chain(&folders.places)
            .map(|folder| (folder, SourceFolderKind::Runtime)),
    );
    for (source_folder, kind) in sources {
        if source_folder.starts_with(&output_directory) {
            return Err(StageError::OutputFolderHoldsSource {
                output_directory,
                source_folder: source_folder.clone(),
                kind,
            });
        }
        match kind {
            SourceFolderKind::ProjectSources | SourceFolderKind::Runtime
                if output_directory.starts_with(source_folder) =>
            {
                return Err(StageError::OutputFolderInsideSourceFolder {
                    output_directory,
                    source_folder: source_folder.clone(),
                    kind,
                });
            }
            SourceFolderKind::Project
            | SourceFolderKind::ProjectSources
            | SourceFolderKind::Runtime => {}
        }
    }
    Ok(output_directory)
}

/// Refuses a file this build writes at a link in the output folder, or below one, which the
/// write would follow out of the output folder or onto a file it does not own.
///
/// # Errors
///
/// Returns [`StageError::WriteThroughLink`] naming the first such file and its link.
fn refuse_writes_through_links(
    staged_files: &BTreeMap<PathBuf, StagedFile>,
    links: &BTreeMap<PathBuf, FolderLink>,
) -> Result<(), StageError> {
    for (path, staged) in staged_files {
        for location in path.ancestors() {
            let Some(link) = links.get(location) else {
                continue;
            };
            return Err(StageError::WriteThroughLink {
                origin: Box::new(staged.origin.clone()),
                path: path.clone(),
                link: location.to_path_buf(),
                target: link.target.clone(),
            });
        }
    }
    Ok(())
}

/// Validates the `--runtime-dir` folders and finds the runtime folders beside packages.
fn find_runtime_folders(request: &StageOutputRequest<'_>) -> Result<RuntimeFolders, StageError> {
    let mut explicit = BTreeSet::new();
    for directory in request.runtime_directories {
        explicit.insert(read_runtime_directory(directory)?);
    }
    let places = find_runtime_folder_places(request.package_roots)?;
    let discovered = discover_runtime_roots(&places, &explicit)?;
    Ok(RuntimeFolders {
        explicit,
        discovered,
        places,
    })
}

/// Warns about each `require` that leads outside the output folder, which the build cannot
/// check.
fn print_unchecked_requires(unchecked_requires: &[UncheckedRequire]) {
    for unchecked in unchecked_requires {
        eprintln!(
            "warning: {} requires {}, {}, so the build cannot check that it exists",
            unchecked.requiring_module, unchecked.written_path, unchecked.place
        );
    }
}

/// Formats a human-readable summary line describing the files written by a build.
#[must_use]
pub(super) fn format_build_summary(summary: &BuildSummary, output_directory: &Path) -> String {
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

/// Prints a formatted build error message to standard error.
pub(super) fn report_build_error(error: &BuildError) {
    match error {
        BuildError::Compile(compile_error) => report_compile_error(compile_error),
        BuildError::Rojo(_) | BuildError::Stage(_) => eprintln!("error: {error}"),
    }
}

/// Stages compiled modules and required native runtime files and writes them to disk.
pub(super) fn write_staged_output(request: &StageOutputRequest<'_>) -> Result<(), StageError> {
    let folders = find_runtime_folders(request)?;
    stage_and_write(request, &folders).map(|_| ())
}

fn stage_output_files(
    request: &StageOutputRequest<'_>,
    folders: &RuntimeFolders,
) -> Result<BTreeMap<PathBuf, StagedFile>, StageError> {
    let mut staged_files = BTreeMap::new();
    for (module_name, source) in request.modules {
        let relative_path = module_relative_path(module_name);
        stage_file(
            &mut staged_files,
            relative_path,
            StagedFile {
                origin: OutputOrigin::CompiledModule {
                    module_name: module_name.clone(),
                },
                contents: format!("{}{source}", compiled_module_header(module_name)).into_bytes(),
            },
        )?;
    }
    for root in &folders.explicit {
        stage_runtime_directory(root, &mut staged_files)?;
    }
    let unchecked_requires =
        stage_referenced_runtime_files(request.external_luau_modules, folders, &mut staged_files)?;
    print_unchecked_requires(&unchecked_requires);
    Ok(staged_files)
}

/// Reads what the write keeps in the output folder and every folder the output will hold.
/// Rojo builds an instance from every folder, whatever it holds, so a module sharing its name
/// with any folder that stays is written inside it, and a link to a folder counts as one.
/// `--clean` removes the module files and every folder that leaves empty. Without it, the
/// write removes each file the tool provably wrote for a module this build no longer writes,
/// and every other file stays. A folder stays unless that removal empties it or it holds only
/// this build's files for modules it now writes beside the folder, such as `app/init.luau` and
/// `app/index.d.ts` once `app` has no submodule left: the write replaces those files and
/// removes the folder they leave empty.
fn read_output_layout(
    request: &StageOutputRequest<'_>,
    ownership: &OutputOwnership<'_>,
    staged_files: &BTreeMap<PathBuf, StagedFile>,
) -> Result<OutputLayout, StageError> {
    let existing = read_folder_contents(request.output_directory)?;
    let (kept_files, cleaned_files, kept_folders) = match request.clean_policy {
        CleanPolicy::PreserveExisting => {
            let own_files = own_placement_paths(staged_files, request.declaration_modules);
            let mut replaced_files = BTreeSet::new();
            let mut stale_files = BTreeSet::new();
            for file in &existing.files {
                if own_files.contains(file) {
                    continue;
                }
                match find_other_placement(file) {
                    OtherPlacement::At { path } if own_files.contains(&path) => {
                        replaced_files.insert(file.clone());
                    }
                    OtherPlacement::At { .. } | OtherPlacement::NoOtherPlacement => {
                        if is_stale_tool_file(ownership, file)? {
                            stale_files.insert(file.clone());
                        }
                    }
                }
            }
            let mut removed_files = replaced_files;
            removed_files.extend(stale_files.iter().cloned());
            let kept_folders = find_folders_left_after_removal(&existing, &removed_files);
            let kept_files = existing.files.difference(&stale_files).cloned().collect();
            (kept_files, stale_files, kept_folders)
        }
        CleanPolicy::Clean => {
            let endings = module_file_endings();
            let (cleaned_files, kept_files): (BTreeSet<PathBuf>, BTreeSet<PathBuf>) = existing
                .files
                .iter()
                .cloned()
                .partition(|path| matches_any_ending(path, &endings));
            let kept_folders = find_folders_left_after_removal(&existing, &cleaned_files);
            (kept_files, cleaned_files, kept_folders)
        }
    };
    let mut module_folders = folders_above(staged_files.keys());
    module_folders.extend(kept_folders);
    Ok(OutputLayout {
        kept_files,
        cleaned_files,
        links: existing.links,
        module_folders,
        existing_folders: existing.folders,
    })
}

/// Refuses, before anything is written, a staged file whose path another staged file needs as a
/// folder, such as a runtime `dep.luau` beside a runtime `dep.luau/init.luau`: distinct paths
/// pass [`stage_file`], and writing both fails partway.
///
/// # Errors
///
/// Returns [`StageError::StagedFileHoldsStagedPath`] naming the first such pair.
fn refuse_files_holding_staged_paths(
    staged_files: &BTreeMap<PathBuf, StagedFile>,
) -> Result<(), StageError> {
    for (nested_path, nested) in staged_files {
        for folder in nested_path.ancestors().skip(1) {
            let Some(file) = staged_files.get(folder) else {
                continue;
            };
            return Err(StageError::StagedFileHoldsStagedPath {
                file_path: folder.to_path_buf(),
                file_origin: Box::new(file.origin.clone()),
                nested_path: nested_path.clone(),
                nested_origin: Box::new(nested.origin.clone()),
            });
        }
    }
    Ok(())
}

/// Refuses, before anything is written, an entry in the output folder of the wrong kind for the
/// path the write puts there: a folder where it writes a file, or a file the write keeps where
/// it needs a folder. Writing there fails partway.
///
/// # Errors
///
/// Returns [`StageError::NotRegularFileWrittenOver`] naming the first folder at a written file's
/// path, and [`StageError::FileWhereFolderNeeded`] naming the first kept file at a needed
/// folder's path.
fn refuse_entries_blocking_write(
    staged_files: &BTreeMap<PathBuf, StagedFile>,
    layout: &OutputLayout,
) -> Result<(), StageError> {
    if let Some(path) = staged_files
        .keys()
        .find(|path| layout.existing_folders.contains(*path))
    {
        return Err(StageError::NotRegularFileWrittenOver {
            kept_file: path.clone(),
        });
    }
    match folders_above(staged_files.keys())
        .into_iter()
        .find(|folder| layout.kept_files.contains(folder))
    {
        Some(path) => Err(StageError::FileWhereFolderNeeded { path }),
        None => Ok(()),
    }
}

/// Whether `file` in the output folder is a regular file of the tool's output, for a module
/// whose file this build does not write: the record of an earlier build in this process lists
/// it, or it starts with a header the writer gives a file at its path. Anything but a regular
/// file stays as it is, as reading a named pipe waits forever.
///
/// # Errors
///
/// Returns [`StageError::ReadFile`] when a module file cannot be read.
fn is_stale_tool_file(ownership: &OutputOwnership<'_>, file: &Path) -> Result<bool, StageError> {
    if !matches_any_ending(file, &module_file_endings()) {
        return Ok(false);
    }
    match read_output_file(ownership, file)? {
        OutputFileContents::Regular { contents } => Ok(
            ownership.previously_written.contains(file) || holds_tool_output_at(file, &contents)
        ),
        OutputFileContents::NotRegular => Ok(false),
    }
}

/// What a path in the output folder holds.
enum OutputFileContents {
    /// A regular file holding these bytes.
    Regular { contents: Vec<u8> },
    /// A named pipe, socket or device, which the build never reads or writes over.
    NotRegular,
}

/// Reads `file` in the output folder when it is a regular file.
///
/// # Errors
///
/// Returns [`StageError::ReadFile`] when the file cannot be inspected or read.
fn read_output_file(
    ownership: &OutputOwnership<'_>,
    file: &Path,
) -> Result<OutputFileContents, StageError> {
    let path = ownership.output_directory.join(file);
    let metadata = match fs::symlink_metadata(&path) {
        Ok(metadata) => metadata,
        Err(cause) => return Err(StageError::ReadFile { path, cause }),
    };
    if !metadata.file_type().is_file() {
        return Ok(OutputFileContents::NotRegular);
    }
    let contents = fs::read(&path).map_err(|cause| StageError::ReadFile { path, cause })?;
    Ok(OutputFileContents::Regular { contents })
}

/// Whether `contents`, at `file` in the output folder, start with a header the writer gives a
/// file at that path: a compiled module's or a declaration's for the module the path stands
/// for, or a runtime copy's naming a runtime file the writer places there.
#[must_use]
fn holds_tool_output_at(file: &Path, contents: &[u8]) -> bool {
    let readings = read_module_file(file);
    let is_compiled_module = match readings.rojo {
        ModuleFileReading::Module { module } => {
            let module_name = join_slash_separated(&module.location);
            find_writer_placements(module_file_path(&module_name, luau_module_file()))
                .contains(file)
                && contents.starts_with(compiled_module_header(&module_name).as_bytes())
        }
        ModuleFileReading::OutputFolder
        | ModuleFileReading::NamedInside
        | ModuleFileReading::OtherFile => false,
    };
    let is_declaration = match readings.typescript {
        ModuleFileReading::Module { module } => {
            let module_name = join_slash_separated(&module.location);
            find_writer_placements(module_file_path(
                &module_name,
                typescript_declaration_file(),
            ))
            .contains(file)
                && first_line(contents) == declaration_header(&module_name).as_bytes()
        }
        ModuleFileReading::OutputFolder
        | ModuleFileReading::NamedInside
        | ModuleFileReading::OtherFile => false,
    };
    is_compiled_module || is_declaration || holds_runtime_copy_at(file, contents)
}

/// The paths the writer gives the module file it would write at `own_path`: that path, and
/// the module's other placement, inside or outside the folder of its name.
#[must_use]
fn find_writer_placements(own_path: PathBuf) -> BTreeSet<PathBuf> {
    let mut placements = BTreeSet::new();
    match find_other_placement(&own_path) {
        OtherPlacement::At { path } => {
            placements.insert(path);
        }
        OtherPlacement::NoOtherPlacement => {}
    }
    placements.insert(own_path);
    placements
}

/// Whether `contents`, at `file` in the output folder, are a runtime copy the writer put at
/// that path: the copy of the runtime file at the same path, or at its other placement, from
/// which the writer moves a copy into or out of its folder.
#[must_use]
fn holds_runtime_copy_at(file: &Path, contents: &[u8]) -> bool {
    find_writer_placements(file.to_path_buf())
        .iter()
        .any(|runtime_path| contents.starts_with(runtime_copy_header(runtime_path).as_bytes()))
}

/// `path` with its parts joined by `/`, as a module name or a runtime file's path is written.
#[must_use]
fn join_slash_separated(path: &Path) -> String {
    path.iter()
        .map(OsStr::to_string_lossy)
        .collect::<Vec<_>>()
        .join("/")
}

/// The path of every module file this build writes as its module's own file, before any module
/// moves into its folder: each staged file, and each declaration at `name.d.ts`.
fn own_placement_paths(
    staged_files: &BTreeMap<PathBuf, StagedFile>,
    declarations: &BTreeMap<String, DeclarationModule>,
) -> BTreeSet<PathBuf> {
    staged_files
        .keys()
        .cloned()
        .chain(
            declarations
                .keys()
                .map(|module_name| module_file_path(module_name, typescript_declaration_file())),
        )
        .collect()
}

/// Kept files split into those the write replaces and those it leaves. A kept file the write
/// overwrites at its own path is in neither.
struct KeptFileSplit {
    /// Files at the path a placed file takes under its module's other placement, such as
    /// `app.luau` for a placed `app/init.luau`, that are provably the tool's output; the write
    /// removes them as it writes over a file at its own path.
    replaced: BTreeSet<PathBuf>,
    /// Every other kept file, including a user's file at another placement, which the
    /// shadowing check then refuses.
    left: BTreeSet<PathBuf>,
}

/// Where a kept file sits against the files this build places.
enum KeptFilePlacement<'staged> {
    /// At the path of a placed file, which the write puts over it.
    WrittenOver { placed: &'staged StagedFile },
    /// At a placed file's other placement, such as `app.luau` for a placed `app/init.luau`.
    OtherPlacement { placed: &'staged StagedFile },
    /// Where no placed file goes.
    Elsewhere,
}

/// What proves the tool owns a kept file in the output folder.
struct KeptFileOwnership<'build> {
    /// What proves a file in the output folder is the tool's own.
    output: &'build OutputOwnership<'build>,
    /// Every file this build places, relative to the output folder.
    staged_files: &'build BTreeMap<PathBuf, StagedFile>,
}

/// What proves a file in the output folder is the tool's own, whatever this build places.
struct OutputOwnership<'build> {
    /// The output folder, canonical as far as it exists.
    output_directory: &'build Path,
    /// The files the record of an earlier build in this process lists in this output folder,
    /// relative to it, which are the tool's own whatever they now hold.
    previously_written: &'build BTreeSet<PathBuf>,
}

/// The files the record of an earlier build in this process lists in `output_directory`; none
/// when there is no record or it is of another folder.
#[must_use]
fn find_previously_written<'record>(
    previous_build: PreviousBuild<'record>,
    output_directory: &Path,
) -> &'record BTreeSet<PathBuf> {
    static NO_FILES: BTreeSet<PathBuf> = BTreeSet::new();
    match previous_build {
        PreviousBuild::Wrote { written } if written.output_directory == output_directory => {
            &written.files
        }
        PreviousBuild::Wrote { .. } | PreviousBuild::Unknown => &NO_FILES,
    }
}

/// Splits off the kept files the write replaces from those it leaves. A kept file the write
/// would overwrite or replace must be the tool's own: written at that path by an earlier build
/// in this process, or proved by its bytes to be written for the same module, as a runtime
/// copy and a compiled module start with the header naming the module, and a declaration with
/// the same header line.
///
/// # Errors
///
/// Returns [`StageError::KeptFileWrittenOver`] for a file at a placed file's own path that is
/// not the tool's own, which the write would destroy.
fn split_replaced_kept_files(
    ownership: &KeptFileOwnership<'_>,
    kept_files: BTreeSet<PathBuf>,
) -> Result<KeptFileSplit, StageError> {
    let other_placements: BTreeMap<PathBuf, &StagedFile> = ownership
        .staged_files
        .iter()
        .filter_map(|(path, staged)| match find_other_placement(path) {
            OtherPlacement::At { path } => Some((path, staged)),
            OtherPlacement::NoOtherPlacement => None,
        })
        .collect();
    let mut split = KeptFileSplit {
        replaced: BTreeSet::new(),
        left: BTreeSet::new(),
    };
    for kept_file in kept_files {
        // A path both placed and another placed file's other placement is written over.
        let placement = match (
            ownership.staged_files.get(&kept_file),
            other_placements.get(&kept_file),
        ) {
            (Some(placed), _) => KeptFilePlacement::WrittenOver { placed },
            (None, Some(placed)) => KeptFilePlacement::OtherPlacement { placed },
            (None, None) => KeptFilePlacement::Elsewhere,
        };
        match placement {
            KeptFilePlacement::WrittenOver { placed } => {
                match read_kept_file_owner(ownership, &kept_file, placed)? {
                    KeptFileOwner::Tool => {}
                    KeptFileOwner::User => {
                        return Err(StageError::KeptFileWrittenOver {
                            removal: find_kept_file_removal(&kept_file),
                            kept_file,
                        });
                    }
                    KeptFileOwner::NotRegularFile => {
                        return Err(StageError::NotRegularFileWrittenOver { kept_file });
                    }
                }
            }
            KeptFilePlacement::OtherPlacement { placed } => {
                match read_kept_file_owner(ownership, &kept_file, placed)? {
                    KeptFileOwner::Tool => {
                        split.replaced.insert(kept_file);
                    }
                    // The shadowing check refuses it.
                    KeptFileOwner::User | KeptFileOwner::NotRegularFile => {
                        split.left.insert(kept_file);
                    }
                }
            }
            KeptFilePlacement::Elsewhere => {
                split.left.insert(kept_file);
            }
        }
    }
    Ok(split)
}

/// Who a kept file at a placed file's path, or at its other placement, belongs to.
enum KeptFileOwner {
    /// The tool: it is an earlier build's output.
    Tool,
    /// The user: it is a hand-written file.
    User,
    /// Nobody the build can tell: it is no regular file, such as a named pipe.
    NotRegularFile,
}

/// Who the kept file at `kept_path` belongs to. It is the tool's when the record of an earlier
/// build in this process lists it, or when it starts with a header the writer gives a file at
/// that path, whatever kind of file the build now places there, so a normal build replaces it
/// as `--clean` and watch do.
///
/// # Errors
///
/// Returns [`StageError::ReadFile`] when the kept file cannot be read.
fn read_kept_file_owner(
    ownership: &KeptFileOwnership<'_>,
    kept_path: &Path,
    placed: &StagedFile,
) -> Result<KeptFileOwner, StageError> {
    let contents = match read_output_file(ownership.output, kept_path)? {
        OutputFileContents::Regular { contents } => contents,
        OutputFileContents::NotRegular => return Ok(KeptFileOwner::NotRegularFile),
    };
    if ownership.output.previously_written.contains(kept_path)
        || holds_tool_output_at(kept_path, &contents)
        || holds_placed_header(&contents, placed)
    {
        return Ok(KeptFileOwner::Tool);
    }
    Ok(KeptFileOwner::User)
}

/// Whether `contents` start with the same header line as `placed`. This covers a declaration
/// whose header names no Gleam module, such as the shared runtime module's.
#[must_use]
fn holds_placed_header(contents: &[u8], placed: &StagedFile) -> bool {
    match &placed.origin {
        OutputOrigin::CompiledDeclaration { .. } => {
            first_line(contents) == first_line(&placed.contents)
        }
        OutputOrigin::CompiledModule { .. } | OutputOrigin::RuntimeFile { .. } => false,
    }
}

/// The bytes before the first line break, or all of them when there is none.
#[must_use]
fn first_line(contents: &[u8]) -> &[u8] {
    match contents.iter().position(|byte| *byte == b'\n') {
        Some(line_end) => contents.split_at(line_end).0,
        None => contents,
    }
}

/// Where the files of the module at `module_path` go: inside the folder of that name when the
/// folder holds modules, and beside it otherwise.
#[must_use]
fn module_file_placement(
    module_path: &Path,
    module_folders: &BTreeSet<PathBuf>,
) -> ModuleFilePlacement {
    if module_folders.contains(module_path) {
        return ModuleFilePlacement::FolderFile;
    }
    ModuleFilePlacement::OwnFile
}

/// Stages each module's declaration at `name.d.ts`, or at `name/index.d.ts` when the module is
/// a folder holding modules, where TypeScript reads `./name` from. One placement chooses both
/// the file's path and the folder its import paths are written from.
fn stage_declarations(
    staged_files: &mut BTreeMap<PathBuf, StagedFile>,
    declarations: &BTreeMap<String, DeclarationModule>,
    module_folders: &BTreeSet<PathBuf>,
) -> Result<(), StageError> {
    for (module_name, declaration) in declarations {
        let module_path: PathBuf = module_name.split('/').collect();
        let placement = module_file_placement(&module_path, module_folders);
        let declaration_path = match placement {
            ModuleFilePlacement::OwnFile => {
                module_file_path(module_name, typescript_declaration_file())
            }
            ModuleFilePlacement::FolderFile => {
                folder_module_file(&module_path, typescript_declaration_file())
            }
        };
        stage_file(
            staged_files,
            declaration_path,
            StagedFile {
                origin: OutputOrigin::CompiledDeclaration {
                    module_name: module_name.clone(),
                },
                contents: render_declaration_module(
                    declaration,
                    DeclarationFile {
                        module_name,
                        placement,
                    },
                )
                .into_bytes(),
            },
        )?;
    }
    Ok(())
}

/// Moves each module with modules of its own below it from `name.luau` to `name/init.luau`.
/// Rojo builds a file and a folder of one name as two siblings, so a `require` of that name
/// could find the folder; from `init.luau` Rojo builds one `ModuleScript` holding the rest.
///
/// # Errors
///
/// Returns [`StageError::OutputPathCollision`] when a moved file meets one already at its new
/// path.
fn place_folder_modules(
    staged_files: &mut BTreeMap<PathBuf, StagedFile>,
    module_folders: &BTreeSet<PathBuf>,
) -> Result<(), StageError> {
    let mut placed_files = BTreeMap::new();
    for (path, staged) in std::mem::take(staged_files) {
        stage_file(
            &mut placed_files,
            placed_module_path(path, module_folders),
            staged,
        )?;
    }
    *staged_files = placed_files;
    Ok(())
}

/// Refuses files a tool would read as one module, or as an instance named like a folder of
/// modules: two placed files such as `app.luau` and `app.client.luau`, a placed
/// `x.server.luau` beside a placed folder `x`, a kept file such as `app.lua` or `app.json`
/// beside a placed `app/init.luau`, or a kept `lib.luau` beside a placed folder `lib`. Rojo
/// would build two instances of one name, and a lookup of that name finds either.
///
/// # Errors
///
/// Returns [`StageError::OutputFolderModule`] for a placed file a tool takes as the output
/// folder's own, [`StageError::ModuleWrittenTwice`] for two placed files of one module,
/// [`StageError::WrittenFileNamesFolder`] for a placed script named like a placed folder,
/// [`StageError::KeptOutputFolderModule`] for a kept file taken as the output folder's own,
/// [`StageError::KeptFileBuildsModule`] for a kept file standing for a placed module,
/// [`StageError::KeptFileNamesFolder`] for a kept file named like a placed folder, and
/// [`StageError::KeptFileNamedInside`] for a kept file whose instance name is inside it.
fn refuse_shadowing_files(
    staged_files: &BTreeMap<PathBuf, StagedFile>,
    kept_files: &BTreeSet<PathBuf>,
) -> Result<(), StageError> {
    let placed_folders = folders_above(staged_files.keys());
    let placed_modules = read_placed_modules(staged_files, &placed_folders)?;
    // A kept file at a placed file's own path is written over.
    for kept_file in kept_files
        .iter()
        .filter(|kept| !staged_files.contains_key(*kept))
    {
        let readings = read_module_file(kept_file);
        for reading in [readings.typescript, readings.rojo] {
            refuse_shadowing_reading(
                &KeptFileReading { kept_file, reading },
                &placed_modules,
                &placed_folders,
            )?;
        }
    }
    Ok(())
}

/// One tool's reading of a file already in the output folder.
struct KeptFileReading<'kept> {
    /// The file, relative to the output folder.
    kept_file: &'kept Path,
    /// What the tool reads it as.
    reading: ModuleFileReading,
}

/// Refuses a kept file that one tool reads as a module this build places, as an instance named
/// like a placed folder, as the output folder's own file, or by a name written inside it.
fn refuse_shadowing_reading(
    kept: &KeptFileReading<'_>,
    placed_modules: &BTreeMap<ModuleReading, &Path>,
    placed_folders: &BTreeSet<PathBuf>,
) -> Result<(), StageError> {
    let kept_file = kept.kept_file;
    match &kept.reading {
        ModuleFileReading::Module { module } => {
            if let Some(placed_file) = placed_modules.get(module) {
                return Err(StageError::KeptFileBuildsModule {
                    kept_file: kept_file.to_path_buf(),
                    placed_file: placed_file.to_path_buf(),
                    removal: find_kept_file_removal(kept_file),
                });
            }
            match find_named_folder(kept_file, module, placed_folders) {
                FolderNaming::NamesFolder { folder } => Err(StageError::KeptFileNamesFolder {
                    kept_file: kept_file.to_path_buf(),
                    folder,
                    removal: find_kept_file_removal(kept_file),
                }),
                FolderNaming::NamesNoFolder => Ok(()),
            }
        }
        ModuleFileReading::OutputFolder => Err(StageError::KeptOutputFolderModule {
            kept_file: kept_file.to_path_buf(),
            removal: find_kept_file_removal(kept_file),
        }),
        ModuleFileReading::NamedInside => Err(StageError::KeptFileNamedInside {
            kept_file: kept_file.to_path_buf(),
        }),
        ModuleFileReading::OtherFile => Ok(()),
    }
}

/// Whether `--clean` removes `kept_file`.
#[must_use]
fn find_kept_file_removal(kept_file: &Path) -> KeptFileRemoval {
    if matches_any_ending(kept_file, &module_file_endings()) {
        return KeptFileRemoval::ByHandOrClean;
    }
    KeptFileRemoval::ByHand
}

/// Each placed module file by the module it stands for under the tool that reads it.
fn read_placed_modules<'staged>(
    staged_files: &'staged BTreeMap<PathBuf, StagedFile>,
    placed_folders: &BTreeSet<PathBuf>,
) -> Result<BTreeMap<ModuleReading, &'staged Path>, StageError> {
    let mut placed_modules: BTreeMap<ModuleReading, (&Path, &StagedFile)> = BTreeMap::new();
    for (path, staged) in staged_files {
        let readings = read_module_file(path);
        for reading in [readings.typescript, readings.rojo] {
            let module = match reading {
                ModuleFileReading::Module { module } => module,
                ModuleFileReading::OutputFolder => {
                    return Err(StageError::OutputFolderModule {
                        origin: Box::new(staged.origin.clone()),
                        path: path.clone(),
                    });
                }
                // The build writes only `.luau` and `.d.ts` files, which carry their names
                // outside, and each is read by one tool.
                ModuleFileReading::NamedInside | ModuleFileReading::OtherFile => continue,
            };
            match find_named_folder(path, &module, placed_folders) {
                FolderNaming::NamesFolder { folder } => {
                    return Err(StageError::WrittenFileNamesFolder {
                        origin: Box::new(staged.origin.clone()),
                        path: path.clone(),
                        folder,
                    });
                }
                FolderNaming::NamesNoFolder => {}
            }
            match placed_modules.entry(module) {
                Entry::Vacant(entry) => {
                    entry.insert((path, staged));
                }
                Entry::Occupied(entry) => {
                    let (first_path, first) = entry.get();
                    return Err(StageError::ModuleWrittenTwice {
                        first: Box::new(first.origin.clone()),
                        first_path: first_path.to_path_buf(),
                        second: Box::new(staged.origin.clone()),
                        second_path: path.clone(),
                    });
                }
            }
        }
    }
    Ok(placed_modules
        .into_iter()
        .map(|(module, (path, _))| (module, path))
        .collect())
}

/// Where a staged Luau file goes: `name/init.luau` for a module that is also a folder holding
/// modules, and its own path otherwise.
#[must_use]
fn placed_module_path(path: PathBuf, module_folders: &BTreeSet<PathBuf>) -> PathBuf {
    let kind = luau_module_file();
    match read_ending(&path, kind.ending) {
        EndingReading::Ends { without_ending } => {
            match module_file_placement(&without_ending, module_folders) {
                ModuleFilePlacement::FolderFile => folder_module_file(&without_ending, kind),
                ModuleFilePlacement::OwnFile => path,
            }
        }
        EndingReading::EndsOtherwise => path,
    }
}

/// The comment a compiled module's file starts with. A later build reads it to prove a file it
/// is about to replace is the tool's output. It shares the first line with the module's own first line, so
/// the line numbers in Luau's errors match the compiled source.
#[must_use]
fn compiled_module_header(module_name: &str) -> String {
    format!("--[[ Generated by gleam-luau from Gleam module `{module_name}`. ]] ")
}

/// The comment the copy of the runtime file at `runtime_path`, relative to its runtime folder,
/// starts with. A later build reads it to prove the copy is the tool's, at that path or the other
/// placement the writer moves it to. Like [`compiled_module_header`] it shares the first line.
#[must_use]
fn runtime_copy_header(runtime_path: &Path) -> String {
    let name = join_slash_separated(runtime_path);
    // A file name may hold `]]`, which would end a plain long comment early, so the comment's
    // brackets take more `=` than any closing bracket in the name.
    let mut level = String::new();
    while name.contains(&format!("]{level}]")) {
        level.push('=');
    }
    format!("--[{level}[ Copied by gleam-luau from runtime file `{name}`. ]{level}] ")
}

fn summarize_staged_files(
    staged_files: &BTreeMap<PathBuf, StagedFile>,
    left_paths: BTreeMap<PathBuf, LeftPath>,
) -> BuildSummary {
    let mut compiled_modules = 0;
    let mut declarations = 0;
    let mut runtime_files = 0;
    for file in staged_files.values() {
        match file.origin {
            OutputOrigin::CompiledModule { .. } => compiled_modules += 1,
            OutputOrigin::CompiledDeclaration { .. } => declarations += 1,
            OutputOrigin::RuntimeFile { .. } => runtime_files += 1,
        }
    }
    BuildSummary {
        compiled_modules,
        declarations,
        runtime_files,
        left_paths,
    }
}

/// What one write changes in the output folder.
struct StagedWrite<'write> {
    output_directory: &'write Path,
    staged_files: &'write BTreeMap<PathBuf, StagedFile>,
    /// Files the write removes before writing: those `--clean` removes, stale tool output, and
    /// tool output at a placed module's other placement.
    removed_files: &'write BTreeSet<PathBuf>,
}

/// Removes the files the write removes and writes every staged file, returning the folders the
/// removal emptied and removed.
fn clean_and_write_staged_files(write: &StagedWrite<'_>) -> Result<BTreeSet<PathBuf>, StageError> {
    let removed_folders =
        remove_files_and_emptied_folders(write.output_directory, write.removed_files)?;
    write_output_files(
        write.output_directory,
        write
            .staged_files
            .iter()
            .map(|(path, staged)| (path.as_path(), staged.contents.as_slice())),
    )?;
    Ok(removed_folders)
}

fn stage_file(
    staged_files: &mut BTreeMap<PathBuf, StagedFile>,
    relative_path: PathBuf,
    staged: StagedFile,
) -> Result<(), StageError> {
    match staged_files.entry(relative_path) {
        Entry::Vacant(slot) => {
            slot.insert(staged);
            Ok(())
        }
        Entry::Occupied(existing) => Err(StageError::OutputPathCollision {
            relative_path: existing.key().clone(),
            existing: Box::new(existing.get().origin.clone()),
            incoming: Box::new(staged.origin),
        }),
    }
}

/// The canonical path of a `--runtime-dir` folder.
///
/// # Errors
///
/// Returns [`StageError::RuntimeDirectoryMissing`] when nothing is at the path,
/// [`StageError::RuntimePathNotDirectory`] when a file is, and
/// [`StageError::OutputDirectory`] when the path cannot be read.
fn read_runtime_directory(directory: &Path) -> Result<PathBuf, StageError> {
    let metadata = match fs::metadata(directory) {
        Ok(metadata) => metadata,
        Err(cause) if cause.kind() == io::ErrorKind::NotFound => {
            return Err(StageError::RuntimeDirectoryMissing {
                path: directory.to_path_buf(),
            });
        }
        Err(cause) => {
            return Err(StageError::OutputDirectory(
                OutputDirectoryError::ReadDirectory {
                    path: directory.to_path_buf(),
                    cause,
                },
            ));
        }
    };
    if !metadata.is_dir() {
        return Err(StageError::RuntimePathNotDirectory {
            path: directory.to_path_buf(),
        });
    }
    resolve_canonical_path(directory).map_err(StageError::OutputDirectory)
}

fn stage_runtime_directory(
    canonical_root: &Path,
    staged_files: &mut BTreeMap<PathBuf, StagedFile>,
) -> Result<(), StageError> {
    for entry in WalkDir::new(canonical_root)
        .follow_links(true)
        .sort_by_file_name()
    {
        let entry = entry.map_err(|cause| {
            StageError::OutputDirectory(OutputDirectoryError::WalkDirectory {
                directory: canonical_root.to_path_buf(),
                cause,
            })
        })?;
        let path = entry.path();
        if entry.file_type().is_dir() || !has_ending(path, luau_module_file().ending) {
            continue;
        }
        // Reading a named pipe would wait forever, and skipping one would report the module
        // as missing.
        if !entry.file_type().is_file() {
            return Err(StageError::RuntimeFileNotRegular {
                path: path.to_path_buf(),
            });
        }
        let relative_path = path
            .strip_prefix(canonical_root)
            .map_err(|cause| StageError::StripRuntimePrefix {
                path: path.to_path_buf(),
                root: canonical_root.to_path_buf(),
                cause,
            })?
            .to_path_buf();
        let contents = fs::read(path).map_err(|cause| StageError::ReadFile {
            path: path.to_path_buf(),
            cause,
        })?;
        let staged = copy_runtime_file(&relative_path, path.to_path_buf(), &contents);
        stage_file(staged_files, relative_path, staged)?;
    }
    Ok(())
}

/// The staged copy of a runtime file at `relative_path` under its runtime folder, starting
/// with [`runtime_copy_header`].
fn copy_runtime_file(relative_path: &Path, source_path: PathBuf, contents: &[u8]) -> StagedFile {
    let mut copied = runtime_copy_header(relative_path).into_bytes();
    copied.extend_from_slice(contents);
    StagedFile {
        origin: OutputOrigin::RuntimeFile { source_path },
        contents: copied,
    }
}

/// The runtime folders that exist at `places`, other than those named with `--runtime-dir`.
fn discover_runtime_roots(
    places: &BTreeSet<PathBuf>,
    explicit_roots: &BTreeSet<PathBuf>,
) -> Result<BTreeSet<PathBuf>, StageError> {
    let mut discovered_roots = BTreeSet::new();
    for place in places {
        match find_existing_directory(place)? {
            Some(root) if !explicit_roots.contains(&root) => {
                discovered_roots.insert(root);
            }
            Some(_) | None => {}
        }
    }
    Ok(discovered_roots)
}

/// Every place a runtime folder is found beside a package, whether or not one is there yet:
/// `runtime` in each package, and `runtime` in the workspace of a package kept in a
/// `packages` folder other than Gleam's own. Each is canonical as far as it exists.
fn find_runtime_folder_places(package_roots: &[PathBuf]) -> Result<BTreeSet<PathBuf>, StageError> {
    let gleam_packages_folder = match package_roots.first() {
        Some(root) => find_existing_directory(
            &resolve_canonical_path(root)?
                .join(GLEAM_BUILD_FOLDER_NAME)
                .join(PACKAGES_FOLDER_NAME),
        )?,
        None => None,
    };
    let mut places = BTreeSet::new();
    for package_root in package_roots {
        let canonical_package = resolve_canonical_path(package_root)?;
        places.insert(resolve_existing_prefix(&canonical_package.join(RUNTIME_FOLDER_NAME))?.path);
        if let Some(workspace_root) =
            find_workspace_root(&canonical_package, gleam_packages_folder.as_deref())
        {
            places.insert(resolve_existing_prefix(&workspace_root.join(RUNTIME_FOLDER_NAME))?.path);
        }
    }
    Ok(places)
}

/// The workspace holding a package kept in its `packages` folder, or nothing for a package
/// elsewhere or in Gleam's own `build/packages`.
#[must_use]
fn find_workspace_root<'package>(
    canonical_package: &'package Path,
    gleam_packages_folder: Option<&Path>,
) -> Option<&'package Path> {
    let packages_folder = canonical_package.parent()?;
    if Some(packages_folder) == gleam_packages_folder
        || packages_folder.file_name() != Some(OsStr::new(PACKAGES_FOLDER_NAME))
    {
        return None;
    }
    packages_folder.parent()
}

/// One file Rojo turns into a module: `name.luau`, or `name/init.luau` for a folder.
struct ModuleFile {
    relative_path: PathBuf,
    /// The module name of the file itself, which `require`s inside it resolve from.
    file_module_name: String,
}

/// Where a required module's file was found.
enum ModuleLocation<'staged> {
    /// Already staged: compiled, or copied from a `--runtime-dir` folder.
    Staged {
        file: ModuleFile,
        staged: &'staged StagedFile,
    },
    /// In a runtime folder found beside a package, not yet staged.
    Discovered {
        file: ModuleFile,
        source_path: PathBuf,
        contents: Vec<u8>,
    },
    /// In no runtime folder and not compiled.
    Missing,
}

/// The two files that can supply `module_name`, the plain file first.
#[must_use]
fn module_files(module_name: &str) -> [ModuleFile; 2] {
    let folder_module_name = folder_module_name(module_name);
    [
        ModuleFile {
            relative_path: module_relative_path(module_name),
            file_module_name: module_name.to_owned(),
        },
        ModuleFile {
            relative_path: module_relative_path(&folder_module_name),
            file_module_name: folder_module_name,
        },
    ]
}

/// Finds the one file that supplies `module_name`, staged or in a discovered runtime folder.
///
/// # Errors
///
/// Returns [`StageError::FolderModuleCollision`] when both `name.luau` and `name/init.luau`
/// exist, and [`StageError::OutputPathCollision`] when one file exists in two runtime folders.
fn locate_module<'staged>(
    module_name: &str,
    discovered_roots: &BTreeSet<PathBuf>,
    staged_files: &'staged BTreeMap<PathBuf, StagedFile>,
) -> Result<ModuleLocation<'staged>, StageError> {
    let mut found = Vec::new();
    for file in module_files(module_name) {
        let discovered = find_unique_runtime_file(discovered_roots, &file.relative_path)?;
        match (staged_files.get(&file.relative_path), discovered) {
            (Some(staged), None) => found.push(ModuleLocation::Staged { file, staged }),
            (None, Some((source_path, contents))) => found.push(ModuleLocation::Discovered {
                file,
                source_path,
                contents,
            }),
            (Some(staged), Some((source_path, _))) => {
                return Err(StageError::OutputPathCollision {
                    relative_path: file.relative_path,
                    existing: Box::new(staged.origin.clone()),
                    incoming: Box::new(OutputOrigin::RuntimeFile { source_path }),
                });
            }
            (None, None) => {}
        }
    }
    let mut locations = found.into_iter();
    match (locations.next(), locations.next()) {
        (None, _) => Ok(ModuleLocation::Missing),
        (Some(location), None) => Ok(location),
        (Some(_), Some(_)) => Err(StageError::FolderModuleCollision {
            module_name: module_name.to_owned(),
        }),
    }
}

/// The native modules a staging pass has found to require, and those it has read.
struct RuntimeRequireScan {
    luau: Lua,
    requested: RequiredNativeModules,
    located: BTreeSet<String>,
    read_files: BTreeSet<String>,
}

/// The first required module the scan has not yet looked for. Every module the scan looks
/// for comes from what some file requires, so each missing one has a module requiring it.
fn find_unlocated_module(scan: &RuntimeRequireScan) -> Option<String> {
    scan.requested
        .modules()
        .map(|(module_name, _)| module_name)
        .find(|module_name| !scan.located.contains(*module_name))
        .cloned()
}

/// Reads a native file's `require`s, recording each and queueing its modules to be located.
fn read_native_file(
    scan: &mut RuntimeRequireScan,
    file: &ModuleFile,
    staged: &StagedFile,
) -> Result<(), StageError> {
    let source_path = match &staged.origin {
        OutputOrigin::RuntimeFile { source_path } => source_path,
        // Compiled output was checked when it was compiled; only native files are read here.
        OutputOrigin::CompiledModule { .. } | OutputOrigin::CompiledDeclaration { .. } => {
            return Ok(());
        }
    };
    if !scan.read_files.insert(file.file_module_name.clone()) {
        return Ok(());
    }
    let requires = collect_native_luau_requires(
        LuauModuleSource {
            module_name: &file.file_module_name,
            source: decode_runtime_source(source_path, &staged.contents)?,
        },
        &scan.luau,
    )?;
    scan.requested.record(&file.file_module_name, requires);
    Ok(())
}

/// Stages every native runtime file the output requires. It reads the `require`s of every
/// `--runtime-dir` file and of every module `roblox:` externals name, and follows each
/// `require` into the runtime folders found beside packages.
///
/// # Errors
///
/// Returns [`StageError::MissingRuntimeModules`] naming every required module that is neither
/// compiled nor in a runtime folder, with the modules requiring it.
fn stage_referenced_runtime_files(
    external_luau_modules: &RequiredNativeModules,
    roots: &RuntimeFolders,
    staged_files: &mut BTreeMap<PathBuf, StagedFile>,
) -> Result<Vec<UncheckedRequire>, StageError> {
    let mut scan = RuntimeRequireScan {
        luau: Lua::new(),
        requested: external_luau_modules.clone(),
        located: BTreeSet::new(),
        read_files: BTreeSet::new(),
    };
    read_explicit_runtime_files(&mut scan, staged_files)?;
    let mut missing = BTreeSet::new();
    while let Some(module_name) = find_unlocated_module(&scan) {
        scan.located.insert(module_name.clone());
        let location = locate_module(&module_name, &roots.discovered, staged_files)?;
        match location {
            ModuleLocation::Staged { file, staged } => {
                refuse_module_built_elsewhere(&module_name, &file, &scan.requested)?;
                read_native_file(&mut scan, &file, staged)?;
            }
            ModuleLocation::Discovered {
                file,
                source_path,
                contents,
            } => {
                refuse_module_built_elsewhere(&module_name, &file, &scan.requested)?;
                let staged = copy_runtime_file(&file.relative_path, source_path, &contents);
                read_native_file(&mut scan, &file, &staged)?;
                stage_file(staged_files, file.relative_path, staged)?;
            }
            ModuleLocation::Missing => {
                missing.insert(module_name);
            }
        }
    }
    // Whether the build fails is read from the list the error carries, so an error never
    // names nothing.
    let missing_modules: Vec<MissingRuntimeModule> = scan
        .requested
        .modules()
        .filter(|(module_name, _)| missing.contains(*module_name))
        .map(|(module_name, required_by)| MissingRuntimeModule {
            module_name: module_name.clone(),
            required_by: required_by.iter().cloned().collect(),
        })
        .collect();
    match missing_modules.as_slice() {
        [] => Ok(scan.requested.unchecked_requires().cloned().collect()),
        [_, ..] => Err(StageError::MissingRuntimeModules {
            missing: missing_modules,
            searched_roots: roots
                .explicit
                .iter()
                .chain(&roots.discovered)
                .cloned()
                .collect(),
        }),
    }
}

/// Refuses a file found for a required module that Rojo builds into an instance at another
/// path. A `.server`, `.client` or `.plugin` script is one: its script word leaves its
/// instance's name, so its instance is never at the path that names the word, and a `Script`
/// cannot be required anyway.
///
/// # Errors
///
/// Returns [`StageError::RequiredModuleBuiltElsewhere`] naming the modules requiring it, the
/// file and where Rojo builds it.
fn refuse_module_built_elsewhere(
    module_name: &str,
    file: &ModuleFile,
    requested: &RequiredNativeModules,
) -> Result<(), StageError> {
    let required_location: PathBuf = module_name.split('/').collect();
    match read_module_file(&file.relative_path).rojo {
        ModuleFileReading::Module { module } if module.location != required_location => {
            Err(StageError::RequiredModuleBuiltElsewhere {
                requiring_modules: requested
                    .modules()
                    .filter(|(name, _)| name.as_str() == module_name)
                    .flat_map(|(_, required_by)| required_by.iter().cloned())
                    .collect(),
                required_module: module_name.to_owned(),
                found_file: file.relative_path.clone(),
                built_location: module.location,
            })
        }
        // A top-level `init.luau` is refused where it is placed, as the output folder's own
        // file, and a `.luau` file always carries its name outside.
        ModuleFileReading::Module { .. }
        | ModuleFileReading::OutputFolder
        | ModuleFileReading::NamedInside
        | ModuleFileReading::OtherFile => Ok(()),
    }
}

/// Reads the `require`s of every native file staged from a `--runtime-dir` folder, which are
/// all read whether or not anything requires them.
fn read_explicit_runtime_files(
    scan: &mut RuntimeRequireScan,
    staged_files: &BTreeMap<PathBuf, StagedFile>,
) -> Result<(), StageError> {
    for (relative_path, staged) in staged_files {
        match staged.origin {
            OutputOrigin::RuntimeFile { .. } => {
                let file = ModuleFile {
                    relative_path: relative_path.clone(),
                    file_module_name: runtime_module_name(relative_path)?,
                };
                read_native_file(scan, &file, staged)?;
            }
            OutputOrigin::CompiledModule { .. } | OutputOrigin::CompiledDeclaration { .. } => {}
        }
    }
    Ok(())
}

/// The slash-separated module name of a runtime file's path under its folder, without `.luau`.
fn runtime_module_name(relative_path: &Path) -> Result<String, StageError> {
    let without_extension = relative_path.with_extension("");
    let mut segments = Vec::new();
    for component in without_extension.components() {
        let Some(segment) = component.as_os_str().to_str() else {
            return Err(StageError::RuntimeFileNameNotUtf8 {
                relative_path: relative_path.to_path_buf(),
            });
        };
        segments.push(segment);
    }
    Ok(segments.join("/"))
}

fn decode_runtime_source<'bytes>(
    path: &Path,
    bytes: &'bytes [u8],
) -> Result<&'bytes str, StageError> {
    std::str::from_utf8(bytes).map_err(|cause| StageError::InvalidUtf8RuntimeFile {
        path: path.to_path_buf(),
        cause,
    })
}

fn find_unique_runtime_file(
    roots: &BTreeSet<PathBuf>,
    relative_path: &Path,
) -> Result<Option<(PathBuf, Vec<u8>)>, StageError> {
    let mut found: Option<(PathBuf, Vec<u8>)> = None;
    for root in roots {
        let candidate_path = root.join(relative_path);
        let Some(contents) = read_optional_file_bytes(&candidate_path)? else {
            continue;
        };
        if let Some((existing_path, _)) = found {
            return Err(StageError::OutputPathCollision {
                relative_path: relative_path.to_path_buf(),
                existing: Box::new(OutputOrigin::RuntimeFile {
                    source_path: existing_path,
                }),
                incoming: Box::new(OutputOrigin::RuntimeFile {
                    source_path: candidate_path,
                }),
            });
        }
        found = Some((candidate_path, contents));
    }
    Ok(found)
}

/// Returns the relative `.luau` output path for a Gleam module name.
#[must_use]
fn module_relative_path(module_name: &str) -> PathBuf {
    module_file_path(module_name, luau_module_file())
}

/// The relative path of the file of `kind` for a slash-separated module name.
#[must_use]
fn module_file_path(module_name: &str, kind: ModuleFileKind) -> PathBuf {
    let (folders, stem) = match module_name.rsplit_once('/') {
        Some((folders, stem)) => (folders, stem),
        None => ("", module_name),
    };
    let mut relative_path: PathBuf = folders.split('/').collect();
    relative_path.push(file_name_with_ending(stem, kind.ending));
    relative_path
}

/// The bytes of the runtime file at `path`, or nothing when no entry or only a folder is there:
/// a folder named like a module file is never that module.
///
/// # Errors
///
/// Returns [`StageError::RuntimeFileNotRegular`] for an entry that is not a regular file, such
/// as a named pipe, which reading would wait on forever, and [`StageError::ReadFile`] when the
/// entry cannot be inspected or read.
fn read_optional_file_bytes(path: &Path) -> Result<Option<Vec<u8>>, StageError> {
    match fs::metadata(path) {
        Ok(metadata) if metadata.is_file() => {
            let contents = fs::read(path).map_err(|cause| StageError::ReadFile {
                path: path.to_path_buf(),
                cause,
            })?;
            Ok(Some(contents))
        }
        Ok(metadata) if metadata.is_dir() => Ok(None),
        Ok(_) => Err(StageError::RuntimeFileNotRegular {
            path: path.to_path_buf(),
        }),
        Err(cause) if cause.kind() == io::ErrorKind::NotFound => Ok(None),
        Err(cause) => Err(StageError::ReadFile {
            path: path.to_path_buf(),
            cause,
        }),
    }
}
