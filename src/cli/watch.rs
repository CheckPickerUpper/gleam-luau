use std::{
    collections::BTreeSet,
    ffi::OsStr,
    fs, io,
    path::{Path, PathBuf},
    sync::mpsc::{self, RecvError, RecvTimeoutError},
    time::{Duration, Instant},
};

use gleam_luau::LuauRequireStyle;
use notify::{Event, EventKind, RecommendedWatcher, RecursiveMode, Watcher};

use super::{
    BuildArguments, CliError, build_clean_policy, format_build_summary,
    output_directory::{has_extension, has_name_suffix},
    output_directory_source, report_error,
    rojo::resolve_output_directory,
    write_output::{
        BuildRequest, BuildSummary, build_and_write, find_existing_directory,
        resolve_canonical_path, validate_runtime_directory,
    },
};

/// Parameters for `gleam-luau watch`.
pub(super) struct WatchRequest<'args> {
    /// Build options reused on each rebuild.
    pub(super) build: &'args BuildArguments,
    /// Quiet period in milliseconds after the last relevant filesystem event before rebuilding.
    pub(super) debounce_ms: u64,
}

struct WatchFilter {
    ignored_output_dir: PathBuf,
    runtime_directories: Vec<PathBuf>,
    explicit_rojo_path: Option<PathBuf>,
}

struct WatchedRojo {
    canonical_file: PathBuf,
    watch_directory: Option<PathBuf>,
}

#[derive(Clone, Copy)]
enum BuildPhase {
    Initial,
    Rebuild,
}

enum WatchBuildOutcome {
    Built {
        output_directory: PathBuf,
        summary: BuildSummary,
        elapsed: Duration,
    },
    BuildFailed {
        output_directory: Option<PathBuf>,
        error: CliError,
    },
}

enum WatchSignal {
    Rebuild,
    ChannelClosed,
}

/// Runs an initial build, then watches project sources and rebuilds on relevant changes.
pub(super) fn run_watch(request: &WatchRequest<'_>) -> Result<(), CliError> {
    let canonical_project = resolve_canonical_path(&request.build.project)?;
    let canonical_runtime_dirs = collect_watched_runtime_directories(
        &canonical_project,
        &request.build.runtime_directories,
    )?;

    let initial_outcome = run_watch_build(request.build, BuildPhase::Initial)?;
    let initial_output_directory = match &initial_outcome {
        WatchBuildOutcome::Built {
            output_directory, ..
        }
        | WatchBuildOutcome::BuildFailed {
            output_directory: Some(output_directory),
            ..
        } => output_directory.clone(),
        WatchBuildOutcome::BuildFailed {
            output_directory: None,
            ..
        } => resolve_output_directory(output_directory_source(request.build))?,
    };
    report_watch_build_outcome(&initial_outcome);

    let watched_rojo = match request.build.output {
        Some(_) => None,
        None => resolve_watched_rojo(request.build.rojo.as_deref(), &canonical_project)?,
    };
    let rojo_watch_dir = watched_rojo
        .as_ref()
        .and_then(|rojo| rojo.watch_directory.as_deref());

    let (sender, receiver) = mpsc::channel();
    let watcher = start_watcher(
        sender,
        &canonical_project,
        &canonical_runtime_dirs,
        rojo_watch_dir,
    )?;
    let explicit_rojo_path = watched_rojo.map(|rojo| rojo.canonical_file);

    println!(
        "Watching {} for changes...",
        request.build.project.display()
    );

    let mut filter = WatchFilter {
        ignored_output_dir: resolve_output_ignore_path(&initial_output_directory)?,
        runtime_directories: canonical_runtime_dirs,
        explicit_rojo_path,
    };
    let debounce = Duration::from_millis(request.debounce_ms);

    loop {
        match wait_for_relevant_change(&receiver, &filter, debounce) {
            WatchSignal::ChannelClosed => {
                drop(watcher);
                return Err(CliError::WatchChannelClosed);
            }
            WatchSignal::Rebuild => {
                let outcome = run_watch_build(request.build, BuildPhase::Rebuild)?;
                if let Some(output_directory) = outcome_output_directory(&outcome) {
                    filter.ignored_output_dir = resolve_output_ignore_path(output_directory)?;
                }
                report_watch_build_outcome(&outcome);
            }
        }
    }
}

fn outcome_output_directory(outcome: &WatchBuildOutcome) -> Option<&Path> {
    match outcome {
        WatchBuildOutcome::Built {
            output_directory, ..
        } => Some(output_directory.as_path()),
        WatchBuildOutcome::BuildFailed {
            output_directory, ..
        } => output_directory.as_deref(),
    }
}

fn start_watcher(
    sender: mpsc::Sender<notify::Result<Event>>,
    canonical_project: &Path,
    canonical_runtime_dirs: &[PathBuf],
    rojo_watch_dir: Option<&Path>,
) -> Result<RecommendedWatcher, CliError> {
    let mut watcher = notify::recommended_watcher(sender).map_err(|cause| CliError::WatchInit {
        cause: Box::new(cause),
    })?;

    if let Some(source_directory) = find_existing_directory(&canonical_project.join("src"))? {
        watcher
            .watch(&source_directory, RecursiveMode::Recursive)
            .map_err(|cause| CliError::WatchFilesystem {
                path: source_directory,
                cause: Box::new(cause),
            })?;
    }

    watcher
        .watch(canonical_project, RecursiveMode::NonRecursive)
        .map_err(|cause| CliError::WatchFilesystem {
            path: canonical_project.to_path_buf(),
            cause: Box::new(cause),
        })?;

    if let Some(directory) = rojo_watch_dir {
        watcher
            .watch(directory, RecursiveMode::NonRecursive)
            .map_err(|cause| CliError::WatchFilesystem {
                path: directory.to_path_buf(),
                cause: Box::new(cause),
            })?;
    }

    for runtime_directory in canonical_runtime_dirs {
        watcher
            .watch(runtime_directory, RecursiveMode::Recursive)
            .map_err(|cause| CliError::WatchFilesystem {
                path: runtime_directory.clone(),
                cause: Box::new(cause),
            })?;
    }

    Ok(watcher)
}

fn run_watch_build(
    build: &BuildArguments,
    phase: BuildPhase,
) -> Result<WatchBuildOutcome, CliError> {
    let started = Instant::now();
    let output_directory = match resolve_output_directory(output_directory_source(build)) {
        Ok(directory) => directory,
        Err(error) => return classify_watch_build_error(error, None, phase),
    };
    let build_request = BuildRequest {
        project_root: &build.project,
        output_directory: &output_directory,
        require_style: LuauRequireStyle::from(build.require_style),
        runtime_directories: &build.runtime_directories,
        clean_policy: build_clean_policy(build),
    };
    match build_and_write(&build_request) {
        Ok(summary) => Ok(WatchBuildOutcome::Built {
            output_directory,
            summary,
            elapsed: started.elapsed(),
        }),
        Err(error) => classify_watch_build_error(error, Some(output_directory), phase),
    }
}

fn classify_watch_build_error(
    error: CliError,
    output_directory: Option<PathBuf>,
    phase: BuildPhase,
) -> Result<WatchBuildOutcome, CliError> {
    match (phase, error) {
        (BuildPhase::Initial, error @ CliError::Compile(_))
        | (
            BuildPhase::Rebuild,
            error @ (CliError::Compile(_)
            | CliError::ReadFile { .. }
            | CliError::InvalidUtf8RuntimeFile { .. }
            | CliError::OutputPathCollision { .. }
            | CliError::ParseRojoProject { .. }
            | CliError::NoRojoOutputDirectory { .. }
            | CliError::AmbiguousRojoOutput { .. }),
        ) => Ok(WatchBuildOutcome::BuildFailed {
            output_directory,
            error,
        }),
        (
            BuildPhase::Initial,
            error @ (CliError::ReadFile { .. }
            | CliError::InvalidUtf8RuntimeFile { .. }
            | CliError::OutputPathCollision { .. }
            | CliError::ParseRojoProject { .. }
            | CliError::NoRojoOutputDirectory { .. }
            | CliError::AmbiguousRojoOutput { .. }),
        )
        | (
            BuildPhase::Initial | BuildPhase::Rebuild,
            error @ (CliError::WriteFile { .. }
            | CliError::CreateDirectory { .. }
            | CliError::RemoveFile { .. }
            | CliError::RemoveDirectory { .. }
            | CliError::ReadDirectory { .. }
            | CliError::ResolvePath { .. }
            | CliError::RuntimePathNotDirectory { .. }
            | CliError::WalkDirectory { .. }
            | CliError::StripRuntimePrefix { .. }
            | CliError::ReadApiDump { .. }
            | CliError::ParseApiDump { .. }
            | CliError::InvalidApiDump { .. }
            | CliError::GenerateRobloxCollision { .. }
            | CliError::CreateTempDir { .. }
            | CliError::LuauRuntime { .. }
            | CliError::TestsFailed { .. }
            | CliError::WatchInit { .. }
            | CliError::WatchFilesystem { .. }
            | CliError::WatchChannelClosed),
        ) => Err(error),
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
        WatchBuildOutcome::BuildFailed { error, .. } => {
            report_error(error);
        }
    }
}

fn wait_for_relevant_change(
    receiver: &mpsc::Receiver<notify::Result<Event>>,
    filter: &WatchFilter,
    debounce: Duration,
) -> WatchSignal {
    loop {
        let first = match receiver.recv() {
            Ok(event_result) => event_result,
            Err(RecvError) => return WatchSignal::ChannelClosed,
        };
        if !handle_watch_event(first, filter) {
            continue;
        }
        let mut deadline = Instant::now().checked_add(debounce);
        loop {
            let remaining = match deadline {
                Some(target) => target.saturating_duration_since(Instant::now()),
                None => debounce,
            };
            if remaining.is_zero() {
                return WatchSignal::Rebuild;
            }
            match receiver.recv_timeout(remaining) {
                Ok(event_result) => {
                    if handle_watch_event(event_result, filter) {
                        deadline = Instant::now().checked_add(debounce);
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
    if has_extension(path, "gleam") {
        return true;
    }
    if has_name_suffix(path, ".project.json") {
        return true;
    }
    if filter
        .explicit_rojo_path
        .as_deref()
        .is_some_and(|explicit| explicit == path)
    {
        return true;
    }
    if path
        .file_name()
        .and_then(OsStr::to_str)
        .is_some_and(|name| name == "gleam.toml" || name == "manifest.toml")
    {
        return true;
    }
    has_extension(path, "luau")
        && !path.starts_with(&filter.ignored_output_dir)
        && filter
            .runtime_directories
            .iter()
            .any(|runtime_dir| path.starts_with(runtime_dir))
}

fn collect_watched_runtime_directories(
    canonical_project: &Path,
    explicit_directories: &[PathBuf],
) -> Result<Vec<PathBuf>, CliError> {
    let mut unique = BTreeSet::new();
    for directory in explicit_directories {
        unique.insert(validate_runtime_directory(directory)?);
    }
    if let Some(project_runtime) = find_existing_directory(&canonical_project.join("runtime"))? {
        unique.insert(project_runtime);
    }
    Ok(unique.into_iter().collect())
}

fn resolve_watched_rojo(
    rojo_path: Option<&Path>,
    canonical_project: &Path,
) -> Result<Option<WatchedRojo>, CliError> {
    let Some(rojo_path) = rojo_path else {
        return Ok(None);
    };
    let canonical_file = resolve_canonical_path(rojo_path)?;
    let watch_directory = canonical_file
        .parent()
        .filter(|parent| *parent != canonical_project)
        .map(Path::to_path_buf);
    Ok(Some(WatchedRojo {
        canonical_file,
        watch_directory,
    }))
}

fn resolve_output_ignore_path(path: &Path) -> Result<PathBuf, CliError> {
    let absolute = to_absolute_path(path)?;
    canonicalize_existing_prefix(&absolute)
}

fn to_absolute_path(path: &Path) -> Result<PathBuf, CliError> {
    if path.is_absolute() {
        return Ok(path.to_path_buf());
    }
    let current_dir = std::env::current_dir().map_err(|cause| CliError::ResolvePath {
        path: path.to_path_buf(),
        cause,
    })?;
    Ok(current_dir.join(path))
}

fn canonicalize_existing_prefix(path: &Path) -> Result<PathBuf, CliError> {
    let mut cursor = path;
    let mut suffix_components = Vec::new();
    loop {
        match fs::canonicalize(cursor) {
            Ok(mut canonical) => {
                for component in suffix_components.into_iter().rev() {
                    canonical.push(component);
                }
                return Ok(canonical);
            }
            Err(cause) if cause.kind() == io::ErrorKind::NotFound => {
                let Some(file_name) = cursor.file_name() else {
                    return Ok(path.to_path_buf());
                };
                suffix_components.push(file_name.to_os_string());
                let Some(parent) = cursor.parent() else {
                    return Ok(path.to_path_buf());
                };
                cursor = parent;
            }
            Err(cause) => {
                return Err(CliError::ResolvePath {
                    path: cursor.to_path_buf(),
                    cause,
                });
            }
        }
    }
}
