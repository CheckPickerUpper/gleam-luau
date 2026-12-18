mod check_project;

use std::collections::HashSet;

use gleam_core::analyse::TargetSupport;
use gleam_core::build::{
    Built, Mode, NullTelemetry, Package, PackageCompiler, StaleTracker, Target,
    TargetCodegenConfiguration,
};
use gleam_core::config::PackageConfig;
use gleam_core::error::Error as GleamError;
use gleam_core::io::{FileSystemReader, FileSystemWriter, memory::InMemoryFileSystem};
use gleam_core::parse;
use gleam_core::uid::UniqueIdGenerator;
use gleam_core::warning::WarningEmitter;
use imbl::HashMap;

use crate::{CompileModuleError, GleamModule, LuauRefusal, module_source_path};

pub(crate) use check_project::{CheckedProject, ProjectMode, check_project};

pub(crate) fn check_modules(
    inputs: &[GleamModule<'_>],
    warnings: &WarningEmitter,
) -> Result<Built, CompileModuleError> {
    let sources = InMemoryFileSystem::new();
    for input in inputs {
        let source_path = module_source_path(*input);
        let path = source_path.as_str().into();
        if sources.is_file(path) {
            return Err(GleamError::DuplicateSourceFile { file: source_path }.into());
        }
        refuse_targeted_definitions(*input, &source_path, warnings)?;
        sources.write(path, input.source)?;
    }

    let package_config = PackageConfig {
        name: "gleam_luau".into(),
        target: Target::JavaScript,
        ..PackageConfig::default()
    };
    let target = TargetCodegenConfiguration::JavaScript {
        emit_typescript_definitions: false,
        emit_source_maps: false,
        prelude_location: "out/gleam.mjs".into(),
    };
    let mut compiler = PackageCompiler::new(
        &package_config,
        Mode::Prod,
        "".into(),
        "out".into(),
        "lib".into(),
        &target,
        UniqueIdGenerator::new(),
        sources,
    );
    compiler.target_support = TargetSupport::Enforced;
    compiler.perform_codegen = false;
    compiler.write_metadata = false;
    compiler.copy_native_files = false;
    let mut module_interfaces = HashMap::new();
    let mut module_origins = HashMap::new();
    let mut stale_modules = StaleTracker::default();
    let mut incomplete_modules = HashSet::new();
    let package = compiler
        .compile(
            warnings,
            &mut module_interfaces,
            &mut module_origins,
            &mut stale_modules,
            &mut incomplete_modules,
            &NullTelemetry,
        )
        .into_result()?;
    Ok(Built {
        root_package: Package {
            config: package_config,
            modules: package.modules,
            cached_module_names: package.cached_module_names,
        },
        module_interfaces,
    })
}

pub(crate) fn refuse_targeted_definitions(
    input: GleamModule<'_>,
    source_path: &str,
    warnings: &WarningEmitter,
) -> Result<(), CompileModuleError> {
    if !input.source.contains('@') {
        return Ok(());
    }

    // Check before Gleam filters definitions for the JavaScript target.
    let (preflight_warnings, recorded) = WarningEmitter::vector();
    let check = parse::parse_module(source_path.into(), input.source, &preflight_warnings)
        .map_err(|error| {
            CompileModuleError::from(GleamError::Parse {
                path: source_path.into(),
                src: input.source.into(),
                error: Box::new(error),
            })
        })
        .and_then(|parsed| {
            for definition in &parsed.module.definitions {
                if let Some(target) = definition.target {
                    return Err(CompileModuleError::cannot_emit(
                        input.module_name,
                        definition.definition.location(),
                        LuauRefusal::TargetedDefinition { target },
                    ));
                }
            }
            Ok(())
        });
    match check {
        Ok(()) => Ok(()),
        Err(error) => {
            for warning in recorded.take() {
                warnings.emit(warning);
            }
            Err(error)
        }
    }
}
