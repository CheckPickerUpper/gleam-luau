use std::{io, path::PathBuf};

use gleam_core::requirement::Requirement;

use crate::CompileModuleError;

/// Why a resolved Gleam project could not be compiled to Luau.
#[derive(Debug, thiserror::Error)]
pub enum CompileProjectError {
    /// A module failed Gleam checking or Luau emission.
    #[error(transparent)]
    Module(#[from] CompileModuleError),
    /// A project or local package path could not be resolved.
    #[error("could not resolve {path:?}: {cause}")]
    ResolvePath {
        /// The path as given to the compiler.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// A path could not be passed to the Gleam compiler as UTF-8.
    #[error("Gleam requires a UTF-8 path: {path:?}")]
    NonUtf8Path {
        /// The path returned by the filesystem.
        path: PathBuf,
    },
    /// A config, manifest or source file could not be read.
    #[error("could not read {path:?}: {cause}")]
    ReadFile {
        /// The file that could not be read.
        path: PathBuf,
        /// The filesystem error.
        #[source]
        cause: io::Error,
    },
    /// A source directory could not be scanned.
    #[error("could not scan Gleam sources under {directory:?}: {cause}")]
    WalkSources {
        /// The package's source directory.
        directory: PathBuf,
        /// The specific entry and filesystem error reported by the walker.
        #[source]
        cause: walkdir::Error,
    },
    /// The dependency manifest could not be parsed.
    #[error("could not parse {path:?}: {cause}")]
    ParseManifest {
        /// Path to the parsed `manifest.toml`.
        path: PathBuf,
        /// The TOML error, including its location if available.
        #[source]
        cause: Box<toml::de::Error>,
    },
    /// A package in the production dependency graph has no manifest entry.
    #[error("dependency {package:?} has no entry in {manifest:?}; run `gleam deps download`")]
    UnresolvedPackage {
        /// Path to the dependency manifest.
        manifest: PathBuf,
        /// Name of the unresolved package.
        package: String,
    },
    /// A production dependency requirement changed after the manifest was written.
    #[error(
        "dependency {package:?} has requirement {requested:?} in {config:?} and {recorded:?} in {manifest:?}; run `gleam deps download`"
    )]
    ManifestRequirementChanged {
        /// Path to the project configuration.
        config: PathBuf,
        /// Path to the dependency manifest.
        manifest: PathBuf,
        /// Name of the dependency whose requirement changed.
        package: String,
        /// The project's current requirement.
        requested: Box<Requirement>,
        /// The requirement recorded when Gleam resolved the dependencies, if present.
        recorded: Option<Box<Requirement>>,
    },
    /// A package on disk differs from the package selected in the manifest.
    #[error(
        "{config:?} identifies {found_name} {found_version}, but {manifest:?} selected {expected_name} {expected_version}"
    )]
    PackageMismatch {
        /// Path to the installed package's configuration.
        config: PathBuf,
        /// Path to the dependency manifest.
        manifest: PathBuf,
        /// Package name in the manifest.
        expected_name: Box<str>,
        /// Package version in the manifest.
        expected_version: Box<str>,
        /// Package name in the installed configuration.
        found_name: Box<str>,
        /// Package version in the installed configuration.
        found_version: Box<str>,
    },
    /// The emitted Luau requires a module unavailable as checked Gleam source.
    #[error("{importer} requires {dependency}, which has no checked Gleam source")]
    RequiredModuleSourceMissing {
        /// The Gleam module making the runtime reference.
        importer: String,
        /// The referenced Gleam module.
        dependency: String,
    },
    /// The emitted Luau requires a function absent from its checked module.
    #[error("{importer} requires {module}.{function}, which has no checked Gleam definition")]
    RequiredFunctionSourceMissing {
        /// The Gleam module making the runtime reference.
        importer: String,
        /// The checked module that should define the function.
        module: String,
        /// The referenced Gleam function.
        function: String,
    },
    /// The emitted Luau requires a constant absent from its checked module.
    #[error("{importer} requires {module}.{constant}, which has no checked Gleam definition")]
    RequiredConstantSourceMissing {
        /// The Gleam module making the runtime reference.
        importer: String,
        /// The checked module that should define the constant.
        module: String,
        /// The referenced Gleam constant.
        constant: String,
    },
    /// A compiled Gleam module collides with a bundled runtime module name.
    #[error("module `{module_name}` collides with a bundled runtime module name")]
    ReservedRuntimeModuleName {
        /// The colliding module name.
        module_name: String,
    },
}

impl From<gleam_core::Error> for CompileProjectError {
    fn from(error: gleam_core::Error) -> Self {
        Self::Module(error.into())
    }
}
