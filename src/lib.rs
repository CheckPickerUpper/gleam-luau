#![doc = include_str!("../docs/rust-api.md")]

use std::{
    collections::{BTreeMap, BTreeSet},
    path::{Path, PathBuf},
};

mod compile_module_error;
mod compile_project_error;
mod dts;
mod gleam;
mod luau;
mod required_native_modules;
mod roblox_bindings;
mod variant_layout;

pub use compile_module_error::{CompileModuleError, LuauRefusal, RequirePathRefusal};
pub use compile_project_error::CompileProjectError;
pub use dts::{DeclarationFile, DeclarationModule, declaration_header, render_declaration_module};
use gleam_core::{Warning, build::Origin, warning::WarningEmitter};
pub use luau::{
    ChildLookupFailure, ChildLookupMethod, FolderFileStem, InstanceProperty, InstanceRoot,
    LuauRequireStyle, ModuleFileExtension, ModuleFilePlacement, ModuleName, RelativeRequire,
    RequireAlias, RequirePath, RequirePathName, RequireRoute, RequireStep, ServiceLookupMethod,
    folder_module_name, read_module_name, read_require_route, read_require_string_path,
    resolve_relative_require, strip_folder_stem, supports_direct_function_arity,
};
pub use required_native_modules::{
    NativeRequire, RequiredNativeModules, UncheckedPlace, UncheckedRequire,
};
pub use roblox_bindings::{GenerateRobloxError, GeneratedRobloxPackage, generate_roblox_bindings};

#[doc = "The source of one Gleam module."]
#[derive(Clone, Copy, Debug)]
pub struct GleamModule<'source> {
    #[doc = "The Gleam module name, such as `game/player`."]
    pub module_name: &'source str,
    #[doc = "The text of the module's `.gleam` file."]
    pub source: &'source str,
}

pub(crate) fn module_source_path(module: GleamModule<'_>) -> String {
    format!("src/{}.gleam", module.module_name)
}

fn module_not_loaded(module: GleamModule<'_>) -> CompileModuleError {
    CompileModuleError::SourceModuleNotLoaded {
        module_name: module.module_name.to_owned(),
        path: module_source_path(module),
    }
}

#[doc = "The result of compiling one Gleam module, including its warnings."]
#[derive(Debug)]
#[must_use]
pub struct ModuleCompilation {
    #[doc = "Luau source for a `ModuleScript`, or the reason compilation stopped."]
    pub output: Result<String, CompileModuleError>,
    #[doc = "Warnings Gleam emitted while parsing and checking the source."]
    pub warnings: Vec<Warning>,
}

#[doc = "The Luau output and Gleam warnings from compiling a package or project."]
#[derive(Debug)]
#[must_use]
pub struct PackageCompilation<Error = CompileModuleError> {
    #[doc = "Generated `ModuleScript` source keyed by Gleam module name, or the compilation error."]
    pub output: Result<BTreeMap<String, String>, Error>,
    #[doc = "Warnings Gleam emitted while checking the sources."]
    pub warnings: Vec<Warning>,
}

#[doc = "Compiled Luau modules together with resolved package metadata for project builds."]
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct CompiledProject {
    #[doc = "Emitted Luau modules keyed by Gleam module name, including bundled stdlib runtimes."]
    pub modules: BTreeMap<String, String>,
    #[doc = "Emitted TypeScript `.d.ts` declarations keyed by Gleam module name (without `.d.ts` suffix)."]
    pub dts_modules: BTreeMap<String, DeclarationModule>,
    #[doc = "Canonical package root directories for the root package and all production dependencies\n(Local, Hex, and Git)."]
    pub package_roots: Vec<PathBuf>,
    #[doc = "The modules relative `roblox:` externals name, with the Gleam modules naming each, and\nthe externals that reach above the output folder."]
    pub external_luau_modules: RequiredNativeModules,
}

#[doc = "Result of compiling a Gleam project together with resolved package metadata."]
#[derive(Debug)]
pub struct ProjectCompilation {
    #[doc = "Compiled modules and metadata when compilation succeeds."]
    pub output: Result<CompiledProject, CompileProjectError>,
    #[doc = "Warnings emitted while checking the project."]
    pub warnings: Vec<Warning>,
}

#[doc = "A compiled Gleam test module together with its discoverable zero-arity public `*_test`\nfunctions."]
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct CompiledTestModule {
    #[doc = "Gleam module name, such as `my_app_test`."]
    pub module_name: String,
    #[doc = "Sorted names of public zero-argument functions ending with `_test`."]
    pub test_functions: Vec<String>,
}

#[doc = "Compiled Luau modules and test module metadata for running a Gleam project's test suite."]
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct CompiledTestProject {
    #[doc = "Emitted Luau modules keyed by Gleam module name, including test modules and bundled stdlib\nruntimes."]
    pub modules: BTreeMap<String, String>,
    #[doc = "Sorted root modules originating from `test/` with their runnable `*_test` functions."]
    pub test_modules: Vec<CompiledTestModule>,
    #[doc = "Canonical package root directories for the root package and all resolved dependencies."]
    pub package_roots: Vec<PathBuf>,
    #[doc = "The modules relative `roblox:` externals name, with the Gleam modules naming each, and\nthe externals that reach above the output folder."]
    pub external_luau_modules: RequiredNativeModules,
}

#[doc = "Result of compiling a Gleam project's tests together with resolved package metadata."]
#[derive(Debug)]
#[must_use]
pub struct TestProjectCompilation {
    #[doc = "Compiled modules, test module list, and metadata when compilation succeeds."]
    pub output: Result<CompiledTestProject, CompileProjectError>,
    #[doc = "Warnings emitted while checking the project and tests."]
    pub warnings: Vec<Warning>,
}

#[doc = "Compiles the supplied modules as one Gleam package and emits their Luau source.\n\nWrite the output for `game/player` to `game/player.luau` under a common root."]
pub fn compile_modules(modules: &[GleamModule<'_>]) -> PackageCompilation {
    compile_modules_with_require_style(modules, LuauRequireStyle::StringPath)
}

#[doc = "Compiles the supplied modules as one Gleam package with the chosen `require` style.\n\nWrite the output for `game/player` to `game/player.luau` under a common root."]
pub fn compile_modules_with_require_style(
    modules: &[GleamModule<'_>],
    require_style: LuauRequireStyle,
) -> PackageCompilation {
    compile_package(modules, luau::ExportScope::Package, require_style)
}

#[doc = "Compiles a resolved Gleam project to Luau using its production dependencies.\n\nRun `gleam deps download` in `project_root` first. All project source modules\nare emitted, along with the dependency functions and constants they reference.\nWrite each module to `<module name>.luau` under a common root so its imports\nresolve."]
pub fn compile_project(project_root: &Path) -> PackageCompilation<CompileProjectError> {
    compile_project_with_require_style(project_root, LuauRequireStyle::StringPath)
}

#[doc = "Compiles a resolved Gleam project with the chosen `require` style.\n\nSee [`compile_project`] for dependency setup and output layout."]
pub fn compile_project_with_require_style(
    project_root: &Path,
    require_style: LuauRequireStyle,
) -> PackageCompilation<CompileProjectError> {
    let (warning_emitter, warnings) = WarningEmitter::vector();
    let output = gleam::check_project(
        project_root,
        gleam::ProjectMode::Production,
        &warning_emitter,
        warnings.clone(),
    )
    .and_then(|project| {
        luau::emit_project(
            &project,
            require_style,
            luau::ProjectDeclarationRequirements {
                runtime_exports: &BTreeSet::new(),
                dependency_constructor_types: &BTreeMap::new(),
            },
        )
    })
    .map(|compiled| compiled.modules);
    PackageCompilation {
        output,
        warnings: warnings.take(),
    }
}

#[doc = "Compiles a Gleam project and returns modules plus resolved package roots and external Luau references."]
#[must_use]
pub fn compile_project_details_with_require_style(
    project_root: &Path,
    require_style: LuauRequireStyle,
) -> ProjectCompilation {
    let (warning_emitter, warnings) = WarningEmitter::vector();
    let output = gleam::check_project(
        project_root,
        gleam::ProjectMode::Production,
        &warning_emitter,
        warnings.clone(),
    )
    .and_then(|project| {
        let declarations = dts::emit_project_declarations(&project)?;
        let compiled = luau::emit_project(
            &project,
            require_style,
            luau::ProjectDeclarationRequirements {
                runtime_exports: &declarations.runtime_exports,
                dependency_constructor_types: &declarations.dependency_constructor_types,
            },
        )?;
        Ok(CompiledProject {
            modules: compiled.modules,
            dts_modules: declarations.dts_modules,
            package_roots: compiled.package_roots,
            external_luau_modules: compiled.external_luau_modules,
        })
    });
    ProjectCompilation {
        output,
        warnings: warnings.take(),
    }
}

#[doc = "Compiles a Gleam project together with its `test/` modules and dev dependencies for Luau\nstring-path test execution."]
pub fn compile_project_tests(project_root: &Path) -> TestProjectCompilation {
    let (warning_emitter, warnings) = WarningEmitter::vector();
    let output = gleam::check_project(
        project_root,
        gleam::ProjectMode::Test,
        &warning_emitter,
        warnings.clone(),
    )
    .and_then(|project| {
        let test_modules = discover_test_modules(&project.built.root_package.modules);
        let compiled = luau::emit_project(
            &project,
            LuauRequireStyle::StringPath,
            luau::ProjectDeclarationRequirements {
                runtime_exports: &BTreeSet::new(),
                dependency_constructor_types: &BTreeMap::new(),
            },
        )?;
        Ok(CompiledTestProject {
            modules: compiled.modules,
            test_modules,
            package_roots: compiled.package_roots,
            external_luau_modules: compiled.external_luau_modules,
        })
    });
    TestProjectCompilation {
        output,
        warnings: warnings.take(),
    }
}

fn discover_test_modules(modules: &[gleam_core::build::Module]) -> Vec<CompiledTestModule> {
    let mut test_modules = modules
        .iter()
        .filter(|module| module.origin == Origin::Test)
        .map(|module| {
            let mut test_functions = module
                .ast
                .definitions
                .functions
                .iter()
                .filter(|function| function.publicity.is_public() && function.arguments.is_empty())
                .filter_map(|function| function.name.as_ref().map(|(_, name)| name.as_str()))
                .filter(|name| name.ends_with("_test"))
                .map(str::to_owned)
                .collect::<Vec<_>>();
            test_functions.sort();
            CompiledTestModule {
                module_name: module.name.as_str().to_owned(),
                test_functions,
            }
        })
        .collect::<Vec<_>>();
    test_modules.sort_by(|left, right| left.module_name.cmp(&right.module_name));
    test_modules
}

fn compile_package(
    modules: &[GleamModule<'_>],
    exports: luau::ExportScope,
    require_style: LuauRequireStyle,
) -> PackageCompilation {
    let (warning_emitter, warnings) = WarningEmitter::vector();
    let output = gleam::check_modules(modules, &warning_emitter).and_then(|checked| {
        let output = luau::emit_modules(&checked, exports, require_style)?;
        if let Some(module) = modules
            .iter()
            .find(|module| !output.contains_key(module.module_name))
        {
            return Err(module_not_loaded(*module));
        }
        Ok(output)
    });
    PackageCompilation {
        output,
        warnings: warnings.take(),
    }
}

#[doc = "Type-checks a standalone Gleam module and emits its Luau source.\n\nThe generated script returns a table of public functions under their Gleam\nnames. An `@external(javascript, \"roblox:./Inventory\", \"itemName\")`\ndeclaration calls the named function from an existing Roblox `ModuleScript`.\nDiagnostics identify the source as `src/<module_name>.gleam`."]
pub fn compile_module(module: GleamModule<'_>) -> ModuleCompilation {
    compile_module_with_require_style(module, LuauRequireStyle::StringPath)
}

#[doc = "Type-checks a standalone module and emits Luau with the chosen `require` style.\n\nSee [`compile_module`] for exports and diagnostic paths."]
pub fn compile_module_with_require_style(
    module: GleamModule<'_>,
    require_style: LuauRequireStyle,
) -> ModuleCompilation {
    let PackageCompilation { output, warnings } =
        compile_package(&[module], luau::ExportScope::Standalone, require_style);
    ModuleCompilation {
        output: output.and_then(|mut modules| {
            modules
                .remove(module.module_name)
                .ok_or_else(|| module_not_loaded(module))
        }),
        warnings,
    }
}
