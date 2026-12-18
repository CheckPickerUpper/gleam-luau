use std::{
    collections::{BTreeMap, BTreeSet},
    ffi::OsStr,
    fs, io,
    path::{Component, Path, PathBuf, StripPrefixError},
};

use walkdir::{DirEntry, WalkDir};

/// Why cleaning or writing files in an output directory failed.
#[derive(Debug, thiserror::Error)]
pub(crate) enum OutputDirectoryError {
    /// An existing file could not be read.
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
    /// An existing generated file could not be removed.
    #[error("could not remove {path:?}: {cause}")]
    RemoveFile {
        /// The file path that could not be removed.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// An empty directory could not be removed.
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
    /// A directory tree could not be scanned.
    #[error("could not scan directory {directory:?}: {cause}")]
    WalkDirectory {
        /// The root directory being walked.
        directory: PathBuf,
        /// The walker error.
        #[source]
        cause: walkdir::Error,
    },
    /// A file found while scanning a directory did not sit under it.
    #[error("{path:?} found while scanning {directory:?} is not inside it: {cause}")]
    OutsideScannedDirectory {
        /// The file found.
        path: PathBuf,
        /// The directory being scanned.
        directory: PathBuf,
        /// The path error.
        #[source]
        cause: StripPrefixError,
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
    /// A link, or what it points to, could not be read.
    #[error("could not read the link {path:?}: {cause}")]
    ReadLink {
        /// The link.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
}

/// Whether existing generated files in the output directory are cleaned, read from `--clean`.
#[derive(Clone, Copy, Debug, clap::ValueEnum)]
pub(super) enum CleanPolicy {
    /// Leave existing files in the output directory untouched unless overwritten.
    PreserveExisting,
    /// Remove matching stale or existing generated files, and the folders that leaves empty.
    Clean,
}

/// How a kind of file's name ends, such as the generated files `--clean` removes.
#[derive(Clone, Copy, Debug)]
pub(super) enum FileNameEnding<'pattern> {
    /// Matches files whose extension equals this value, case included.
    Extension(&'pattern str),
    /// Matches files whose file name ends with this suffix after a non-empty stem, case
    /// included, such as `".d.ts"`.
    NameSuffix(&'pattern str),
}

/// A path read against one file name ending.
pub(super) enum EndingReading {
    /// The path ends that way; `without_ending` is the path with the ending taken off.
    Ends { without_ending: PathBuf },
    /// The path ends some other way.
    EndsOtherwise,
}

enum DirectoryOccupancy {
    Empty,
    NonEmpty,
}

enum ExistingFileState {
    Matches,
    NeedsWrite,
}

/// Removes the files with `extension` under `directory` whose paths are absent from
/// `kept_paths`, then the folders that leaves empty.
pub(super) fn remove_stale_files_with_extension(
    directory: &Path,
    extension: &str,
    kept_paths: &BTreeSet<PathBuf>,
) -> Result<(), OutputDirectoryError> {
    let stale_files: BTreeSet<PathBuf> = read_folder_contents(directory)?
        .files
        .into_iter()
        .filter(|relative_path| {
            has_extension(relative_path, extension)
                && !kept_paths.contains(&directory.join(relative_path))
        })
        .collect();
    remove_files_and_emptied_folders(directory, &stale_files)?;
    Ok(())
}

/// Removes each of `files`, relative to `directory`, then every folder above them that the
/// removal left empty, returning those folders. Rojo builds a folder into an instance whatever
/// it holds, so an emptied folder would still build one; a folder that was empty already is
/// one the user made, and stays.
pub(super) fn remove_files_and_emptied_folders(
    directory: &Path,
    files: &BTreeSet<PathBuf>,
) -> Result<BTreeSet<PathBuf>, OutputDirectoryError> {
    for relative_path in files {
        let path = directory.join(relative_path);
        fs::remove_file(&path).map_err(|cause| OutputDirectoryError::RemoveFile { path, cause })?;
    }
    let mut removed_folders = BTreeSet::new();
    // Deepest first, so a folder holding only an emptied folder is emptied in turn.
    for folder in folders_above(files.iter()).iter().rev() {
        let path = directory.join(folder);
        match inspect_directory_occupancy(&path)? {
            DirectoryOccupancy::Empty => {
                fs::remove_dir(&path)
                    .map_err(|cause| OutputDirectoryError::RemoveDirectory { path, cause })?;
                removed_folders.insert(folder.clone());
            }
            DirectoryOccupancy::NonEmpty => {}
        }
    }
    Ok(removed_folders)
}

/// The folders of `contents` that stay once [`remove_files_and_emptied_folders`] removes
/// `removed_files`: every folder above a file or link that stays, every folder above no
/// removed file, since the removal never looks at it, and every link to a folder.
#[must_use]
pub(super) fn find_folders_left_after_removal(
    contents: &FolderContents,
    removed_files: &BTreeSet<PathBuf>,
) -> BTreeSet<PathBuf> {
    let emptied_candidates = folders_above(removed_files.iter());
    let untouched_folders: BTreeSet<PathBuf> = contents
        .folders
        .iter()
        .filter(|folder| !emptied_candidates.contains(*folder))
        .cloned()
        .collect();
    let staying_entries: BTreeSet<PathBuf> = contents
        .files
        .iter()
        .filter(|file| !removed_files.contains(*file))
        .chain(contents.links.keys())
        .chain(&untouched_folders)
        .cloned()
        .collect();
    let mut left_folders = folders_above(staying_entries.iter());
    left_folders.extend(untouched_folders);
    left_folders.extend(
        contents
            .links
            .iter()
            .filter_map(|(path, link)| match link.destination {
                LinkDestination::Folder => Some(path.clone()),
                LinkDestination::File | LinkDestination::Nothing => None,
            }),
    );
    left_folders
}

/// Every folder above any of `paths`, below the folder they are relative to.
pub(super) fn folders_above<'path>(
    paths: impl Iterator<Item = &'path PathBuf>,
) -> BTreeSet<PathBuf> {
    paths
        .flat_map(|path| path.ancestors().skip(1))
        .filter(|folder| !folder.as_os_str().is_empty())
        .map(Path::to_path_buf)
        .collect()
}

/// One step of walking a directory that may not exist yet.
enum WalkedEntry {
    Entry(DirEntry),
    DirectoryMissing,
}

fn read_walked_entry(
    entry: walkdir::Result<DirEntry>,
    directory: &Path,
) -> Result<WalkedEntry, OutputDirectoryError> {
    match entry {
        Ok(entry) => Ok(WalkedEntry::Entry(entry)),
        Err(cause) => read_walk_error(cause, directory),
    }
}

/// A walk error that says the walked folder itself is missing, or the error otherwise.
fn read_walk_error(
    cause: walkdir::Error,
    directory: &Path,
) -> Result<WalkedEntry, OutputDirectoryError> {
    let root_missing = match cause.io_error() {
        Some(error) => cause.depth() == 0 && error.kind() == io::ErrorKind::NotFound,
        None => false,
    };
    if root_missing {
        return Ok(WalkedEntry::DirectoryMissing);
    }
    Err(OutputDirectoryError::WalkDirectory {
        directory: directory.to_path_buf(),
        cause,
    })
}

/// Everything under a folder, as paths relative to it.
pub(super) struct FolderContents {
    /// Every entry that is neither a folder nor a link.
    pub(super) files: BTreeSet<PathBuf>,
    /// Every folder below it, not counting links to folders.
    pub(super) folders: BTreeSet<PathBuf>,
    /// Every link, by its path. The walk never follows one, so nothing below a link is listed.
    pub(super) links: BTreeMap<PathBuf, FolderLink>,
}

/// A link found in a folder.
#[derive(Clone, Debug)]
pub(super) struct FolderLink {
    /// The path the link holds, as written in it.
    pub(super) target: PathBuf,
    /// What the link leads to.
    pub(super) destination: LinkDestination,
}

/// What a link leads to, read through every link on the way.
#[derive(Clone, Copy, Debug)]
pub(super) enum LinkDestination {
    /// A folder, which Rojo builds into an instance as it does a folder of the output's own.
    Folder,
    /// Anything other than a folder.
    File,
    /// Nothing exists at the target.
    Nothing,
}

/// Everything under `directory`; nothing when the directory does not exist.
pub(super) fn read_folder_contents(
    directory: &Path,
) -> Result<FolderContents, OutputDirectoryError> {
    let mut contents = FolderContents {
        files: BTreeSet::new(),
        folders: BTreeSet::new(),
        links: BTreeMap::new(),
    };
    for entry in WalkDir::new(directory).follow_links(false).min_depth(1) {
        let entry = match read_walked_entry(entry, directory)? {
            WalkedEntry::Entry(entry) => entry,
            WalkedEntry::DirectoryMissing => return Ok(contents),
        };
        let path = entry.path();
        let relative_path = path
            .strip_prefix(directory)
            .map_err(|cause| OutputDirectoryError::OutsideScannedDirectory {
                path: path.to_path_buf(),
                directory: directory.to_path_buf(),
                cause,
            })?
            .to_path_buf();
        let file_type = entry.file_type();
        if file_type.is_symlink() {
            contents
                .links
                .insert(relative_path, read_folder_link(path)?);
        } else if file_type.is_dir() {
            contents.folders.insert(relative_path);
        } else {
            contents.files.insert(relative_path);
        }
    }
    Ok(contents)
}

/// Reads the link at `path` and what it leads to.
fn read_folder_link(path: &Path) -> Result<FolderLink, OutputDirectoryError> {
    let target = fs::read_link(path).map_err(|cause| OutputDirectoryError::ReadLink {
        path: path.to_path_buf(),
        cause,
    })?;
    let destination = match fs::metadata(path) {
        Ok(metadata) if metadata.is_dir() => LinkDestination::Folder,
        Ok(_) => LinkDestination::File,
        Err(cause) if cause.kind() == io::ErrorKind::NotFound => LinkDestination::Nothing,
        Err(cause) => {
            return Err(OutputDirectoryError::ReadLink {
                path: path.to_path_buf(),
                cause,
            });
        }
    };
    Ok(FolderLink {
        target,
        destination,
    })
}

/// Returns whether `path`'s extension is exactly `extension`. Case counts, as it does for Rojo
/// and TypeScript: neither reads `app.LUAU` as a module.
#[must_use]
pub(super) fn has_extension(path: &Path, extension: &str) -> bool {
    path.extension() == Some(OsStr::new(extension))
}

/// Returns whether `path`'s file name is a non-empty stem followed by exactly `suffix`.
#[must_use]
pub(super) fn has_name_suffix(path: &Path, suffix: &str) -> bool {
    let Some(file_name) = path.file_name().and_then(OsStr::to_str) else {
        return false;
    };
    match file_name.strip_suffix(suffix) {
        Some(stem) => !stem.is_empty(),
        None => false,
    }
}

/// Whether `path`'s file name ends with any of `endings`.
#[must_use]
pub(super) fn matches_any_ending(path: &Path, endings: &[FileNameEnding<'_>]) -> bool {
    endings.iter().any(|ending| has_ending(path, *ending))
}

/// Whether `path`'s file name ends with `ending`.
#[must_use]
pub(super) fn has_ending(path: &Path, ending: FileNameEnding<'_>) -> bool {
    match ending {
        FileNameEnding::Extension(extension) => has_extension(path, extension),
        FileNameEnding::NameSuffix(suffix) => has_name_suffix(path, suffix),
    }
}

/// `stem` with `ending` added, such as `app.luau` or `app.d.ts`.
#[must_use]
pub(super) fn file_name_with_ending(stem: &str, ending: FileNameEnding<'_>) -> String {
    let mut file_name = stem.to_owned();
    match ending {
        FileNameEnding::Extension(extension) => {
            file_name.push('.');
            file_name.push_str(extension);
        }
        FileNameEnding::NameSuffix(suffix) => file_name.push_str(suffix),
    }
    file_name
}

/// Reads `path` against `ending`, taking the ending off when the path has it.
#[must_use]
pub(super) fn read_ending(path: &Path, ending: FileNameEnding<'_>) -> EndingReading {
    if !has_ending(path, ending) {
        return EndingReading::EndsOtherwise;
    }
    let without_ending = match ending {
        FileNameEnding::Extension(_) => path.with_extension(""),
        FileNameEnding::NameSuffix(suffix) => {
            let file_name = path.file_name().and_then(OsStr::to_str);
            let stem = file_name.and_then(|name| {
                name.len()
                    .checked_sub(suffix.len())
                    .and_then(|end| name.get(..end))
            });
            match stem {
                Some(stem) => path.with_file_name(stem),
                None => return EndingReading::EndsOtherwise,
            }
        }
    };
    EndingReading::Ends { without_ending }
}

/// Creates parent directories and writes every `(relative_path, contents)` pair under `output_directory`.
pub(super) fn write_output_files<'a>(
    output_directory: &Path,
    files: impl IntoIterator<Item = (&'a Path, &'a [u8])>,
) -> Result<(), OutputDirectoryError> {
    fs::create_dir_all(output_directory).map_err(|cause| {
        OutputDirectoryError::CreateDirectory {
            path: output_directory.to_path_buf(),
            cause,
        }
    })?;
    for (relative_path, contents) in files {
        let destination = output_directory.join(relative_path);
        write_file_with_parents(&destination, contents)?;
    }
    Ok(())
}

/// Writes each `(relative_path, contents)` pair under `output_directory` only when the destination
/// is missing, not a regular file, or holds different bytes, returning all destination paths.
pub(super) fn write_changed_output_files<'a>(
    output_directory: &Path,
    files: impl IntoIterator<Item = (&'a Path, &'a [u8])>,
) -> Result<BTreeSet<PathBuf>, OutputDirectoryError> {
    fs::create_dir_all(output_directory).map_err(|cause| {
        OutputDirectoryError::CreateDirectory {
            path: output_directory.to_path_buf(),
            cause,
        }
    })?;
    let mut kept_paths = BTreeSet::new();
    for (relative_path, contents) in files {
        let destination = output_directory.join(relative_path);
        match inspect_existing_file(&destination, contents)? {
            ExistingFileState::Matches => {}
            ExistingFileState::NeedsWrite => {
                write_file_with_parents(&destination, contents)?;
            }
        }
        kept_paths.insert(destination);
    }
    Ok(kept_paths)
}

fn inspect_existing_file(
    path: &Path,
    expected_contents: &[u8],
) -> Result<ExistingFileState, OutputDirectoryError> {
    let metadata = match fs::symlink_metadata(path) {
        Ok(metadata) => metadata,
        Err(cause) if cause.kind() == io::ErrorKind::NotFound => {
            return Ok(ExistingFileState::NeedsWrite);
        }
        Err(cause) => {
            return Err(OutputDirectoryError::ReadFile {
                path: path.to_path_buf(),
                cause,
            });
        }
    };
    if !metadata.file_type().is_file() {
        return Ok(ExistingFileState::NeedsWrite);
    }
    let existing = fs::read(path).map_err(|cause| OutputDirectoryError::ReadFile {
        path: path.to_path_buf(),
        cause,
    })?;
    if existing == expected_contents {
        return Ok(ExistingFileState::Matches);
    }
    Ok(ExistingFileState::NeedsWrite)
}

fn write_file_with_parents(
    destination: &Path,
    contents: &[u8],
) -> Result<(), OutputDirectoryError> {
    if let Some(parent) = destination.parent() {
        fs::create_dir_all(parent).map_err(|cause| OutputDirectoryError::CreateDirectory {
            path: parent.to_path_buf(),
            cause,
        })?;
    }
    fs::write(destination, contents).map_err(|cause| OutputDirectoryError::WriteFile {
        path: destination.to_path_buf(),
        cause,
    })
}

/// Resolves `path` to its canonical form on disk.
pub(super) fn resolve_canonical_path(path: &Path) -> Result<PathBuf, OutputDirectoryError> {
    fs::canonicalize(path).map_err(|cause| OutputDirectoryError::ResolvePath {
        path: path.to_path_buf(),
        cause,
    })
}

/// Returns the canonical path of `candidate` when it exists and is a directory, or `None` when
/// absent or not a directory.
pub(super) fn find_existing_directory(
    candidate: &Path,
) -> Result<Option<PathBuf>, OutputDirectoryError> {
    match fs::metadata(candidate) {
        Ok(metadata) if metadata.is_dir() => Ok(Some(resolve_canonical_path(candidate)?)),
        Ok(_) => Ok(None),
        Err(cause) if cause.kind() == io::ErrorKind::NotFound => Ok(None),
        Err(cause) => Err(OutputDirectoryError::ReadDirectory {
            path: candidate.to_path_buf(),
            cause,
        }),
    }
}

/// `path` made absolute against the current folder, without reading the filesystem.
pub(super) fn to_absolute_path(path: &Path) -> Result<PathBuf, OutputDirectoryError> {
    std::path::absolute(path).map_err(|cause| OutputDirectoryError::ResolvePath {
        path: path.to_path_buf(),
        cause,
    })
}

/// A path that may not exist yet, resolved through the part of it that does.
pub(super) struct ExistingPrefix {
    /// The path's nearest existing ancestor, or the path itself when it exists, canonical.
    pub(super) existing_ancestor: PathBuf,
    /// The path, with its existing part canonical, and each `..` after it applied to the part
    /// before it, as it will resolve once the missing folders exist.
    pub(super) path: PathBuf,
}

/// Resolves an absolute path through its nearest existing ancestor. Each `..` in the missing
/// part drops the part before it: a missing folder, once created, is a folder and never a
/// link, so stepping out of it leads back where stepping in started.
///
/// # Errors
///
/// Returns [`OutputDirectoryError::ResolvePath`] when a part of the path cannot be read, or
/// when nothing along it exists, which for an absolute path means its root is unreadable.
pub(super) fn resolve_existing_prefix(path: &Path) -> Result<ExistingPrefix, OutputDirectoryError> {
    let mut cursor = path;
    let mut missing_components = Vec::new();
    loop {
        match fs::canonicalize(cursor) {
            Ok(existing_ancestor) => {
                let mut resolved = existing_ancestor.clone();
                for component in missing_components.into_iter().rev() {
                    match component {
                        Component::ParentDir => {
                            // At the filesystem root, `..` stays at the root, as the system
                            // resolves it.
                            resolved.pop();
                        }
                        Component::Normal(_)
                        | Component::CurDir
                        | Component::Prefix(_)
                        | Component::RootDir => resolved.push(component),
                    }
                }
                return Ok(ExistingPrefix {
                    existing_ancestor,
                    path: resolved,
                });
            }
            Err(cause) if cause.kind() == io::ErrorKind::NotFound => {
                let (Some(last_component), Some(parent)) =
                    (cursor.components().next_back(), cursor.parent())
                else {
                    return Err(OutputDirectoryError::ResolvePath {
                        path: cursor.to_path_buf(),
                        cause,
                    });
                };
                missing_components.push(last_component);
                cursor = parent;
            }
            Err(cause) => {
                return Err(OutputDirectoryError::ResolvePath {
                    path: cursor.to_path_buf(),
                    cause,
                });
            }
        }
    }
}

fn inspect_directory_occupancy(path: &Path) -> Result<DirectoryOccupancy, OutputDirectoryError> {
    let mut entries = fs::read_dir(path).map_err(|cause| OutputDirectoryError::ReadDirectory {
        path: path.to_path_buf(),
        cause,
    })?;
    match entries.next() {
        Some(Ok(_)) => Ok(DirectoryOccupancy::NonEmpty),
        Some(Err(cause)) => Err(OutputDirectoryError::ReadDirectory {
            path: path.to_path_buf(),
            cause,
        }),
        None => Ok(DirectoryOccupancy::Empty),
    }
}
