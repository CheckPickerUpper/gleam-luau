use std::{ffi::OsStr, fs, io, path::Path};

use walkdir::WalkDir;

use super::CliError;

/// Whether existing generated files in the output directory are removed before writing.
#[derive(Clone, Copy, Debug)]
pub(super) enum CleanPolicy {
    /// Leave existing files in the output directory untouched unless overwritten.
    PreserveExisting,
    /// Remove existing matching generated files (and empty subdirectories) before writing.
    Clean,
}

/// Pattern identifying generated files eligible for removal during `--clean`.
#[derive(Clone, Copy, Debug)]
pub(super) enum CleanFileMatcher<'pattern> {
    /// Matches files whose extension equals this value (ASCII case-insensitively).
    Extension(&'pattern str),
    /// Matches files whose file name ends with this suffix after a non-empty stem
    /// (ASCII case-insensitively), such as `".d.ts"`.
    NameSuffix(&'pattern str),
}

enum DirectoryOccupancy {
    Empty,
    NonEmpty,
}

/// Removes files matching `extension` under `directory` and prunes newly empty subdirectories.
pub(super) fn clean_files_with_extension(
    directory: &Path,
    extension: &str,
) -> Result<(), CliError> {
    clean_files_matching(directory, &[CleanFileMatcher::Extension(extension)])
}

/// Removes files matching any matcher in `matchers` under `directory` and prunes newly empty
/// subdirectories.
pub(super) fn clean_files_matching(
    directory: &Path,
    matchers: &[CleanFileMatcher<'_>],
) -> Result<(), CliError> {
    let entries = WalkDir::new(directory)
        .follow_links(false)
        .contents_first(true);
    for entry in entries {
        let entry = match entry {
            Ok(entry) => entry,
            Err(cause)
                if cause.depth() == 0
                    && cause
                        .io_error()
                        .is_some_and(|error| error.kind() == io::ErrorKind::NotFound) =>
            {
                return Ok(());
            }
            Err(cause) => {
                return Err(CliError::WalkDirectory {
                    directory: directory.to_path_buf(),
                    cause,
                });
            }
        };
        let path = entry.path();
        if entry.file_type().is_file() && matches_any_clean_matcher(path, matchers) {
            fs::remove_file(path).map_err(|cause| CliError::RemoveFile {
                path: path.to_path_buf(),
                cause,
            })?;
        } else if entry.depth() > 0 && entry.file_type().is_dir() {
            match inspect_directory_occupancy(path)? {
                DirectoryOccupancy::Empty => {
                    fs::remove_dir(path).map_err(|cause| CliError::RemoveDirectory {
                        path: path.to_path_buf(),
                        cause,
                    })?;
                }
                DirectoryOccupancy::NonEmpty => {}
            }
        }
    }
    Ok(())
}

/// Returns whether `path` ends with an ASCII case-insensitive match for `extension`.
#[must_use]
pub(super) fn has_extension(path: &Path, extension: &str) -> bool {
    path.extension()
        .and_then(OsStr::to_str)
        .is_some_and(|candidate| candidate.eq_ignore_ascii_case(extension))
}

/// Returns whether `path`'s file name ends with an ASCII case-insensitive match for `suffix`
/// following a non-empty leading stem.
#[must_use]
pub(super) fn has_name_suffix(path: &Path, suffix: &str) -> bool {
    let Some(file_name) = path.file_name().and_then(OsStr::to_str) else {
        return false;
    };
    let Some(prefix_len) = file_name.len().checked_sub(suffix.len()) else {
        return false;
    };
    if prefix_len == 0 {
        return false;
    }
    file_name
        .get(prefix_len..)
        .is_some_and(|tail| tail.eq_ignore_ascii_case(suffix))
}

fn matches_any_clean_matcher(path: &Path, matchers: &[CleanFileMatcher<'_>]) -> bool {
    matchers
        .iter()
        .any(|matcher| matches_clean_matcher(path, *matcher))
}

fn matches_clean_matcher(path: &Path, matcher: CleanFileMatcher<'_>) -> bool {
    match matcher {
        CleanFileMatcher::Extension(extension) => has_extension(path, extension),
        CleanFileMatcher::NameSuffix(suffix) => has_name_suffix(path, suffix),
    }
}

/// Creates parent directories and writes every `(relative_path, contents)` pair under `output_directory`.
pub(super) fn write_output_files<'a>(
    output_directory: &Path,
    files: impl IntoIterator<Item = (&'a Path, &'a [u8])>,
) -> Result<(), CliError> {
    fs::create_dir_all(output_directory).map_err(|cause| CliError::CreateDirectory {
        path: output_directory.to_path_buf(),
        cause,
    })?;
    for (relative_path, contents) in files {
        let destination = output_directory.join(relative_path);
        if let Some(parent) = destination.parent() {
            fs::create_dir_all(parent).map_err(|cause| CliError::CreateDirectory {
                path: parent.to_path_buf(),
                cause,
            })?;
        }
        fs::write(&destination, contents).map_err(|cause| CliError::WriteFile {
            path: destination,
            cause,
        })?;
    }
    Ok(())
}

fn inspect_directory_occupancy(path: &Path) -> Result<DirectoryOccupancy, CliError> {
    let mut entries = fs::read_dir(path).map_err(|cause| CliError::ReadDirectory {
        path: path.to_path_buf(),
        cause,
    })?;
    match entries.next() {
        Some(Ok(_)) => Ok(DirectoryOccupancy::NonEmpty),
        Some(Err(cause)) => Err(CliError::ReadDirectory {
            path: path.to_path_buf(),
            cause,
        }),
        None => Ok(DirectoryOccupancy::Empty),
    }
}
