mod api_dump;
mod api_model;
mod emit_gleam;
mod foundation;
mod gleam_names;
mod hierarchy;
mod render_types;
mod resolve_model;

use std::collections::BTreeMap;

use camino::Utf8PathBuf;

pub(crate) use foundation::{CLASS_TOKEN_NAME_LABEL, FoundationPreludeType, TYPES_MODULE_PATH};

/// Generated Gleam files and summary counts for a Roblox API package.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct GeneratedRobloxPackage {
    /// Relative Gleam output paths mapped to their generated source text.
    pub files: BTreeMap<Utf8PathBuf, String>,
    /// Number of Roblox `Instance` classes emitted in the package.
    pub class_count: usize,
    /// Number of Roblox `Enum` modules emitted in the package.
    pub enum_count: usize,
}

/// Failure returned when generating `gleam_roblox` bindings from a Roblox API dump.
#[derive(Debug, thiserror::Error)]
pub enum GenerateRobloxError {
    /// The Roblox API dump JSON could not be parsed.
    #[error("could not parse Roblox API dump JSON: {cause}")]
    ParseApiDump {
        /// The JSON deserialization error.
        #[source]
        cause: serde_json::Error,
    },
    /// The API dump did not declare Roblox's root `Instance` class.
    #[error("API dump does not contain the root `Instance` class ({class_count} classes)")]
    MissingInstanceClass {
        /// Number of classes present in the parsed API dump.
        class_count: usize,
    },
    /// A class superclass chain formed a cycle.
    #[error("superclass cycle detected while resolving `{class_name}`")]
    CyclicSuperclass {
        /// The class where the cycle was encountered.
        class_name: String,
    },
    /// Two generated modules resolved to the same output path.
    #[error("duplicate generated output path `{path}`: {incoming} conflicts with {existing}")]
    FileCollision {
        /// Colliding relative output path.
        path: Utf8PathBuf,
        /// Origin label that already claimed the path.
        existing: String,
        /// Origin label that attempted to claim the same path.
        incoming: String,
    },
    /// A generated Gleam module could not be formatted cleanly.
    #[error("could not format generated module `{path}`: {cause}")]
    FormatGeneratedModule {
        /// Relative path of the generated module.
        path: Utf8PathBuf,
        /// The Gleam formatter error.
        #[source]
        cause: Box<gleam_core::Error>,
    },
}

impl From<hierarchy::HierarchyError> for GenerateRobloxError {
    fn from(error: hierarchy::HierarchyError) -> Self {
        match error {
            hierarchy::HierarchyError::MissingInstanceClass { class_count } => {
                Self::MissingInstanceClass { class_count }
            }
            hierarchy::HierarchyError::CyclicSuperclass { class_name } => {
                Self::CyclicSuperclass { class_name }
            }
        }
    }
}

/// Generates the `gleam_roblox` Gleam source package from Roblox `Full-API-Dump.json` text.
///
/// # Errors
///
/// Returns [`GenerateRobloxError::ParseApiDump`] if `dump_json` is not valid Roblox API dump JSON,
/// [`GenerateRobloxError::MissingInstanceClass`] if the dump lacks the root `Instance` class,
/// [`GenerateRobloxError::CyclicSuperclass`] if a class superclass chain forms a cycle,
/// [`GenerateRobloxError::FileCollision`] if two generated modules map to the same output path, or
/// [`GenerateRobloxError::FormatGeneratedModule`] if a generated Gleam module cannot be formatted.
pub fn generate_roblox_bindings(
    dump_json: &str,
) -> Result<GeneratedRobloxPackage, GenerateRobloxError> {
    let dump: api_dump::ApiDump = serde_json::from_str(dump_json)
        .map_err(|cause| GenerateRobloxError::ParseApiDump { cause })?;
    let model = resolve_model::build_api_model(&dump)?;
    emit_gleam::emit_gleam_package(&model)
}
