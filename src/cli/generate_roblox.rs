use std::{
    fs, io,
    path::{Path, PathBuf},
};

use gleam_luau::{GenerateRobloxError, generate_roblox_bindings};

use super::output_directory::{
    CleanPolicy, OutputDirectoryError, remove_stale_files_with_extension,
    write_changed_output_files,
};

/// Why `gleam-luau generate-roblox` could not complete.
#[derive(Debug, thiserror::Error)]
pub(crate) enum GenerateRobloxCommandError {
    /// A Roblox API dump file could not be read.
    #[error("could not read Roblox API dump {path:?}: {cause}")]
    ReadApiDump {
        /// Path to the Roblox API dump file.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// Generating `gleam_roblox` bindings from the Roblox API dump failed.
    #[error("Roblox API dump {path:?}: {cause}")]
    Generate {
        /// Path to the Roblox API dump file.
        path: PathBuf,
        /// The binding generation failure.
        #[source]
        cause: Box<GenerateRobloxError>,
    },
    /// Cleaning or writing generated files in the output directory failed.
    #[error(transparent)]
    OutputDirectory(#[from] OutputDirectoryError),
}

/// Parameters for generating `gleam_roblox` bindings from a Roblox API dump.
pub(super) struct GenerateRobloxRequest<'args> {
    /// Path to Roblox's `Full-API-Dump.json`.
    pub(super) dump_path: &'args Path,
    /// Output directory where `roblox/*.gleam` modules are written.
    pub(super) output_directory: &'args Path,
    /// Whether stale `.gleam` files under `<out>/roblox/` are removed after writing.
    pub(super) clean_policy: CleanPolicy,
}

/// Counts of Gleam modules generated from a Roblox API dump.
#[must_use]
pub(super) struct GenerateRobloxSummary {
    /// Total number of `.gleam` files written, including foundation, class, and enum modules.
    pub(super) total_modules: usize,
    /// Number of generated Roblox class modules.
    pub(super) classes: usize,
    /// Number of generated Roblox enum modules.
    pub(super) enums: usize,
}

/// Reads a Roblox API dump, generates `gleam_roblox` bindings, and writes `.gleam` modules.
pub(super) fn generate_roblox(
    request: &GenerateRobloxRequest<'_>,
) -> Result<GenerateRobloxSummary, GenerateRobloxCommandError> {
    let raw_json = fs::read_to_string(request.dump_path).map_err(|cause| {
        GenerateRobloxCommandError::ReadApiDump {
            path: request.dump_path.to_path_buf(),
            cause,
        }
    })?;
    let package = generate_roblox_bindings(&raw_json).map_err(|cause| {
        GenerateRobloxCommandError::Generate {
            path: request.dump_path.to_path_buf(),
            cause: Box::new(cause),
        }
    })?;

    let kept_paths = write_changed_output_files(
        request.output_directory,
        package
            .files
            .iter()
            .map(|(path, contents)| (path.as_std_path(), contents.as_bytes())),
    )?;

    match request.clean_policy {
        CleanPolicy::PreserveExisting => {}
        CleanPolicy::Clean => {
            remove_stale_files_with_extension(
                &request.output_directory.join("roblox"),
                "gleam",
                &kept_paths,
            )?;
        }
    }

    Ok(GenerateRobloxSummary {
        total_modules: package.files.len(),
        classes: package.class_count,
        enums: package.enum_count,
    })
}
