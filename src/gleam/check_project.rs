use std::{
    collections::{BTreeMap, BTreeSet, HashSet},
    fs, io,
    path::{Path, PathBuf},
    rc::Rc,
};

use camino::{Utf8Path, Utf8PathBuf};
use ecow::EcoString;
use gleam_core::{
    analyse::TargetSupport,
    build::{
        Built, Codegen, Compile, ErlangOutput, Mode, Module, NullTelemetry, Options,
        ProjectCompiler, Target,
    },
    config::PackageConfig,
    io::{FileSystemWriter, memory::InMemoryFileSystem},
    manifest::{Manifest, ManifestPackage, ManifestPackageSource},
    paths::ProjectPaths,
    requirement::Requirement,
    warning::{WarningEmitter, WarningEmitterIO},
};
use walkdir::WalkDir;

use super::refuse_targeted_definitions;
use crate::{CompileProjectError, GleamModule};

/// Which project sources and dependencies are checked.
#[derive(Clone, Copy)]
pub(crate) enum ProjectMode {
    /// Production build: `src/` and production `dependencies` only.
    Production,
    /// Test build: `src/` and `test/`, with both `dependencies` and `dev_dependencies`.
    Test,
}

pub(crate) struct CheckedProject {
    pub(crate) root: Utf8PathBuf,
    pub(crate) package_roots: Vec<PathBuf>,
    pub(crate) built: Built,
    pub(crate) dependency_modules: Vec<Module>,
    pub(crate) dev_dependencies: HashSet<EcoString>,
}

#[derive(Clone, Copy)]
enum SourcePreflight<'warnings> {
    SkipDependencies,
    RefuseTargetedDefinitions(&'warnings WarningEmitter),
}

pub(crate) fn check_project(
    project_root: &Path,
    project_mode: ProjectMode,
    warning_emitter: &WarningEmitter,
    warnings: Rc<dyn WarningEmitterIO>,
) -> Result<CheckedProject, CompileProjectError> {
    let root = resolve_path(project_root)?;
    let paths = ProjectPaths::new(root.clone());
    let mut package_roots = vec![root.as_std_path().to_path_buf()];
    let sources = InMemoryFileSystem::new();
    let config = stage_config(&paths.root_config(), &sources)?;
    let manifest_path = paths.manifest();
    let manifest_source = read_file(manifest_path.as_std_path())?;
    let manifest =
        toml::from_str(&manifest_source).map_err(|cause| CompileProjectError::ParseManifest {
            path: manifest_path.as_std_path().to_path_buf(),
            cause: Box::new(cause),
        })?;
    let mut packages = selected_packages(&config, &paths, manifest, project_mode)?;
    for package in &mut packages {
        if let Some(canonical_root) =
            stage_dependency_package(package, &paths, &manifest_path, &sources)?
        {
            package_roots.push(canonical_root);
        }
    }
    let preflight = SourcePreflight::RefuseTargetedDefinitions(warning_emitter);
    stage_sources(&paths.src_directory(), &sources, preflight)?;
    match project_mode {
        ProjectMode::Production => {}
        ProjectMode::Test => stage_sources(&paths.test_directory(), &sources, preflight)?,
    }

    let dev_dependencies = match project_mode {
        ProjectMode::Production => HashSet::new(),
        ProjectMode::Test => config.dev_dependencies.keys().cloned().collect(),
    };
    let gleam_mode = match project_mode {
        ProjectMode::Production => Mode::Prod,
        ProjectMode::Test => Mode::Dev,
    };
    let options = Options {
        mode: gleam_mode,
        target: Some(Target::JavaScript),
        compile: Compile::All,
        codegen: Codegen::None,
        warnings_as_errors: false,
        root_target_support: TargetSupport::Enforced,
        no_print_progress: true,
        erlang_output: ErlangOutput::Binary,
    };
    let mut compiler = ProjectCompiler::new(
        config,
        options,
        packages,
        &NullTelemetry,
        warnings,
        paths,
        sources,
    );
    let dependency_modules = compiler.compile_dependencies()?;
    let root_package = compiler.compile_root_package().into_result()?;
    Ok(CheckedProject {
        root,
        package_roots,
        built: Built {
            root_package,
            module_interfaces: compiler.get_importable_modules().clone(),
        },
        dependency_modules,
        dev_dependencies,
    })
}

fn stage_dependency_package(
    package: &mut ManifestPackage,
    paths: &ProjectPaths,
    manifest_path: &Utf8Path,
    sources: &InMemoryFileSystem,
) -> Result<Option<PathBuf>, CompileProjectError> {
    if !package.build_tools.iter().any(|tool| tool == "gleam") {
        return Ok(None);
    }
    let package_root = match &mut package.source {
        ManifestPackageSource::Local { path } => {
            *path = resolve_path(paths.root().join(path.as_path()).as_std_path())?;
            path.clone()
        }
        ManifestPackageSource::Git { .. } | ManifestPackageSource::Hex { .. } => {
            paths.build_packages_package(&package.name)
        }
    };
    let package_paths = ProjectPaths::new(package_root.clone());
    let config_path = package_paths.root_config();
    let installed = stage_config(&config_path, sources)?;
    if installed.name != package.name || installed.version != package.version {
        return Err(CompileProjectError::PackageMismatch {
            config: config_path.into_std_path_buf(),
            manifest: manifest_path.as_std_path().to_path_buf(),
            expected_name: package.name.as_str().into(),
            expected_version: package.version.to_string().into_boxed_str(),
            found_name: installed.name.as_str().into(),
            found_version: installed.version.to_string().into_boxed_str(),
        });
    }
    let canonical_root = match &package.source {
        ManifestPackageSource::Local { .. } => package_root.into_std_path_buf(),
        ManifestPackageSource::Git { .. } | ManifestPackageSource::Hex { .. } => {
            resolve_path(package_root.as_std_path())?.into_std_path_buf()
        }
    };
    stage_sources(
        &package_paths.src_directory(),
        sources,
        SourcePreflight::SkipDependencies,
    )?;
    Ok(Some(canonical_root))
}

fn selected_packages(
    config: &PackageConfig,
    paths: &ProjectPaths,
    manifest: Manifest,
    project_mode: ProjectMode,
) -> Result<Vec<ManifestPackage>, CompileProjectError> {
    let mut available = manifest
        .packages
        .into_iter()
        .map(|package| (package.name.clone(), package))
        .collect::<BTreeMap<_, _>>();
    let mut pending = seed_dependency_names(config, project_mode);
    let mut selected = BTreeSet::new();
    let mut packages = Vec::new();
    while let Some(name) = pending.pop_first() {
        if !selected.insert(name.clone()) {
            continue;
        }
        let package =
            available
                .remove(&name)
                .ok_or_else(|| CompileProjectError::UnresolvedPackage {
                    manifest: paths.manifest().into_std_path_buf(),
                    package: name.to_string(),
                })?;
        let recorded = manifest.requirements.get(&name);
        if let Some(requested) = requested_requirement(config, &name, project_mode)
            && !requirement_matches(paths.root(), requested, recorded)?
        {
            return Err(CompileProjectError::ManifestRequirementChanged {
                config: paths.root_config().into_std_path_buf(),
                manifest: paths.manifest().into_std_path_buf(),
                package: name.to_string(),
                requested: Box::new(requested.clone()),
                recorded: recorded.cloned().map(Box::new),
            });
        }
        pending.extend(package.requirements.iter().cloned());
        packages.push(package);
    }
    Ok(packages)
}

fn seed_dependency_names(config: &PackageConfig, project_mode: ProjectMode) -> BTreeSet<EcoString> {
    match project_mode {
        ProjectMode::Production => config.dependencies.keys().cloned().collect(),
        ProjectMode::Test => config
            .dependencies
            .keys()
            .chain(config.dev_dependencies.keys())
            .cloned()
            .collect(),
    }
}

fn requested_requirement<'config>(
    config: &'config PackageConfig,
    name: &EcoString,
    project_mode: ProjectMode,
) -> Option<&'config Requirement> {
    match project_mode {
        ProjectMode::Production => config.dependencies.get(name),
        ProjectMode::Test => config
            .dependencies
            .get(name)
            .or_else(|| config.dev_dependencies.get(name)),
    }
}

fn requirement_matches(
    root: &Utf8Path,
    requested: &Requirement,
    recorded: Option<&Requirement>,
) -> Result<bool, CompileProjectError> {
    match (requested, recorded) {
        (Requirement::Path { path: left }, Some(Requirement::Path { path: right })) => {
            let left = resolve_path(root.join(left).as_std_path())?;
            let right = resolve_path(root.join(right).as_std_path())?;
            Ok(left == right)
        }
        (requested, recorded) => Ok(Some(requested) == recorded),
    }
}

fn resolve_path(path: &Path) -> Result<Utf8PathBuf, CompileProjectError> {
    let resolved = fs::canonicalize(path).map_err(|cause| CompileProjectError::ResolvePath {
        path: path.to_path_buf(),
        cause,
    })?;
    Utf8PathBuf::from_path_buf(resolved).map_err(|path| CompileProjectError::NonUtf8Path { path })
}

fn read_file(path: &Path) -> Result<String, CompileProjectError> {
    fs::read_to_string(path).map_err(|cause| CompileProjectError::ReadFile {
        path: path.to_path_buf(),
        cause,
    })
}

fn stage_config(
    path: &Utf8Path,
    sources: &InMemoryFileSystem,
) -> Result<PackageConfig, CompileProjectError> {
    sources.write(path, &read_file(path.as_std_path())?)?;
    Ok(PackageConfig::read(path, sources)?)
}

fn stage_sources(
    directory: &Utf8Path,
    sources: &InMemoryFileSystem,
    preflight: SourcePreflight<'_>,
) -> Result<(), CompileProjectError> {
    for entry in WalkDir::new(directory)
        .follow_links(true)
        .sort_by_file_name()
    {
        let entry = match entry {
            Ok(entry) => entry,
            Err(cause) if is_missing_walk_root(&cause) => {
                return Ok(());
            }
            Err(cause) => {
                return Err(CompileProjectError::WalkSources {
                    directory: directory.as_std_path().to_path_buf(),
                    cause,
                });
            }
        };
        if entry.file_type().is_file() && has_gleam_extension(entry.path()) {
            let path = Utf8Path::from_path(entry.path()).ok_or_else(|| {
                CompileProjectError::NonUtf8Path {
                    path: entry.path().to_path_buf(),
                }
            })?;
            let source = read_file(entry.path())?;
            match preflight {
                SourcePreflight::SkipDependencies => {}
                SourcePreflight::RefuseTargetedDefinitions(warnings) => {
                    let module_name = module_name_for_source(SourceModulePath { directory, path });
                    refuse_targeted_definitions(
                        GleamModule {
                            module_name: &module_name,
                            source: &source,
                        },
                        path.as_str(),
                        warnings,
                    )?;
                }
            }
            sources.write(path, &source)?;
        }
    }
    Ok(())
}

fn is_missing_walk_root(cause: &walkdir::Error) -> bool {
    match cause.io_error() {
        Some(error) => cause.depth() == 0 && error.kind() == io::ErrorKind::NotFound,
        None => false,
    }
}

fn has_gleam_extension(path: &Path) -> bool {
    match path.extension() {
        Some(extension) => extension == "gleam",
        None => false,
    }
}

#[derive(Clone, Copy)]
struct SourceModulePath<'path> {
    directory: &'path Utf8Path,
    path: &'path Utf8Path,
}

fn module_name_for_source(source: SourceModulePath<'_>) -> String {
    let mut relative = source.path.as_str();
    if let Ok(stripped) = source.path.strip_prefix(source.directory) {
        relative = stripped.as_str();
    }
    if let Some(stripped) = relative.strip_suffix(".gleam") {
        relative = stripped;
    }
    relative.replace('\\', "/")
}
