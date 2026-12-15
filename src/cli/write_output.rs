use std::{
    collections::{BTreeMap, BTreeSet, btree_map::Entry},
    fs, io,
    path::{Path, PathBuf},
};

use gleam_core::Warning;
use gleam_luau::{LuauRequireStyle, compile_project_details_with_require_style};
use walkdir::WalkDir;

use super::{
    CliError, OutputOrigin,
    output_directory::{
        CleanFileMatcher, CleanPolicy, clean_files_matching, has_extension, write_output_files,
    },
};

/// Parameters for compiling a Gleam project and writing its Luau output.
pub(super) struct BuildRequest<'args> {
    /// Path to the Gleam project directory containing `gleam.toml`.
    pub(super) project_root: &'args Path,
    /// Directory where compiled modules and runtime files are written.
    pub(super) output_directory: &'args Path,
    /// Luau `require(...)` style used for generated modules.
    pub(super) require_style: LuauRequireStyle,
    /// Additional directories of native `.luau` runtime files to copy into the output.
    pub(super) runtime_directories: &'args [PathBuf],
    /// Whether existing `.luau` and `.d.ts` files in the output directory are cleaned first.
    pub(super) clean_policy: CleanPolicy,
}

/// Counts of files written by a completed build.
#[must_use]
pub(super) struct BuildSummary {
    /// Number of compiled Gleam modules written.
    pub(super) compiled_modules: usize,
    /// Number of TypeScript `.d.ts` declaration files written.
    pub(super) declarations: usize,
    /// Number of native `.luau` runtime files copied alongside compiled output.
    pub(super) runtime_files: usize,
}

/// Inputs for staging compiled modules, declarations, and runtime files into a directory.
pub(super) struct StageOutputRequest<'args> {
    /// Compiled Luau modules keyed by Gleam module name.
    pub(super) modules: &'args BTreeMap<String, String>,
    /// Emitted TypeScript `.d.ts` declarations keyed by Gleam module name.
    pub(super) dts_modules: &'args BTreeMap<String, String>,
    /// Canonical package root directories for discovering native runtime folders.
    pub(super) package_roots: &'args [PathBuf],
    /// Relative native Luau module paths referenced by compiled externals.
    pub(super) external_luau_modules: &'args BTreeSet<String>,
    /// Additional directories of native `.luau` runtime files to copy into the output.
    pub(super) runtime_directories: &'args [PathBuf],
    /// Directory where staged files are written.
    pub(super) output_directory: &'args Path,
    /// Whether existing generated files in the output directory are cleaned first.
    pub(super) clean_policy: CleanPolicy,
}

struct StagedFile {
    origin: OutputOrigin,
    contents: Vec<u8>,
}

#[derive(Clone, Copy)]
struct LuauModuleSource<'text> {
    module_name: &'text str,
    source: &'text str,
}

#[derive(Clone, Copy)]
enum CommentScanState {
    Normal,
    SawDash,
    InQuote { delimiter: char },
    InQuoteEscape { delimiter: char },
}

/// Compiles the project, gathers required native runtime files, and writes all outputs.
pub(super) fn build_and_write(request: &BuildRequest<'_>) -> Result<BuildSummary, CliError> {
    let compilation =
        compile_project_details_with_require_style(request.project_root, request.require_style);
    print_warnings(&compilation.warnings);
    let compiled = compilation.output.map_err(Box::new)?;

    let stage_request = StageOutputRequest {
        modules: &compiled.modules,
        dts_modules: &compiled.dts_modules,
        package_roots: &compiled.package_roots,
        external_luau_modules: &compiled.external_luau_modules,
        runtime_directories: request.runtime_directories,
        output_directory: request.output_directory,
        clean_policy: request.clean_policy,
    };
    let staged_files = stage_output_files(&stage_request)?;
    let summary = summarize_staged_files(&staged_files);
    clean_and_write_staged_files(
        stage_request.output_directory,
        stage_request.clean_policy,
        &staged_files,
    )?;
    Ok(summary)
}

/// Stages compiled modules and required native runtime files and writes them to disk.
pub(super) fn write_staged_output(request: &StageOutputRequest<'_>) -> Result<(), CliError> {
    let staged_files = stage_output_files(request)?;
    clean_and_write_staged_files(
        request.output_directory,
        request.clean_policy,
        &staged_files,
    )
}

fn stage_output_files(
    request: &StageOutputRequest<'_>,
) -> Result<BTreeMap<PathBuf, StagedFile>, CliError> {
    let mut staged_files = BTreeMap::new();
    for (module_name, source) in request.modules {
        let relative_path = module_relative_path(module_name);
        stage_file(
            &mut staged_files,
            relative_path,
            StagedFile {
                origin: OutputOrigin::CompiledModule {
                    module_name: module_name.clone(),
                },
                contents: source.as_bytes().to_vec(),
            },
        )?;
    }
    for (module_name, dts_source) in request.dts_modules {
        let relative_path = module_relative_path_with_suffix(module_name, ".d.ts");
        stage_file(
            &mut staged_files,
            relative_path,
            StagedFile {
                origin: OutputOrigin::CompiledDeclaration {
                    module_name: module_name.clone(),
                },
                contents: dts_source.as_bytes().to_vec(),
            },
        )?;
    }

    let explicit_roots =
        stage_explicit_runtime_directories(request.runtime_directories, &mut staged_files)?;
    let discovered_roots = discover_runtime_roots(request.package_roots, &explicit_roots)?;
    stage_referenced_runtime_files(
        request.modules,
        request.external_luau_modules,
        &discovered_roots,
        &mut staged_files,
    )?;
    Ok(staged_files)
}

fn summarize_staged_files(staged_files: &BTreeMap<PathBuf, StagedFile>) -> BuildSummary {
    let mut compiled_modules = 0;
    let mut declarations = 0;
    let mut runtime_files = 0;
    for staged in staged_files.values() {
        match staged.origin {
            OutputOrigin::CompiledModule { .. } => compiled_modules += 1,
            OutputOrigin::CompiledDeclaration { .. } => declarations += 1,
            OutputOrigin::RuntimeFile { .. } => runtime_files += 1,
        }
    }
    BuildSummary {
        compiled_modules,
        declarations,
        runtime_files,
    }
}

fn clean_and_write_staged_files(
    output_directory: &Path,
    clean_policy: CleanPolicy,
    staged_files: &BTreeMap<PathBuf, StagedFile>,
) -> Result<(), CliError> {
    match clean_policy {
        CleanPolicy::PreserveExisting => {}
        CleanPolicy::Clean => clean_files_matching(
            output_directory,
            &[
                CleanFileMatcher::Extension("luau"),
                CleanFileMatcher::NameSuffix(".d.ts"),
            ],
        )?,
    }
    write_output_files(
        output_directory,
        staged_files
            .iter()
            .map(|(path, staged)| (path.as_path(), staged.contents.as_slice())),
    )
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

fn stage_file(
    staged_files: &mut BTreeMap<PathBuf, StagedFile>,
    relative_path: PathBuf,
    staged: StagedFile,
) -> Result<(), CliError> {
    match staged_files.entry(relative_path) {
        Entry::Vacant(slot) => {
            slot.insert(staged);
            Ok(())
        }
        Entry::Occupied(existing) => Err(CliError::OutputPathCollision {
            relative_path: existing.key().clone(),
            existing: existing.get().origin.clone(),
            incoming: staged.origin,
        }),
    }
}

/// Verifies that `directory` exists and is a directory, returning its canonical path.
pub(super) fn validate_runtime_directory(directory: &Path) -> Result<PathBuf, CliError> {
    let metadata = fs::metadata(directory).map_err(|cause| CliError::ReadDirectory {
        path: directory.to_path_buf(),
        cause,
    })?;
    if !metadata.is_dir() {
        return Err(CliError::RuntimePathNotDirectory {
            path: directory.to_path_buf(),
        });
    }
    resolve_canonical_path(directory)
}

fn stage_explicit_runtime_directories(
    runtime_directories: &[PathBuf],
    staged_files: &mut BTreeMap<PathBuf, StagedFile>,
) -> Result<BTreeSet<PathBuf>, CliError> {
    let mut explicit_roots = BTreeSet::new();
    for directory in runtime_directories {
        let canonical_root = validate_runtime_directory(directory)?;
        if !explicit_roots.insert(canonical_root.clone()) {
            continue;
        }
        stage_runtime_directory(&canonical_root, staged_files)?;
    }
    Ok(explicit_roots)
}

fn stage_runtime_directory(
    canonical_root: &Path,
    staged_files: &mut BTreeMap<PathBuf, StagedFile>,
) -> Result<(), CliError> {
    for entry in WalkDir::new(canonical_root)
        .follow_links(true)
        .sort_by_file_name()
    {
        let entry = entry.map_err(|cause| CliError::WalkDirectory {
            directory: canonical_root.to_path_buf(),
            cause,
        })?;
        let path = entry.path();
        if !entry.file_type().is_file() || !has_extension(path, "luau") {
            continue;
        }
        let relative_path = path
            .strip_prefix(canonical_root)
            .map_err(|cause| CliError::StripRuntimePrefix {
                path: path.to_path_buf(),
                root: canonical_root.to_path_buf(),
                cause,
            })?
            .to_path_buf();
        let contents = fs::read(path).map_err(|cause| CliError::ReadFile {
            path: path.to_path_buf(),
            cause,
        })?;
        stage_file(
            staged_files,
            relative_path,
            StagedFile {
                origin: OutputOrigin::RuntimeFile {
                    source_path: path.to_path_buf(),
                },
                contents,
            },
        )?;
    }
    Ok(())
}

fn discover_runtime_roots(
    package_roots: &[PathBuf],
    explicit_roots: &BTreeSet<PathBuf>,
) -> Result<BTreeSet<PathBuf>, CliError> {
    let mut visited_packages = BTreeSet::new();
    let mut discovered_roots = BTreeSet::new();

    for package_root in package_roots {
        let canonical_package = resolve_canonical_path(package_root)?;
        if !visited_packages.insert(canonical_package.clone()) {
            continue;
        }
        if let Some(root) = find_existing_directory(&canonical_package.join("runtime"))?
            && !explicit_roots.contains(&root)
        {
            discovered_roots.insert(root);
        }
        if let Some(packages_directory) = canonical_package.parent()
            && packages_directory
                .file_name()
                .is_some_and(|name| name == "packages")
            && let Some(workspace_root) = packages_directory.parent()
            && let Some(root) = find_existing_directory(&workspace_root.join("runtime"))?
            && !explicit_roots.contains(&root)
        {
            discovered_roots.insert(root);
        }
    }
    Ok(discovered_roots)
}

fn stage_referenced_runtime_files(
    compiled_modules: &BTreeMap<String, String>,
    external_luau_modules: &BTreeSet<String>,
    discovered_roots: &BTreeSet<PathBuf>,
    staged_files: &mut BTreeMap<PathBuf, StagedFile>,
) -> Result<(), CliError> {
    if discovered_roots.is_empty() {
        return Ok(());
    }

    let mut scanned_modules: BTreeSet<String> = compiled_modules.keys().cloned().collect();
    let mut pending_modules: BTreeSet<String> = external_luau_modules.clone();

    while let Some(target_module) = pending_modules.pop_first() {
        if !scanned_modules.insert(target_module.clone()) {
            continue;
        }
        let relative_path = module_relative_path(&target_module);
        if let Some(existing) = staged_files.get(&relative_path) {
            let source_path = match &existing.origin {
                OutputOrigin::RuntimeFile { source_path } => source_path.as_path(),
                OutputOrigin::CompiledModule { .. } | OutputOrigin::CompiledDeclaration { .. } => {
                    continue;
                }
            };
            let source = decode_runtime_source(source_path, &existing.contents)?;
            collect_native_luau_requires(
                LuauModuleSource {
                    module_name: &target_module,
                    source,
                },
                &mut pending_modules,
            );
            continue;
        }
        if let Some((source_path, contents)) =
            find_unique_runtime_file(discovered_roots, &relative_path)?
        {
            let source = decode_runtime_source(&source_path, &contents)?;
            collect_native_luau_requires(
                LuauModuleSource {
                    module_name: &target_module,
                    source,
                },
                &mut pending_modules,
            );
            stage_file(
                staged_files,
                relative_path,
                StagedFile {
                    origin: OutputOrigin::RuntimeFile { source_path },
                    contents,
                },
            )?;
        }
    }
    Ok(())
}

fn decode_runtime_source<'bytes>(
    path: &Path,
    bytes: &'bytes [u8],
) -> Result<&'bytes str, CliError> {
    std::str::from_utf8(bytes).map_err(|cause| CliError::InvalidUtf8RuntimeFile {
        path: path.to_path_buf(),
        cause,
    })
}

fn find_unique_runtime_file(
    roots: &BTreeSet<PathBuf>,
    relative_path: &Path,
) -> Result<Option<(PathBuf, Vec<u8>)>, CliError> {
    let mut found: Option<(PathBuf, Vec<u8>)> = None;
    for root in roots {
        let candidate_path = root.join(relative_path);
        let Some(contents) = read_optional_file_bytes(&candidate_path)? else {
            continue;
        };
        if let Some((existing_path, _)) = found {
            return Err(CliError::OutputPathCollision {
                relative_path: relative_path.to_path_buf(),
                existing: OutputOrigin::RuntimeFile {
                    source_path: existing_path,
                },
                incoming: OutputOrigin::RuntimeFile {
                    source_path: candidate_path,
                },
            });
        }
        found = Some((candidate_path, contents));
    }
    Ok(found)
}

fn collect_native_luau_requires(module: LuauModuleSource<'_>, referenced: &mut BTreeSet<String>) {
    let importer_directory = importer_directory_segments(module.module_name);
    let stripped = strip_luau_line_comments(module.source);
    let mut remaining = stripped.as_str();
    while let Some((before, after_prefix)) = remaining.split_once("require(") {
        remaining = after_prefix;
        if before
            .chars()
            .next_back()
            .is_some_and(|ch| ch.is_ascii_alphanumeric() || ch == '_' || ch == '.' || ch == ':')
        {
            continue;
        }
        if let Some(target_module) = parse_require_argument(&importer_directory, after_prefix) {
            referenced.insert(target_module);
        }
    }
}

#[must_use]
fn strip_luau_line_comments(source: &str) -> String {
    source
        .lines()
        .map(strip_line_comment)
        .collect::<Vec<_>>()
        .join("\n")
}

#[must_use]
fn strip_line_comment(line: &str) -> String {
    let mut output = String::with_capacity(line.len());
    let mut state = CommentScanState::Normal;
    for ch in line.chars() {
        match state {
            CommentScanState::Normal => match ch {
                '-' => state = CommentScanState::SawDash,
                '"' | '\'' => {
                    output.push(ch);
                    state = CommentScanState::InQuote { delimiter: ch };
                }
                other => output.push(other),
            },
            CommentScanState::SawDash => match ch {
                '-' => return output,
                '"' | '\'' => {
                    output.push('-');
                    output.push(ch);
                    state = CommentScanState::InQuote { delimiter: ch };
                }
                other => {
                    output.push('-');
                    output.push(other);
                    state = CommentScanState::Normal;
                }
            },
            CommentScanState::InQuoteEscape { delimiter } => {
                output.push(ch);
                state = CommentScanState::InQuote { delimiter };
            }
            CommentScanState::InQuote { delimiter } => {
                output.push(ch);
                if ch == '\\' {
                    state = CommentScanState::InQuoteEscape { delimiter };
                } else if ch == delimiter {
                    state = CommentScanState::Normal;
                }
            }
        }
    }
    match state {
        CommentScanState::SawDash => output.push('-'),
        CommentScanState::Normal
        | CommentScanState::InQuote { .. }
        | CommentScanState::InQuoteEscape { .. } => {}
    }
    output
}

#[must_use]
fn parse_require_argument(importer_directory: &[&str], after_open_paren: &str) -> Option<String> {
    let trimmed = after_open_paren.trim_start();
    if let Some((raw_path, _)) = parse_quoted_string_argument(trimmed) {
        return resolve_relative_module_path(importer_directory, raw_path);
    }
    if let Some(tail) = trimmed.strip_prefix("script.Parent") {
        return parse_module_script_require_tail(importer_directory, tail);
    }
    None
}

#[must_use]
fn strip_opening_quote(input: &str) -> Option<(char, &str)> {
    if let Some(rest) = input.strip_prefix('"') {
        return Some(('"', rest));
    }
    if let Some(rest) = input.strip_prefix('\'') {
        return Some(('\'', rest));
    }
    None
}

#[must_use]
fn parse_quoted_string_argument(after_open_paren: &str) -> Option<(&str, &str)> {
    let (quote, after_open_quote) = strip_opening_quote(after_open_paren.trim_start())?;
    let (value, after_close_quote) = after_open_quote.split_once(quote)?;
    let rest = after_close_quote.trim_start().strip_prefix(')')?;
    Some((value, rest))
}

#[must_use]
fn take_luau_identifier_prefix(input: &str) -> Option<(&str, &str)> {
    let mut chars = input.char_indices();
    let (_, first) = chars.next()?;
    if !(first.is_ascii_alphabetic() || first == '_') {
        return None;
    }
    let mut end = first.len_utf8();
    for (index, ch) in chars {
        if ch.is_ascii_alphanumeric() || ch == '_' {
            end = index + ch.len_utf8();
        } else {
            break;
        }
    }
    input.split_at_checked(end)
}

#[must_use]
fn parse_module_script_require_tail(importer_directory: &[&str], tail: &str) -> Option<String> {
    let mut segments = importer_directory.to_vec();
    let mut cursor = tail;
    loop {
        cursor = cursor.trim_start();
        if let Some(after_call) = cursor.strip_prefix(":FindFirstChild(") {
            let (child, rest) = parse_quoted_string_argument(after_call)?;
            if child.is_empty() {
                return None;
            }
            segments.push(child);
            cursor = rest;
        } else if let Some(after_dot) = cursor.strip_prefix('.') {
            let (identifier, rest) = take_luau_identifier_prefix(after_dot)?;
            if identifier == "Parent" {
                segments.pop()?;
            } else {
                segments.push(identifier);
            }
            cursor = rest;
        } else {
            break;
        }
    }
    if !cursor.starts_with(')') || segments.is_empty() {
        return None;
    }
    Some(segments.join("/"))
}

#[must_use]
fn resolve_relative_module_path(
    importer_directory: &[&str],
    relative_path: &str,
) -> Option<String> {
    if !(relative_path.starts_with("./") || relative_path.starts_with("../")) {
        return None;
    }
    let mut segments = importer_directory.to_vec();
    for segment in relative_path.split('/') {
        match segment {
            "" | "." => {}
            ".." => {
                segments.pop()?;
            }
            child => segments.push(child),
        }
    }
    if segments.is_empty() {
        return None;
    }
    Some(segments.join("/"))
}

#[must_use]
fn importer_directory_segments(module_name: &str) -> Vec<&str> {
    match module_name.rsplit_once('/') {
        Some((directory, _)) => directory.split('/').collect(),
        None => Vec::new(),
    }
}

/// Returns the relative `.luau` output path for a Gleam module name.
#[must_use]
pub(super) fn module_relative_path(module_name: &str) -> PathBuf {
    module_relative_path_with_suffix(module_name, ".luau")
}

#[must_use]
fn module_relative_path_with_suffix(module_name: &str, suffix: &str) -> PathBuf {
    let mut relative_path = PathBuf::new();
    for segment in module_name.split('/') {
        relative_path.push(segment);
    }
    let mut os_path = relative_path.into_os_string();
    os_path.push(suffix);
    PathBuf::from(os_path)
}

/// Returns the canonical path of `candidate` when it exists and is a directory, or `None` when
/// absent or not a directory.
pub(super) fn find_existing_directory(candidate: &Path) -> Result<Option<PathBuf>, CliError> {
    match fs::metadata(candidate) {
        Ok(metadata) if metadata.is_dir() => Ok(Some(resolve_canonical_path(candidate)?)),
        Ok(_) => Ok(None),
        Err(cause) if cause.kind() == io::ErrorKind::NotFound => Ok(None),
        Err(cause) => Err(CliError::ReadDirectory {
            path: candidate.to_path_buf(),
            cause,
        }),
    }
}

fn read_optional_file_bytes(path: &Path) -> Result<Option<Vec<u8>>, CliError> {
    match fs::metadata(path) {
        Ok(metadata) if metadata.is_file() => {
            let contents = fs::read(path).map_err(|cause| CliError::ReadFile {
                path: path.to_path_buf(),
                cause,
            })?;
            Ok(Some(contents))
        }
        Ok(_) => Ok(None),
        Err(cause) if cause.kind() == io::ErrorKind::NotFound => Ok(None),
        Err(cause) => Err(CliError::ReadFile {
            path: path.to_path_buf(),
            cause,
        }),
    }
}

/// Resolves `path` to its canonical form on disk.
pub(super) fn resolve_canonical_path(path: &Path) -> Result<PathBuf, CliError> {
    fs::canonicalize(path).map_err(|cause| CliError::ResolvePath {
        path: path.to_path_buf(),
        cause,
    })
}
