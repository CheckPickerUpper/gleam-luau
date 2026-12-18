use std::{
    collections::{BTreeMap, BTreeSet},
    ffi::OsStr,
    fs, io,
    path::{Component, Path, PathBuf},
    sync::mpsc::{self, RecvError, RecvTimeoutError},
    time::{Duration, Instant},
};

use gleam_luau::{LuauRequireStyle, ModuleFileExtension};
use notify::{Event, EventKind, RecommendedWatcher, RecursiveMode, Watcher};

use super::{
    build_project::{
        BuildError, BuildRequest, BuildSummary, GLEAM_SOURCE_EXTENSION, LeftPath,
        PROJECT_SOURCE_FOLDER_NAME, PreviousBuild, RUNTIME_FOLDER_NAME, RuntimeFolderSearch,
        StageError, WrittenFiles, build_and_write, format_build_summary, report_build_error,
    },
    module_file_reading::is_rojo_project_file,
    output_directory::{
        CleanPolicy, ExistingPrefix, OutputDirectoryError, find_existing_directory, has_extension,
        resolve_canonical_path, resolve_existing_prefix, to_absolute_path,
    },
    rojo::{
        OutputDirectorySelection, RojoError, resolve_output_directory,
        select_output_directory_source,
    },
};

/// Why `gleam-luau watch` could not start or stopped unexpectedly.
#[derive(Debug, thiserror::Error)]
pub(crate) enum WatchError {
    /// A fatal build, Rojo, or filesystem error prevented watching or rebuilding.
    #[error(transparent)]
    Build(#[from] BuildError),
    /// Resolving or inspecting a watched path on disk failed.
    #[error(transparent)]
    OutputDirectory(#[from] OutputDirectoryError),
    /// Initializing the filesystem watcher for `gleam-luau watch` failed.
    #[error("could not initialize filesystem watcher: {cause}")]
    WatcherCreation {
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
    #[error("file watcher stopped unexpectedly while watching {project_root:?}")]
    WatchChannelClosed {
        /// Canonical root directory of the watched project.
        project_root: PathBuf,
    },
}

impl From<RojoError> for WatchError {
    fn from(error: RojoError) -> Self {
        Self::Build(BuildError::Rojo(error))
    }
}

impl From<StageError> for WatchError {
    fn from(error: StageError) -> Self {
        Self::Build(BuildError::Stage(error))
    }
}

/// Build options reused across watch rebuilds.
pub(super) struct WatchBuildOptions<'args> {
    /// Path to the Gleam project directory containing `gleam.toml`.
    pub(super) project_root: &'args Path,
    /// Explicit output directory overriding Rojo detection.
    pub(super) output_directory: Option<&'args Path>,
    /// Explicit Rojo `*.project.json` path used when no explicit output directory is set.
    pub(super) rojo_path: Option<&'args Path>,
    /// Luau `require(...)` style used for generated modules.
    pub(super) require_style: LuauRequireStyle,
    /// Additional directories of native `.luau` runtime files to copy into the output.
    pub(super) runtime_directories: &'args [PathBuf],
    /// Whether existing `.luau`, `.lua` and `.d.ts` files in the output directory are cleaned
    /// first.
    pub(super) clean_policy: CleanPolicy,
}

/// Parameters for `gleam-luau watch`.
pub(super) struct WatchRequest<'args> {
    /// Build options reused on each rebuild.
    pub(super) build: WatchBuildOptions<'args>,
    /// Quiet period after the last relevant filesystem event before rebuilding.
    pub(super) debounce: Duration,
    /// Clock used to measure rebuild duration and debounce deadlines.
    pub(super) now: &'args dyn Fn() -> Instant,
}

struct WatchFilter {
    /// The output folder, canonical as far as it exists; unknown until a build resolves one,
    /// such as while the Rojo project cannot be read.
    output_directory: Option<PathBuf>,
    /// Every path in the output folder the last build changes, relative to it, with what the
    /// build leaves there; none after a build that writes nothing. An event at such a path
    /// while the path still holds what the build leaves is that build's own. Any other change
    /// in the output folder starts a rebuild, which puts back what the build writes.
    last_build_paths: BTreeMap<PathBuf, LeftPath>,
    /// Every runtime folder a build has found, canonical.
    runtime_directories: BTreeSet<PathBuf>,
    /// The project's own `runtime` folder, whose creation triggers a rebuild that then watches it.
    project_runtime_directory: PathBuf,
    /// The project's `src` folder, canonical as far as it exists, as the watcher reports it.
    project_source_directory: PathBuf,
    /// The paths named on the command line that may be missing or replaced: each
    /// `--runtime-dir` folder and the `--rojo` file, absolute.
    named_paths: Vec<PathBuf>,
    /// Where each named path sits under its nearest existing folder as of the last build. A
    /// change at that path, or at a folder on the way to it, starts a rebuild.
    watched_path_locations: BTreeSet<PathBuf>,
}

/// Where an event's path sits against the output folder.
enum OutputFolderPath {
    /// Inside the output folder, relative to it.
    Inside { relative_path: PathBuf },
    /// The output folder itself, or outside it.
    Outside,
}

/// What asking the watcher to follow one folder did.
enum FolderWatch {
    Watched,
    /// The folder was deleted after the build resolved it.
    Gone,
}

/// One watch build and the runtime folders it found, which the watcher follows.
struct WatchBuild {
    outcome: WatchBuildOutcome,
    runtime_folders: RuntimeFolderSearch,
}

/// The project files whose change starts a rebuild wherever they sit.
#[derive(Clone, Copy, strum::EnumString)]
enum ProjectFile {
    #[strum(serialize = "gleam.toml")]
    GleamConfiguration,
    #[strum(serialize = "manifest.toml")]
    Manifest,
}

enum WatchBuildOutcome {
    Built {
        output_directory: PathBuf,
        summary: BuildSummary,
        elapsed: Duration,
    },
    BuildFailed {
        output_directory: PathBuf,
        error: BuildError,
    },
    /// The Rojo project names no output folder watch can use, so no build ran.
    OutputFolderUnknown { error: RojoError },
}

enum WatchSignal {
    Rebuild,
    ChannelClosed,
}

/// Runs an initial build, then watches project sources and rebuilds on relevant changes.
pub(super) fn run_watch(request: &WatchRequest<'_>) -> Result<(), WatchError> {
    let canonical_project = resolve_canonical_path(request.build.project_root)?;
    let mut initial_build = run_watch_rebuild(&request.build, None, request.now)?;
    report_watch_build_outcome(&initial_build.outcome);

    let (sender, receiver) = mpsc::channel();
    let mut watcher = start_watcher(sender, &canonical_project)?;

    println!(
        "Watching {} for changes...",
        request.build.project_root.display()
    );

    let mut filter = WatchFilter {
        output_directory: None,
        last_build_paths: BTreeMap::new(),
        runtime_directories: BTreeSet::new(),
        project_runtime_directory: canonical_project.join(RUNTIME_FOLDER_NAME),
        project_source_directory: resolve_existing_prefix(
            &canonical_project.join(PROJECT_SOURCE_FOLDER_NAME),
        )?
        .path,
        named_paths: collect_named_paths(&request.build)?,
        watched_path_locations: BTreeSet::new(),
    };
    // The record of the last successful build's output, whose files watch writes over
    // whatever they hold; a failed build writes nothing, so the record stays.
    let mut last_written = None;
    follow_watch_build(
        &mut watcher,
        &mut filter,
        &mut initial_build,
        &mut last_written,
    )?;
    let debounce = request.debounce;

    loop {
        match wait_for_relevant_change(&receiver, &filter, debounce, request.now) {
            WatchSignal::ChannelClosed => {
                drop(watcher);
                return Err(WatchError::WatchChannelClosed {
                    project_root: canonical_project,
                });
            }
            WatchSignal::Rebuild => {
                let mut build =
                    run_watch_rebuild(&request.build, last_written.as_ref(), request.now)?;
                follow_watch_build(&mut watcher, &mut filter, &mut build, &mut last_written)?;
                report_watch_build_outcome(&build.outcome);
            }
        }
    }
}

/// Points watch at what a build uses: its output folder, taking from the build what it leaves
/// at each path it changes there, and its runtime folders. A successful build becomes
/// `last_written`.
fn follow_watch_build(
    watcher: &mut RecommendedWatcher,
    filter: &mut WatchFilter,
    build: &mut WatchBuild,
    last_written: &mut Option<WrittenFiles>,
) -> Result<(), WatchError> {
    if let Some(output_directory) = outcome_output_directory(&build.outcome) {
        let output_directory = resolve_output_path(output_directory)?;
        // Watched again after every build, since a folder that came back is a new folder to
        // the watcher.
        // A build that failed may leave no output folder (`Gone`); the build that creates it
        // watches it.
        match watch_folder(watcher, &output_directory, RecursiveMode::Recursive)? {
            FolderWatch::Watched | FolderWatch::Gone => {}
        }
        filter.output_directory = Some(output_directory);
    }
    filter.last_build_paths = match &mut build.outcome {
        WatchBuildOutcome::Built {
            output_directory,
            summary,
            ..
        } => {
            *last_written = Some(WrittenFiles {
                output_directory: resolve_output_path(output_directory)?,
                files: list_written_files(&summary.left_paths),
            });
            std::mem::take(&mut summary.left_paths)
        }
        WatchBuildOutcome::BuildFailed { .. } | WatchBuildOutcome::OutputFolderUnknown { .. } => {
            BTreeMap::new()
        }
    };
    match &build.runtime_folders {
        RuntimeFolderSearch::Found { folders } => {
            filter.runtime_directories.extend(folders.iter().cloned());
        }
        // The folders found earlier stay watched.
        RuntimeFolderSearch::StoppedBefore => {}
    }
    watch_runtime_folders(watcher, &filter.runtime_directories, &build.runtime_folders)?;
    filter.watched_path_locations = watch_path_locations(watcher, filter.named_paths.iter())?;
    Ok(())
}

/// Asks the watcher to follow `folder`.
fn watch_folder(
    watcher: &mut RecommendedWatcher,
    folder: &Path,
    mode: RecursiveMode,
) -> Result<FolderWatch, WatchError> {
    match watcher.watch(folder, mode) {
        Ok(()) => Ok(FolderWatch::Watched),
        Err(notify::Error {
            kind: notify::ErrorKind::PathNotFound,
            ..
        }) => Ok(FolderWatch::Gone),
        Err(cause) => Err(WatchError::WatchFilesystem {
            path: folder.to_path_buf(),
            cause: Box::new(cause),
        }),
    }
}

/// The absolute paths of each `--runtime-dir` folder and, when Rojo picks the output folder,
/// the `--rojo` file.
fn collect_named_paths(build: &WatchBuildOptions<'_>) -> Result<Vec<PathBuf>, WatchError> {
    let rojo_path = match build.output_directory {
        Some(_) => None,
        None => build.rojo_path,
    };
    let mut named_paths = Vec::new();
    for path in build
        .runtime_directories
        .iter()
        .map(PathBuf::as_path)
        .chain(rojo_path)
    {
        named_paths.push(to_absolute_path(path)?);
    }
    Ok(named_paths)
}

/// Watches the nearest existing folder above each path, so deleting the path, or creating it
/// or any missing folder on the way to it, starts a rebuild. Watched again after every build,
/// since a folder that came back is a new folder to the watcher.
fn watch_path_locations<'path>(
    watcher: &mut RecommendedWatcher,
    paths: impl Iterator<Item = &'path PathBuf>,
) -> Result<BTreeSet<PathBuf>, WatchError> {
    let mut locations = BTreeSet::new();
    for step in paths.flat_map(|path| resolution_steps(path)) {
        let (Some(parent), Some(last_component)) = (step.parent(), step.components().next_back())
        else {
            // A filesystem root has no folder above it, and always exists.
            continue;
        };
        let parent = watch_existing_ancestor(watcher, parent)?;
        locations.insert(parent.path.join(last_component));
    }
    Ok(locations)
}

/// The written paths the system passes through to find `path`: the path itself, and each
/// folder a later `..` steps back out of, as `gone` in `gone/../rt`. Deleting such a folder
/// changes where the path leads although nothing at the path's own location changes.
fn resolution_steps(path: &Path) -> Vec<PathBuf> {
    let components: Vec<Component<'_>> = path.components().collect();
    let mut prefix = PathBuf::new();
    let mut steps = Vec::new();
    for (index, component) in components.iter().enumerate() {
        prefix.push(component);
        let stepped_out_of = components
            .iter()
            .skip(index + 1)
            .any(|later| matches!(later, Component::ParentDir));
        match component {
            Component::Normal(_) if stepped_out_of => steps.push(prefix.clone()),
            Component::Normal(_)
            | Component::Prefix(_)
            | Component::RootDir
            | Component::CurDir
            | Component::ParentDir => {}
        }
    }
    steps.push(path.to_path_buf());
    steps
}

/// Watches the nearest existing folder at or above `path`, resolving again when that folder
/// is deleted before the watcher can follow it.
fn watch_existing_ancestor(
    watcher: &mut RecommendedWatcher,
    path: &Path,
) -> Result<ExistingPrefix, WatchError> {
    loop {
        let prefix = resolve_existing_prefix(path)?;
        match watch_folder(
            watcher,
            &prefix.existing_ancestor,
            RecursiveMode::NonRecursive,
        )? {
            FolderWatch::Watched => return Ok(prefix),
            FolderWatch::Gone => {
                eprintln!(
                    "warning: {} was deleted while watch was following it; watching the folder \
                     above it",
                    prefix.existing_ancestor.display()
                );
            }
        }
    }
}

/// Watches every runtime folder watch knows of, such as a dependency's `runtime` folder or a
/// project `runtime` folder created after watch started. A folder deleted and created again
/// has a new inode that the old watch no longer sees, so each folder is watched again after
/// every build; watching a folder already watched only adds to its watch. A folder is kept
/// after it is deleted, so that creating it again starts a rebuild.
fn watch_runtime_folders(
    watcher: &mut RecommendedWatcher,
    runtime_directories: &BTreeSet<PathBuf>,
    latest_search: &RuntimeFolderSearch,
) -> Result<(), WatchError> {
    for folder in runtime_directories {
        match (
            watch_folder(watcher, folder, RecursiveMode::Recursive)?,
            was_found(latest_search, folder),
        ) {
            // A folder an earlier build finds and this one does not: this build's own errors or
            // output already show its deletion.
            (FolderWatch::Watched, _) | (FolderWatch::Gone, false) => {}
            // The build just read this folder, so its deletion happened since then. A deleted
            // folder is watched again by the next build that finds it. That build starts when
            // the folder's own deletion or replacement is seen, or for the project's `runtime`
            // folder when it is created again.
            (FolderWatch::Gone, true) => eprintln!(
                "warning: runtime folder {} was deleted; watch follows it again once a build \
                 finds it",
                folder.display()
            ),
        }
    }
    Ok(())
}

/// Whether the search found `folder`.
#[must_use]
fn was_found(search: &RuntimeFolderSearch, folder: &Path) -> bool {
    match search {
        RuntimeFolderSearch::Found { folders } => folders.contains(folder),
        RuntimeFolderSearch::StoppedBefore => false,
    }
}

fn outcome_output_directory(outcome: &WatchBuildOutcome) -> Option<&Path> {
    match outcome {
        WatchBuildOutcome::Built {
            output_directory, ..
        }
        | WatchBuildOutcome::BuildFailed {
            output_directory, ..
        } => Some(output_directory.as_path()),
        WatchBuildOutcome::OutputFolderUnknown { .. } => None,
    }
}

fn start_watcher(
    sender: mpsc::Sender<notify::Result<Event>>,
    canonical_project: &Path,
) -> Result<RecommendedWatcher, WatchError> {
    let mut watcher =
        notify::recommended_watcher(sender).map_err(|cause| WatchError::WatcherCreation {
            cause: Box::new(cause),
        })?;

    if let Some(source_directory) =
        find_existing_directory(&canonical_project.join(PROJECT_SOURCE_FOLDER_NAME))?
    {
        watcher
            .watch(&source_directory, RecursiveMode::Recursive)
            .map_err(|cause| WatchError::WatchFilesystem {
                path: source_directory,
                cause: Box::new(cause),
            })?;
    }

    watcher
        .watch(canonical_project, RecursiveMode::NonRecursive)
        .map_err(|cause| WatchError::WatchFilesystem {
            path: canonical_project.to_path_buf(),
            cause: Box::new(cause),
        })?;

    Ok(watcher)
}

fn resolve_watch_output_directory(build: &WatchBuildOptions<'_>) -> Result<PathBuf, RojoError> {
    resolve_output_directory(select_output_directory_source(OutputDirectorySelection {
        project_root: build.project_root,
        output_directory: build.output_directory,
        rojo_path: build.rojo_path,
    }))
}

/// Builds into `output_directory`. A failure the next edit can fix is reported and watch goes
/// on; one that leaves watch unable to write or read its folders stops it.
fn run_watch_build(
    build: &WatchBuildOptions<'_>,
    output_directory: PathBuf,
    previous_build: PreviousBuild<'_>,
    now: &dyn Fn() -> Instant,
) -> Result<WatchBuild, WatchError> {
    let started = now();
    let run = build_and_write(&BuildRequest {
        project_root: build.project_root,
        output_directory: &output_directory,
        require_style: build.require_style,
        runtime_directories: build.runtime_directories,
        clean_policy: build.clean_policy,
        previous_build,
    });
    let outcome = match run.outcome {
        Ok(summary) => WatchBuildOutcome::Built {
            output_directory,
            summary,
            elapsed: now().saturating_duration_since(started),
        },
        Err(error) => handle_build_error(error, output_directory)?,
    };
    Ok(WatchBuild {
        outcome,
        runtime_folders: run.runtime_folders,
    })
}

fn run_watch_rebuild(
    build: &WatchBuildOptions<'_>,
    last_written: Option<&WrittenFiles>,
    now: &dyn Fn() -> Instant,
) -> Result<WatchBuild, WatchError> {
    let previous_build = match last_written {
        Some(written) => PreviousBuild::Wrote { written },
        None => PreviousBuild::Unknown,
    };
    match resolve_watch_output_directory(build) {
        Ok(output_directory) => run_watch_build(build, output_directory, previous_build, now),
        Err(error) => Ok(WatchBuild {
            outcome: WatchBuildOutcome::OutputFolderUnknown { error },
            runtime_folders: RuntimeFolderSearch::StoppedBefore,
        }),
    }
}

/// Reports a failure the next edit can fix, so watch goes on, and stops watch on one that
/// leaves it unable to read or write its folders.
fn handle_build_error(
    error: BuildError,
    output_directory: PathBuf,
) -> Result<WatchBuildOutcome, WatchError> {
    match error {
        // A kept file or link in the output folder fixes those blocked by one once it is
        // deleted, which watch sees there as a path the last build does not change.
        error @ (BuildError::Compile(_)
        | BuildError::Rojo(
            RojoError::ReadProject { .. }
            | RojoError::ParseProject { .. }
            | RojoError::NoOutputDirectory { .. }
            | RojoError::AmbiguousOutput { .. },
        )
        | BuildError::Stage(
            StageError::ReadFile { .. }
            | StageError::InvalidUtf8RuntimeFile { .. }
            | StageError::NativeRequires(_)
            | StageError::RuntimeFileNameNotUtf8 { .. }
            | StageError::FolderModuleCollision { .. }
            | StageError::OutputFolderModule { .. }
            | StageError::KeptOutputFolderModule { .. }
            | StageError::KeptFileBuildsModule { .. }
            | StageError::KeptFileWrittenOver { .. }
            | StageError::NotRegularFileWrittenOver { .. }
            | StageError::RuntimeFileNotRegular { .. }
            | StageError::FileWhereFolderNeeded { .. }
            | StageError::StagedFileHoldsStagedPath { .. }
            | StageError::KeptFileNamesFolder { .. }
            | StageError::KeptFileNamedInside { .. }
            | StageError::WrittenFileNamesFolder { .. }
            | StageError::OutputFolderHoldsSource { .. }
            | StageError::OutputFolderInsideSourceFolder { .. }
            | StageError::RuntimeFileInsideOutputFolder { .. }
            | StageError::WriteThroughLink { .. }
            | StageError::ModuleWrittenTwice { .. }
            | StageError::MissingRuntimeModules { .. }
            | StageError::RequiredModuleBuiltElsewhere { .. }
            | StageError::RuntimeDirectoryMissing { .. }
            | StageError::RuntimePathNotDirectory { .. }
            | StageError::OutputPathCollision { .. },
        )) => Ok(WatchBuildOutcome::BuildFailed {
            output_directory,
            error,
        }),
        error @ BuildError::Stage(
            StageError::OutputDirectory(
                OutputDirectoryError::ReadFile { .. }
                | OutputDirectoryError::WriteFile { .. }
                | OutputDirectoryError::CreateDirectory { .. }
                | OutputDirectoryError::RemoveFile { .. }
                | OutputDirectoryError::RemoveDirectory { .. }
                | OutputDirectoryError::ReadDirectory { .. }
                | OutputDirectoryError::WalkDirectory { .. }
                | OutputDirectoryError::OutsideScannedDirectory { .. }
                | OutputDirectoryError::ResolvePath { .. }
                | OutputDirectoryError::ReadLink { .. },
            )
            | StageError::StripRuntimePrefix { .. },
        ) => Err(WatchError::Build(error)),
    }
}

fn report_watch_build_outcome(outcome: &WatchBuildOutcome) {
    match outcome {
        WatchBuildOutcome::Built {
            output_directory,
            summary,
            elapsed,
        } => {
            println!(
                "{} ({} ms)",
                format_build_summary(summary, output_directory),
                elapsed.as_millis()
            );
        }
        WatchBuildOutcome::BuildFailed { error, .. } => report_build_error(error),
        WatchBuildOutcome::OutputFolderUnknown { error } => eprintln!("error: {error}"),
    }
}

fn wait_for_relevant_change(
    receiver: &mpsc::Receiver<notify::Result<Event>>,
    filter: &WatchFilter,
    debounce: Duration,
    now: &dyn Fn() -> Instant,
) -> WatchSignal {
    loop {
        let first = match receiver.recv() {
            Ok(event_result) => event_result,
            Err(RecvError) => return WatchSignal::ChannelClosed,
        };
        if !handle_watch_event(first, filter) {
            continue;
        }
        let mut deadline = now().checked_add(debounce);
        loop {
            let remaining = match deadline {
                Some(target) => target.saturating_duration_since(now()),
                None => debounce,
            };
            if remaining.is_zero() {
                return WatchSignal::Rebuild;
            }
            match receiver.recv_timeout(remaining) {
                Ok(event_result) => {
                    if handle_watch_event(event_result, filter) {
                        deadline = now().checked_add(debounce);
                    }
                }
                Err(RecvTimeoutError::Timeout) => return WatchSignal::Rebuild,
                Err(RecvTimeoutError::Disconnected) => return WatchSignal::ChannelClosed,
            }
        }
    }
}

fn handle_watch_event(event_result: notify::Result<Event>, filter: &WatchFilter) -> bool {
    match event_result {
        Ok(event) => is_relevant_event(&event, filter),
        Err(cause) => {
            eprintln!("warning: filesystem watcher error: {cause}");
            false
        }
    }
}

#[must_use]
fn is_relevant_event(event: &Event, filter: &WatchFilter) -> bool {
    match event.kind {
        EventKind::Access(_) => return false,
        EventKind::Any
        | EventKind::Create(_)
        | EventKind::Modify(_)
        | EventKind::Remove(_)
        | EventKind::Other => {}
    }
    event
        .paths
        .iter()
        .any(|path| is_relevant_path(path, filter))
}

#[must_use]
fn is_relevant_path(path: &Path, filter: &WatchFilter) -> bool {
    match read_output_folder_path(path, filter) {
        OutputFolderPath::Inside { relative_path } => {
            let Some(left) = filter.last_build_paths.get(&relative_path) else {
                return true;
            };
            return !still_holds(path, left);
        }
        OutputFolderPath::Outside => {}
    }
    if is_relevant_source_path(path, filter) {
        return true;
    }
    if is_rojo_project_file(path)
        || path == filter.project_runtime_directory
        || filter.runtime_directories.contains(path)
        || filter
            .watched_path_locations
            .iter()
            .any(|location| location.starts_with(path))
    {
        return true;
    }
    let project_file = path
        .file_name()
        .and_then(OsStr::to_str)
        .map(str::parse::<ProjectFile>);
    match project_file {
        Some(Ok(ProjectFile::GleamConfiguration | ProjectFile::Manifest)) => true,
        // strum's parse error carries nothing: the name is simply not a project file.
        Some(Err(_)) | None => false,
    }
}

/// Whether `path`, in the project's `src` folder or a runtime folder, may change the modules a
/// build reads from there: anything but a file of another kind. A folder moved in, out or
/// within reports one event at the folder alone, and a removed path no longer says whether
/// it is a file or a folder.
#[must_use]
fn is_relevant_source_path(path: &Path, filter: &WatchFilter) -> bool {
    if path.starts_with(&filter.project_source_directory) {
        return !is_file_of_other_kind(path, GLEAM_SOURCE_EXTENSION);
    }
    let in_runtime_folder = filter
        .runtime_directories
        .iter()
        .any(|runtime_directory| path.starts_with(runtime_directory));
    in_runtime_folder && !is_file_of_other_kind(path, ModuleFileExtension::Luau.into())
}

/// Whether `path` is a regular file whose extension is not `extension`. A path that cannot be
/// read is reported and counted as relevant, so the rebuild reports what is wrong with it.
#[must_use]
fn is_file_of_other_kind(path: &Path, extension: &str) -> bool {
    if has_extension(path, extension) {
        return false;
    }
    match fs::symlink_metadata(path) {
        Ok(metadata) => metadata.is_file(),
        Err(cause) if cause.kind() == io::ErrorKind::NotFound => false,
        Err(cause) => {
            eprintln!(
                "warning: could not read {} to see whether it is a source: {cause}",
                path.display()
            );
            false
        }
    }
}

/// Whether `path` is a regular file holding `contents`. Anything else is not read, as reading a
/// named pipe would wait forever.
fn read_file_matches(path: &Path, contents: &[u8]) -> io::Result<bool> {
    if !fs::symlink_metadata(path)?.file_type().is_file() {
        return Ok(false);
    }
    Ok(fs::read(path)? == contents)
}

/// Whether `path` holds what the last build left there. A path that cannot be read is
/// reported, and taken as changed, so the rebuild reports what is wrong with it.
#[must_use]
fn still_holds(path: &Path, left: &LeftPath) -> bool {
    let found = match left {
        LeftPath::File { contents } => read_file_matches(path, contents),
        LeftPath::Folder => fs::symlink_metadata(path).map(|metadata| metadata.is_dir()),
        LeftPath::Nothing => match fs::symlink_metadata(path) {
            Ok(_) => Ok(false),
            Err(cause) if cause.kind() == io::ErrorKind::NotFound => Ok(true),
            Err(cause) => Err(cause),
        },
    };
    match found {
        Ok(holds) => holds,
        Err(cause) if cause.kind() == io::ErrorKind::NotFound => false,
        Err(cause) => {
            eprintln!(
                "warning: could not read {} to see whether the last build's file changed: \
                 {cause}",
                path.display()
            );
            false
        }
    }
}

/// Where `path` sits against the output folder of the last build.
fn read_output_folder_path(path: &Path, filter: &WatchFilter) -> OutputFolderPath {
    let Some(output_directory) = &filter.output_directory else {
        return OutputFolderPath::Outside;
    };
    let mut remaining = path.components();
    for output_component in output_directory.components() {
        if remaining.next() != Some(output_component) {
            return OutputFolderPath::Outside;
        }
    }
    let relative_path = remaining.as_path();
    if relative_path.as_os_str().is_empty() {
        return OutputFolderPath::Outside;
    }
    OutputFolderPath::Inside {
        relative_path: relative_path.to_path_buf(),
    }
}

/// The files among what a build leaves in its output folder.
#[must_use]
fn list_written_files(left_paths: &BTreeMap<PathBuf, LeftPath>) -> BTreeSet<PathBuf> {
    left_paths
        .iter()
        .filter_map(|(path, left)| match left {
            LeftPath::File { .. } => Some(path.clone()),
            LeftPath::Folder | LeftPath::Nothing => None,
        })
        .collect()
}

fn resolve_output_path(path: &Path) -> Result<PathBuf, OutputDirectoryError> {
    Ok(resolve_existing_prefix(&to_absolute_path(path)?)?.path)
}
