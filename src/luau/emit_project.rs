use std::collections::{BTreeMap, BTreeSet, HashMap, HashSet, btree_map::Entry};

use ecow::EcoString;
use gleam_core::build::Origin;

use super::{
    CheckedMember, ExportScope, LuauMember, LuauRequireStyle, MemberKind, MemberReference,
    ModuleSource, checked_members, emit_module, lower_member, render_module,
    roblox_intrinsic::RobloxIntrinsicIndex,
    shared_runtime::{ReservedRuntimeModule, insert_shared_runtime_module},
    stdlib_runtime::{StdlibRuntimeModule, runtime_file},
};
use crate::{
    CompileProjectError, CompiledProject,
    dts::{ModuleDtsContext, emit_module_dts},
    gleam,
};

struct DependencyModule<'project> {
    source: ModuleSource<'project>,
    checked_members: HashMap<&'project str, CheckedMember<'project>>,
    lowered_members: Vec<LuauMember<'project>>,
}

struct DependencyLowering<'project> {
    project: &'project gleam::CheckedProject,
    intrinsics: &'project RobloxIntrinsicIndex<'project>,
    no_dev_dependencies: &'project HashSet<EcoString>,
    require_style: LuauRequireStyle,
}

pub(crate) fn emit_project(
    project: &gleam::CheckedProject,
    require_style: LuauRequireStyle,
) -> Result<CompiledProject, CompileProjectError> {
    let intrinsics = RobloxIntrinsicIndex::from_modules(
        project
            .built
            .root_package
            .modules
            .iter()
            .chain(project.dependency_modules.iter()),
    );
    let no_dev_dependencies = HashSet::new();
    let mut output = BTreeMap::new();
    let mut pending = BTreeMap::new();
    let mut used_runtime_functions = BTreeSet::new();
    let mut used_stdlib_runtimes = BTreeSet::new();
    let mut external_luau_modules = BTreeSet::new();
    for module in project.built.root_package.modules.iter().rev() {
        let name = module.name.as_str();
        let source = ModuleSource::new(
            module,
            &project.built,
            Some(&project.root),
            &intrinsics,
            &project.dev_dependencies,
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
        external_luau_modules.extend(emitted.external_luau_modules);
        output.insert(name.to_owned(), emitted.source);
    }

    let dts_modules = emit_project_declarations(project);

    let lowering = DependencyLowering {
        project,
        intrinsics: &intrinsics,
        no_dev_dependencies: &no_dev_dependencies,
        require_style,
    };
    let dependencies = lower_dependency_modules(&lowering, &output, pending)?;
    for (name, dependency) in dependencies {
        let emitted = render_module(
            name,
            &dependency.lowered_members,
            ExportScope::Package,
            require_style,
        );
        used_runtime_functions.extend(emitted.runtime_functions);
        used_stdlib_runtimes.extend(emitted.stdlib_runtimes);
        external_luau_modules.extend(emitted.external_luau_modules);
        output.insert(name.to_owned(), emitted.source);
    }
    insert_shared_runtime_module(&mut output, &used_runtime_functions).map_err(
        |ReservedRuntimeModule { module_name }| CompileProjectError::ReservedRuntimeModuleName {
            module_name,
        },
    )?;
    insert_stdlib_runtimes(&mut output, &used_stdlib_runtimes)?;
    Ok(CompiledProject {
        modules: output,
        dts_modules,
        package_roots: project.package_roots.clone(),
        external_luau_modules,
    })
}

fn emit_project_declarations(project: &gleam::CheckedProject) -> BTreeMap<String, String> {
    let emitted_dts_modules = project
        .built
        .root_package
        .modules
        .iter()
        .filter(|module| module.origin == Origin::Src)
        .map(|module| module.name.as_str().to_owned())
        .collect::<BTreeSet<_>>();
    let mut dts_modules = BTreeMap::new();
    for module in &project.built.root_package.modules {
        if module.origin == Origin::Src {
            let declaration = emit_module_dts(&ModuleDtsContext {
                module,
                module_interfaces: &project.built.module_interfaces,
                emitted_dts_modules: &emitted_dts_modules,
            });
            dts_modules.insert(module.name.as_str().to_owned(), declaration);
        }
    }
    dts_modules
}

fn lower_dependency_modules<'project>(
    lowering: &DependencyLowering<'project>,
    root_modules: &BTreeMap<String, String>,
    mut pending: BTreeMap<MemberReference<'project>, &'project str>,
) -> Result<BTreeMap<&'project str, DependencyModule<'project>>, CompileProjectError> {
    let dependency_sources = lowering
        .project
        .dependency_modules
        .iter()
        .map(|module| (module.name.as_str(), module))
        .collect::<HashMap<_, _>>();
    let mut dependencies = BTreeMap::new();
    let mut lowered = BTreeSet::new();
    while let Some((reference, importer)) = pending.pop_first() {
        if root_modules.contains_key(reference.module) || !lowered.insert(reference) {
            continue;
        }
        let dependency = match dependencies.entry(reference.module) {
            Entry::Occupied(entry) => entry.into_mut(),
            Entry::Vacant(entry) => {
                let module = dependency_sources.get(reference.module).ok_or_else(|| {
                    CompileProjectError::RequiredModuleSourceMissing {
                        importer: importer.to_owned(),
                        dependency: reference.module.to_owned(),
                    }
                })?;
                let checked_members = checked_members(&module.ast.definitions)
                    .filter_map(|member| Some((member.name()?, member)))
                    .collect();
                entry.insert(DependencyModule {
                    source: ModuleSource::new(
                        module,
                        &lowering.project.built,
                        Some(&lowering.project.root),
                        lowering.intrinsics,
                        lowering.no_dev_dependencies,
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
) -> Result<(), CompileProjectError> {
    for runtime in used_stdlib_runtimes {
        let file = runtime_file(*runtime);
        match output.entry(file.module_name.to_owned()) {
            Entry::Occupied(entry) => {
                return Err(CompileProjectError::ReservedRuntimeModuleName {
                    module_name: entry.key().clone(),
                });
            }
            Entry::Vacant(entry) => {
                entry.insert(file.source.to_owned());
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
