use std::{
    collections::{BTreeMap, BTreeSet},
    ffi::OsStr,
    fmt, fs, io,
    path::{Path, PathBuf},
};

use serde::{
    Deserialize, Deserializer,
    de::{IgnoredAny, MapAccess, Visitor},
};

const DEFAULT_ROJO_FILES: [&str; 2] = ["default.project.json", "studio.project.json"];
const ROJO_SINGLE_FILE_EXTENSIONS: [&str; 8] =
    ["luau", "lua", "json", "toml", "rbxm", "rbxmx", "txt", "csv"];

/// Why resolving an output directory from a Rojo project file failed.
#[derive(Debug, thiserror::Error)]
pub(crate) enum RojoError {
    /// A Rojo project file could not be read.
    #[error("could not read {path:?}: {cause}")]
    ReadProject {
        /// Path to the Rojo project file.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// A Rojo project file could not be parsed as JSON matching the Rojo tree format.
    #[error("could not parse Rojo project {path:?}: {cause}")]
    ParseProject {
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
    NoOutputDirectory {
        /// Path to the Rojo project file.
        rojo_path: PathBuf,
    },
    /// A Rojo project file mapped more than one directory `$path`.
    #[error(
        "Rojo project {rojo_path:?} maps multiple directory `$path` entries ({}); pass `--out` to choose one",
        format_paths(candidates)
    )]
    AmbiguousOutput {
        /// Path to the Rojo project file.
        rojo_path: PathBuf,
        /// The candidate output directories found in the Rojo tree.
        candidates: Vec<PathBuf>,
    },
}

/// Inputs used to choose the output directory source for a build or watch run.
#[derive(Clone, Copy)]
pub(super) struct OutputDirectorySelection<'args> {
    /// Path to the Gleam project directory containing `gleam.toml`.
    pub(super) project_root: &'args Path,
    /// Explicit output directory from `--out`, overriding Rojo detection.
    pub(super) output_directory: Option<&'args Path>,
    /// Explicit Rojo project file from `--rojo`, used when `--out` is omitted.
    pub(super) rojo_path: Option<&'args Path>,
}

/// How the output directory for compiled `.luau` files is chosen.
#[derive(Clone, Copy)]
pub(super) enum OutputDirectorySource<'args> {
    /// Explicit output directory from `--out`, overriding Rojo detection.
    ExplicitDirectory(&'args Path),
    /// Explicit Rojo project file from `--rojo`.
    RojoProject(&'args Path),
    /// Auto-detect from `default.project.json`, `studio.project.json`, or `build/luau`.
    AutoDetect {
        /// Path to the Gleam project directory containing `gleam.toml`.
        project_root: &'args Path,
    },
}

/// Chooses the output directory source from explicit `--out`, `--rojo`, or auto-detection.
#[must_use]
pub(super) fn select_output_directory_source(
    selection: OutputDirectorySelection<'_>,
) -> OutputDirectorySource<'_> {
    if let Some(output_directory) = selection.output_directory {
        return OutputDirectorySource::ExplicitDirectory(output_directory);
    }
    if let Some(rojo_path) = selection.rojo_path {
        return OutputDirectorySource::RojoProject(rojo_path);
    }
    OutputDirectorySource::AutoDetect {
        project_root: selection.project_root,
    }
}

/// Resolves the output directory from `--out`, `--rojo`, or a project Rojo file.
pub(super) fn resolve_output_directory(
    source: OutputDirectorySource<'_>,
) -> Result<PathBuf, RojoError> {
    match source {
        OutputDirectorySource::ExplicitDirectory(output_directory) => {
            Ok(output_directory.to_path_buf())
        }
        OutputDirectorySource::RojoProject(rojo_path) => resolve_explicit_rojo_directory(rojo_path),
        OutputDirectorySource::AutoDetect { project_root } => {
            resolve_auto_detected_directory(project_root)
        }
    }
}

fn resolve_explicit_rojo_directory(rojo_path: &Path) -> Result<PathBuf, RojoError> {
    let contents = fs::read_to_string(rojo_path).map_err(|cause| RojoError::ReadProject {
        path: rojo_path.to_path_buf(),
        cause,
    })?;
    match select_rojo_directory(rojo_path, &contents)? {
        RojoDirectorySelection::Single(directory) => Ok(directory),
        RojoDirectorySelection::NoneFound => Err(RojoError::NoOutputDirectory {
            rojo_path: rojo_path.to_path_buf(),
        }),
        RojoDirectorySelection::Multiple(candidates) => Err(RojoError::AmbiguousOutput {
            rojo_path: rojo_path.to_path_buf(),
            candidates,
        }),
    }
}

fn resolve_auto_detected_directory(project_root: &Path) -> Result<PathBuf, RojoError> {
    for file_name in DEFAULT_ROJO_FILES {
        let candidate_path = project_root.join(file_name);
        let contents = match read_optional_file(&candidate_path)? {
            OptionalFile::Found(contents) => contents,
            OptionalFile::Missing => continue,
        };
        return match select_rojo_directory(&candidate_path, &contents)? {
            RojoDirectorySelection::Single(directory) => Ok(directory),
            RojoDirectorySelection::NoneFound => Ok(default_output_directory(project_root)),
            RojoDirectorySelection::Multiple(candidates) => Err(RojoError::AmbiguousOutput {
                rojo_path: candidate_path,
                candidates,
            }),
        };
    }

    Ok(default_output_directory(project_root))
}

#[derive(Deserialize)]
struct RojoProject {
    tree: RojoNode,
}

#[derive(Deserialize)]
#[serde(untagged)]
enum RojoPath {
    Direct(String),
    Optional { optional: String },
}

struct RojoNode {
    path: Option<RojoPath>,
    children: BTreeMap<String, RojoNode>,
}

struct RojoNodeVisitor;

impl<'de> Visitor<'de> for RojoNodeVisitor {
    type Value = RojoNode;

    fn expecting(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        formatter.write_str("a Rojo tree node object")
    }

    fn visit_map<A>(self, mut map: A) -> Result<Self::Value, A::Error>
    where
        A: MapAccess<'de>,
    {
        let mut path = None;
        let mut children = BTreeMap::new();
        while let Some(key) = map.next_key::<String>()? {
            if key == "$path" {
                let None = path else {
                    return Err(serde::de::Error::duplicate_field("$path"));
                };
                path = Some(map.next_value::<RojoPath>()?);
            } else if key.starts_with('$') {
                let _ignored: IgnoredAny = map.next_value()?;
            } else {
                let child = map.next_value::<RojoNode>()?;
                children.insert(key, child);
            }
        }
        Ok(RojoNode { path, children })
    }
}

impl<'de> Deserialize<'de> for RojoNode {
    fn deserialize<D>(deserializer: D) -> Result<Self, D::Error>
    where
        D: Deserializer<'de>,
    {
        deserializer.deserialize_map(RojoNodeVisitor)
    }
}

enum RojoPathTarget<'path> {
    Directory(&'path Path),
    File,
}

enum RojoDirectorySelection {
    NoneFound,
    Single(PathBuf),
    Multiple(Vec<PathBuf>),
}

enum OptionalFile {
    Found(String),
    Missing,
}

fn read_optional_file(path: &Path) -> Result<OptionalFile, RojoError> {
    match fs::read_to_string(path) {
        Ok(contents) => Ok(OptionalFile::Found(contents)),
        Err(cause) if cause.kind() == io::ErrorKind::NotFound => Ok(OptionalFile::Missing),
        Err(cause) => Err(RojoError::ReadProject {
            path: path.to_path_buf(),
            cause,
        }),
    }
}

fn select_rojo_directory(
    rojo_path: &Path,
    contents: &str,
) -> Result<RojoDirectorySelection, RojoError> {
    let project: RojoProject =
        serde_json::from_str(contents).map_err(|cause| RojoError::ParseProject {
            path: rojo_path.to_path_buf(),
            cause,
        })?;
    let mut directories = BTreeSet::new();
    let rojo_directory = rojo_path
        .parent()
        .filter(|parent| !parent.as_os_str().is_empty());
    collect_directory_paths(&project.tree, rojo_directory, &mut directories);

    let mut candidates = directories.into_iter();
    let Some(first) = candidates.next() else {
        return Ok(RojoDirectorySelection::NoneFound);
    };
    let Some(second) = candidates.next() else {
        return Ok(RojoDirectorySelection::Single(first));
    };
    let mut all_candidates = vec![first, second];
    all_candidates.extend(candidates);
    Ok(RojoDirectorySelection::Multiple(all_candidates))
}

fn collect_directory_paths(
    node: &RojoNode,
    rojo_directory: Option<&Path>,
    directories: &mut BTreeSet<PathBuf>,
) {
    if let Some(rojo_path) = &node.path {
        let raw_path = match rojo_path {
            RojoPath::Direct(path) | RojoPath::Optional { optional: path } => path.as_str(),
        };
        match classify_rojo_path(raw_path) {
            RojoPathTarget::Directory(entry) => {
                directories.insert(resolve_rojo_entry(rojo_directory, entry));
            }
            RojoPathTarget::File => {}
        }
    }
    for child in node.children.values() {
        collect_directory_paths(child, rojo_directory, directories);
    }
}

#[must_use]
fn classify_rojo_path(raw_path: &str) -> RojoPathTarget<'_> {
    let path = Path::new(raw_path);
    let Some(extension) = path.extension().and_then(OsStr::to_str) else {
        return RojoPathTarget::Directory(path);
    };
    if ROJO_SINGLE_FILE_EXTENSIONS
        .iter()
        .any(|candidate| extension.eq_ignore_ascii_case(candidate))
    {
        return RojoPathTarget::File;
    }
    RojoPathTarget::Directory(path)
}

#[must_use]
fn resolve_rojo_entry(rojo_directory: Option<&Path>, entry: &Path) -> PathBuf {
    let normalized_entry = strip_leading_current_directory(entry);
    let Some(parent) = rojo_directory else {
        if normalized_entry.as_os_str().is_empty() {
            return PathBuf::from(".");
        }
        return normalized_entry.to_path_buf();
    };
    if normalized_entry.as_os_str().is_empty() {
        return parent.to_path_buf();
    }
    parent.join(normalized_entry)
}

#[must_use]
fn strip_leading_current_directory(path: &Path) -> &Path {
    let mut stripped = path;
    while let Ok(rest) = stripped.strip_prefix(".") {
        stripped = rest;
    }
    stripped
}

#[must_use]
fn default_output_directory(project_root: &Path) -> PathBuf {
    project_root
        .join(super::build_project::GLEAM_BUILD_FOLDER_NAME)
        .join("luau")
}

#[must_use]
fn format_paths(paths: &[PathBuf]) -> String {
    paths
        .iter()
        .map(|path| path.display().to_string())
        .collect::<Vec<_>>()
        .join(", ")
}
