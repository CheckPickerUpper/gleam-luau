use gleam_core::{Error as GleamError, Warning};
use gleam_luau::{CompileModuleError, CompileProjectError};

/// Singular and plural nouns used when formatting item counts.
pub(super) struct CountLabel {
    /// Noun form used when the count is `1`.
    pub(super) singular: &'static str,
    /// Noun form used for counts other than `1`.
    pub(super) plural: &'static str,
}

/// Formats `count` with the singular or plural noun from `label`.
#[must_use]
pub(super) fn format_count(count: usize, label: &CountLabel) -> String {
    if count == 1 {
        return format!("{count} {}", label.singular);
    }
    format!("{count} {}", label.plural)
}

enum CompileErrorPresentation<'error> {
    GleamDiagnostic(&'error GleamError),
    Message(&'error CompileProjectError),
}

#[must_use]
fn classify_compile_error(error: &CompileProjectError) -> CompileErrorPresentation<'_> {
    match error {
        CompileProjectError::Module(CompileModuleError::Gleam { diagnostic }) => {
            CompileErrorPresentation::GleamDiagnostic(diagnostic)
        }
        CompileProjectError::Module(
            CompileModuleError::SourceModuleNotLoaded { .. }
            | CompileModuleError::Luau { .. }
            | CompileModuleError::ReservedRuntimeModuleName { .. }
            | CompileModuleError::ModuleNamedFolderFile { .. },
        )
        | CompileProjectError::ResolvePath { .. }
        | CompileProjectError::NonUtf8Path { .. }
        | CompileProjectError::ReadFile { .. }
        | CompileProjectError::WalkSources { .. }
        | CompileProjectError::ParseManifest { .. }
        | CompileProjectError::UnresolvedPackage { .. }
        | CompileProjectError::ManifestRequirementChanged { .. }
        | CompileProjectError::PackageMismatch { .. }
        | CompileProjectError::RequiredModuleSourceMissing { .. }
        | CompileProjectError::RequiredFunctionSourceMissing { .. }
        | CompileProjectError::RequiredConstantSourceMissing { .. } => {
            CompileErrorPresentation::Message(error)
        }
    }
}

/// Formats a Gleam project compilation error, preserving Gleam's pretty diagnostic rendering.
#[must_use]
pub(super) fn format_compile_error(error: &CompileProjectError) -> String {
    match classify_compile_error(error) {
        CompileErrorPresentation::GleamDiagnostic(diagnostic) => {
            diagnostic.pretty_string().trim_end().to_owned()
        }
        CompileErrorPresentation::Message(other) => other.to_string(),
    }
}

/// Prints a formatted Gleam project compilation error to standard error.
pub(super) fn report_compile_error(compile_error: &CompileProjectError) {
    match classify_compile_error(compile_error) {
        CompileErrorPresentation::GleamDiagnostic(diagnostic) => {
            eprintln!("{}", diagnostic.pretty_string().trim_end());
        }
        CompileErrorPresentation::Message(other) => {
            eprintln!("error: {other}");
        }
    }
}

/// Prints Gleam compiler warnings to standard error.
pub(super) fn print_warnings(warnings: &[Warning]) {
    for warning in warnings {
        let diagnostic = warning.to_diagnostic();
        match &diagnostic.location {
            Some(location) => eprintln!("warning: {} ({})", diagnostic.title, location.path),
            None => eprintln!("warning: {}", diagnostic.title),
        }
    }
}
