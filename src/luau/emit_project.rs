use std::{
    collections::{BTreeMap, BTreeSet, HashMap, HashSet, btree_map::Entry},
    path::PathBuf,
};

use ecow::EcoString;
use gleam_core::build::Module;

use super::{
    lower::{emit_module, lower_member, max_constant_registers},
    module_model::{
        CheckedMember, ExportedTypeSelection, LuauMember, MemberBindingStrategy, MemberKind,
        MemberReference, ModuleSource, checked_member_name, checked_members,
        collect_exported_constructors,
    },
    module_require::LuauRequireStyle,
    render_module::render_module,
    roblox_intrinsic::RobloxIntrinsicIndex,
    shared_runtime::{
        ExportScope, ReservedRuntimeModule, RuntimeDeclarationExport, RuntimeFunction,
        insert_shared_runtime_module, runtime_functions_for_declaration_export,
    },
    stdlib_runtime::{
        StdlibRuntimeModule, expand_runtime_dependencies, render_runtime_source, runtime_file,
    },
};
use crate::{CompileModuleError, CompileProjectError, RequiredNativeModules, gleam};

#[derive(Clone, Copy)]
pub(crate) struct ProjectDeclarationRequirements<'a> {
    pub(crate) runtime_exports: &'a BTreeSet<RuntimeDeclarationExport>,
    pub(crate) dependency_constructor_types: &'a BTreeMap<String, BTreeSet<String>>,
}

pub(crate) struct LuauProjectOutput {
    pub(crate) modules: BTreeMap<String, String>,
    pub(crate) package_roots: Vec<PathBuf>,
    /// Where each relative `roblox:` external leads, with the Gleam modules naming it.
    pub(crate) external_luau_modules: RequiredNativeModules,
}

struct DependencyModule<'project> {
    source: ModuleSource<'project>,
    checked_members: HashMap<&'project str, CheckedMember<'project>>,
    lowered_members: Vec<LuauMember<'project>>,
}

struct DependencyLowering<'project> {
    project: &'project gleam::CheckedProject,
    dependency_sources: &'project HashMap<&'project str, &'project Module>,
    intrinsics: &'project RobloxIntrinsicIndex<'project>,
    no_dev_dependencies: &'project HashSet<EcoString>,
    require_style: LuauRequireStyle,
}

pub(crate) fn emit_project(
    project: &gleam::CheckedProject,
    require_style: LuauRequireStyle,
    requirements: ProjectDeclarationRequirements<'_>,
) -> Result<LuauProjectOutput, CompileProjectError> {
    let intrinsics = RobloxIntrinsicIndex::from_modules(
        project
            .built
            .root_package
            .modules
            .iter()
            .chain(project.dependency_modules.iter()),
    );
    let no_dev_dependencies = HashSet::new();
    let dependency_sources = project
        .dependency_modules
        .iter()
        .map(|module| (module.name.as_str(), module))
        .collect::<HashMap<_, _>>();
    let mut output = BTreeMap::new();
    let mut pending = BTreeMap::new();
    let mut used_runtime_functions = BTreeSet::new();
    let mut used_stdlib_runtimes = BTreeSet::new();
    let mut requesters = RequiredNativeModules::default();
    for module in project.built.root_package.modules.iter().rev() {
        let name = module.name.as_str();
        let source = ModuleSource::new(
            module,
            &project.built,
            Some(&project.root),
            &intrinsics,
            &project.dev_dependencies,
            max_constant_registers(module, &project.built),
        );
        let emitted = emit_module(&source, ExportScope::Package, require_style)?;
        pending.extend(
            emitted
                .references
                .into_iter()
                .map(|reference| (reference, name)),
        );
        used_runtime_functions.extend(emitted.runtime_functions);
        used_stdlib_runtimes.extend(emitted.stdlib_runtimes);
        requesters.record(name, emitted.external_luau_modules);
        output.insert(name.to_owned(), emitted.source);
    }

    let lowering = DependencyLowering {
        project,
        dependency_sources: &dependency_sources,
        intrinsics: &intrinsics,
        no_dev_dependencies: &no_dev_dependencies,
        require_style,
    };
    let dependencies = lower_dependency_modules(&lowering, &output, pending)?;
    for (name, dependency) in dependencies {
        let constructors = match requirements.dependency_constructor_types.get(name) {
            Some(selected_types) => collect_exported_constructors(
                dependency.source.module,
                ExportedTypeSelection::Named(selected_types),
            ),
            None => Vec::new(),
        };
        let import_locals = dependency.source.import_locals.borrow();
        let emitted = render_module(
            name,
            &dependency.lowered_members,
            &constructors,
            dependency.source.member_binding,
            &import_locals.assigned,
            ExportScope::Package,
            require_style,
        )?;
        used_runtime_functions.extend(emitted.runtime_functions);
        used_stdlib_runtimes.extend(emitted.stdlib_runtimes);
        requesters.record(name, emitted.external_luau_modules);
        output.insert(name.to_owned(), emitted.source);
    }
    emit_constructor_only_dependency_modules(
        &dependency_sources,
        requirements.dependency_constructor_types,
        require_style,
        &mut output,
        &mut used_runtime_functions,
    )?;
    for &export in requirements.runtime_exports {
        used_runtime_functions.extend(runtime_functions_for_declaration_export(export));
    }
    insert_shared_runtime_module(&mut output, &used_runtime_functions).map_err(
        |ReservedRuntimeModule { module_name }| {
            CompileProjectError::Module(CompileModuleError::ReservedRuntimeModuleName {
                module_name,
            })
        },
    )?;
    insert_stdlib_runtimes(&mut output, &used_stdlib_runtimes, require_style)?;
    Ok(LuauProjectOutput {
        modules: output,
        package_roots: project.package_roots.clone(),
        external_luau_modules: requesters,
    })
}

fn emit_constructor_only_dependency_modules(
    dependency_sources: &HashMap<&str, &Module>,
    dependency_constructor_types: &BTreeMap<String, BTreeSet<String>>,
    require_style: LuauRequireStyle,
    output: &mut BTreeMap<String, String>,
    used_runtime_functions: &mut BTreeSet<RuntimeFunction>,
) -> Result<(), CompileModuleError> {
    let empty_imports = BTreeMap::new();
    for (module_name, selected_types) in dependency_constructor_types {
        if output.contains_key(module_name) {
            continue;
        }
        let Some(&module) = dependency_sources.get(module_name.as_str()) else {
            continue;
        };
        let constructors =
            collect_exported_constructors(module, ExportedTypeSelection::Named(selected_types));
        if constructors.is_empty() {
            continue;
        }
        let emitted = render_module(
            module_name,
            &[],
            &constructors,
            MemberBindingStrategy::DirectLocals,
            &empty_imports,
            ExportScope::Package,
            require_style,
        )?;
        used_runtime_functions.extend(emitted.runtime_functions);
        output.insert(module_name.clone(), emitted.source);
    }
    Ok(())
}

fn lower_dependency_modules<'project>(
    lowering: &DependencyLowering<'project>,
    root_modules: &BTreeMap<String, String>,
    mut pending: BTreeMap<MemberReference<'project>, &'project str>,
) -> Result<BTreeMap<&'project str, DependencyModule<'project>>, CompileProjectError> {
    let mut dependencies = BTreeMap::new();
    let mut lowered = BTreeSet::new();
    while let Some((reference, importer)) = pending.pop_first() {
        if root_modules.contains_key(reference.module) || !lowered.insert(reference) {
            continue;
        }
        let dependency = match dependencies.entry(reference.module) {
            Entry::Occupied(entry) => entry.into_mut(),
            Entry::Vacant(entry) => {
                let module = lowering
                    .dependency_sources
                    .get(reference.module)
                    .ok_or_else(|| CompileProjectError::RequiredModuleSourceMissing {
                        importer: importer.to_owned(),
                        dependency: reference.module.to_owned(),
                    })?;
                let checked_members = checked_members(&module.ast.definitions)
                    .filter_map(|member| Some((checked_member_name(member)?, member)))
                    .collect();
                entry.insert(DependencyModule {
                    source: ModuleSource::new(
                        module,
                        &lowering.project.built,
                        Some(&lowering.project.root),
                        lowering.intrinsics,
                        lowering.no_dev_dependencies,
                        max_constant_registers(module, &lowering.project.built),
                    ),
                    checked_members,
                    lowered_members: Vec::new(),
                })
            }
        };
        let member = dependency
            .checked_members
            .get(reference.name)
            .copied()
            .ok_or_else(|| missing_member(importer, reference))?;
        let member = lower_member(&dependency.source, lowering.require_style, member)?;
        pending.extend(
            member
                .references
                .iter()
                .map(|required| (*required, reference.module)),
        );
        dependency.lowered_members.push(member);
    }
    Ok(dependencies)
}

fn insert_stdlib_runtimes(
    output: &mut BTreeMap<String, String>,
    used_stdlib_runtimes: &BTreeSet<StdlibRuntimeModule>,
    require_style: LuauRequireStyle,
) -> Result<(), CompileProjectError> {
    for runtime in expand_runtime_dependencies(used_stdlib_runtimes) {
        let file = runtime_file(runtime);
        match output.entry(file.module_name.to_owned()) {
            Entry::Occupied(entry) => {
                return Err(CompileProjectError::Module(
                    CompileModuleError::ReservedRuntimeModuleName {
                        module_name: entry.key().clone(),
                    },
                ));
            }
            Entry::Vacant(entry) => {
                entry.insert(render_runtime_source(runtime, require_style).into_owned());
            }
        }
    }
    Ok(())
}

fn missing_member(importer: &str, reference: MemberReference<'_>) -> CompileProjectError {
    let importer = importer.to_owned();
    let module = reference.module.to_owned();
    let name = reference.name.to_owned();
    match reference.kind {
        MemberKind::Function => CompileProjectError::RequiredFunctionSourceMissing {
            importer,
            module,
            function: name,
        },
        MemberKind::Constant => CompileProjectError::RequiredConstantSourceMissing {
            importer,
            module,
            constant: name,
        },
    }
}
