mod api_dump;
mod emit_gleam;
mod foundation;
mod gleam_names;
mod hierarchy;
mod render_types;

use std::{fs, path::Path};

use api_dump::ApiDump;
use emit_gleam::emit_gleam_package;
use hierarchy::build_api_model;

use super::{
    CliError,
    output_directory::{CleanPolicy, clean_files_with_extension, write_output_files},
};

pub(crate) use hierarchy::HierarchyError;

/// Parameters for generating `gleam_roblox` bindings from a Roblox API dump.
pub(super) struct GenerateRobloxRequest<'args> {
    /// Path to Roblox's `Full-API-Dump.json`.
    pub(super) dump_path: &'args Path,
    /// Output directory where `roblox/*.gleam` modules are written.
    pub(super) output_directory: &'args Path,
    /// Whether existing `.gleam` files under `<out>/roblox/` are cleaned first.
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

/// Reads a Roblox API dump, builds the phantom class hierarchy, and writes `.gleam` modules.
pub(super) fn generate_roblox(
    request: &GenerateRobloxRequest<'_>,
) -> Result<GenerateRobloxSummary, CliError> {
    let raw_json =
        fs::read_to_string(request.dump_path).map_err(|cause| CliError::ReadApiDump {
            path: request.dump_path.to_path_buf(),
            cause,
        })?;
    let dump: ApiDump =
        serde_json::from_str(&raw_json).map_err(|cause| CliError::ParseApiDump {
            path: request.dump_path.to_path_buf(),
            cause,
        })?;
    let model = build_api_model(&dump).map_err(|cause| CliError::InvalidApiDump {
        path: request.dump_path.to_path_buf(),
        cause,
    })?;
    let package =
        emit_gleam_package(&model).map_err(|collision| CliError::GenerateRobloxCollision {
            relative_path: collision.relative_path,
            existing: collision.existing,
            incoming: collision.incoming,
        })?;

    match request.clean_policy {
        CleanPolicy::PreserveExisting => {}
        CleanPolicy::Clean => {
            clean_files_with_extension(&request.output_directory.join("roblox"), "gleam")?;
        }
    }

    write_output_files(
        request.output_directory,
        package
            .files
            .iter()
            .map(|(path, contents)| (path.as_path(), contents.as_bytes())),
    )?;

    Ok(GenerateRobloxSummary {
        total_modules: package.files.len(),
        classes: package.class_module_count,
        enums: package.enum_module_count,
    })
}
