use std::collections::{BTreeMap, BTreeSet};

use crate::CompileModuleError;

use super::{
    module_model::{
        CHUNK_CONSTANTS, EmittedModule, ExportedConstructor, IMPORTS_TABLE, LuauFunctionBody,
        LuauMember, LuauMemberBody, MEMBERS_TABLE, MemberBindingStrategy, MemberReference,
        OUTLINED_FUNCTIONS, chunk_constant_slot, import_local_name, member_chunk_constants,
        member_outlined_functions, member_slot, outlined_function_slot,
    },
    module_require::{
        GleamRequire, LuauRequireStyle, find_folder_file_stem, render_gleam_require_argument,
    },
    shared_runtime::{
        ExportScope, RuntimeEmission, RuntimeFunction, expand_runtime_dependencies,
        export_scope_includes, render_runtime_function, render_shared_runtime_imports,
        runtime_emission_for,
    },
    syntax::{
        FunctionLiteral, LuauCall, quote_string, render_function_literal, render_single_value_call,
    },
    variant_representation::render_exported_constructor,
};

#[derive(Clone, Copy)]
struct MemberInitializer<'a> {
    slot: &'a str,
    initializer: &'a str,
}

#[derive(Clone, Copy)]
struct ModuleFunctionSpec<'a> {
    slot: &'a str,
    parameters: &'a str,
    body: &'a LuauFunctionBody<'a>,
}

pub(super) fn render_module<'module>(
    module_name: &str,
    members: &[LuauMember<'module>],
    constructors: &[ExportedConstructor<'module>],
    member_binding: MemberBindingStrategy,
    import_locals: &BTreeMap<&'module str, usize>,
    exports: ExportScope,
    require_style: LuauRequireStyle,
) -> Result<EmittedModule<'module>, CompileModuleError> {
    refuse_folder_file_module_name(module_name)?;
    let references = members
        .iter()
        .flat_map(|member| member.references.iter().copied())
        .collect();
    let stdlib_runtimes = members
        .iter()
        .flat_map(|member| member.stdlib_runtimes.iter().copied())
        .collect();
    let external_luau_modules = members
        .iter()
        .flat_map(|member| member.external_luau_modules.iter().cloned())
        .collect();
    let mut source = String::new();
    render_imports(
        module_name,
        import_locals,
        &references,
        require_style,
        &mut source,
    );
    let mut used_runtime_functions = members
        .iter()
        .flat_map(|member| member.runtime_functions.iter().copied())
        .collect::<BTreeSet<_>>();
    if !constructors.is_empty() {
        used_runtime_functions.insert(RuntimeFunction::VariantMeta);
    }
    let runtime_functions = expand_runtime_dependencies(&used_runtime_functions);
    match runtime_emission_for(exports) {
        RuntimeEmission::Inline => {
            for &function in &runtime_functions {
                source.push_str(&render_runtime_function(function));
            }
        }
        RuntimeEmission::SharedModule => {
            source.push_str(&render_shared_runtime_imports(
                module_name,
                &used_runtime_functions,
                require_style,
            ));
        }
    }
    render_member_initializers(members, member_binding, &mut source);

    source.push_str("return {\n");
    for member in members {
        if export_scope_includes(exports, member.publicity) {
            source.push_str("    [");
            source.push_str(&quote_string(member.name));
            source.push_str("] = ");
            source.push_str(&member_slot(member_binding, member.name));
            source.push_str(",\n");
        }
    }
    for constructor in constructors {
        source.push_str("    [");
        source.push_str(&quote_string(constructor.name));
        source.push_str("] = ");
        source.push_str(&render_exported_constructor(constructor));
        source.push_str(",\n");
    }
    source.push_str("}\n");
    Ok(EmittedModule {
        source,
        references,
        runtime_functions,
        stdlib_runtimes,
        external_luau_modules,
    })
}

/// Refuses a module whose last segment is a folder file stem, such as `x/init`: its file
/// would be its folder's own, so it would stand for the module `x` instead. Every module that
/// gets a Luau file is rendered here, from the project or a dependency, so none gets past. A
/// dependency module that exports only types is never rendered and gets no file.
///
/// # Errors
///
/// Returns [`CompileModuleError::ModuleNamedFolderFile`] naming the module and the stem.
fn refuse_folder_file_module_name(module_name: &str) -> Result<(), CompileModuleError> {
    let last_segment = match module_name.rsplit_once('/') {
        Some((_, last_segment)) => last_segment,
        None => module_name,
    };
    match find_folder_file_stem(last_segment) {
        Some(stem) => Err(CompileModuleError::ModuleNamedFolderFile {
            module_name: module_name.to_owned(),
            stem,
        }),
        None => Ok(()),
    }
}

fn render_member_initializers(
    members: &[LuauMember<'_>],
    member_binding: MemberBindingStrategy,
    source: &mut String,
) {
    match member_binding {
        MemberBindingStrategy::DirectLocals => {
            if !members.is_empty() {
                for member in members {
                    source.push_str("local ");
                    source.push_str(&member_slot(member_binding, member.name));
                    source.push('\n');
                }
                source.push('\n');
            }
        }
        MemberBindingStrategy::MembersTable => {
            source.push_str("local ");
            source.push_str(MEMBERS_TABLE);
            source.push_str(" = {}\n\n");
        }
    }
    if members
        .iter()
        .any(|member| !member_chunk_constants(member).is_empty())
    {
        source.push_str("local ");
        source.push_str(CHUNK_CONSTANTS);
        source.push_str(" = {}\n\n");
    }
    if members
        .iter()
        .any(|member| !member_outlined_functions(member).is_empty())
    {
        source.push_str("local ");
        source.push_str(OUTLINED_FUNCTIONS);
        source.push_str(" = {}\n\n");
    }

    let mut constants = Vec::new();
    for member in members {
        render_member_outlined_functions(member, source);
        let slot = member_slot(member_binding, member.name);
        match &member.body {
            LuauMemberBody::Function { parameters, body } => {
                source.push_str(&render_module_function(ModuleFunctionSpec {
                    slot: &slot,
                    parameters,
                    body,
                }));
            }
            LuauMemberBody::Constant { initializer, order } => {
                constants.push((order, slot, initializer));
            }
        }
    }

    // Gleam orders constants by dependency. Function values are ready for constant initializers.
    constants.sort_unstable_by_key(|(order, _, _)| *order);
    for (_, slot, initializer) in constants {
        render_initializer(
            source,
            MemberInitializer {
                slot: &slot,
                initializer,
            },
        );
    }
    for member in members {
        for (index, initializer) in member_chunk_constants(member).iter().enumerate() {
            let slot = chunk_constant_slot(member.name, index);
            render_initializer(
                source,
                MemberInitializer {
                    slot: &slot,
                    initializer,
                },
            );
        }
    }
}

fn render_member_outlined_functions(member: &LuauMember<'_>, source: &mut String) {
    for (index, function_literal) in member_outlined_functions(member).iter().enumerate() {
        let slot = outlined_function_slot(member.name, index);
        source.push_str(&slot);
        source.push_str(" = ");
        source.push_str(function_literal);
        source.push_str("\n\n");
    }
}

fn render_initializer(source: &mut String, assignment: MemberInitializer<'_>) {
    source.push_str(assignment.slot);
    source.push_str(" = ");
    source.push_str(assignment.initializer);
    source.push('\n');
}

fn render_module_function(spec: ModuleFunctionSpec<'_>) -> String {
    match spec.body {
        LuauFunctionBody::Statements { body, .. } => {
            let implementation = render_function_literal(FunctionLiteral {
                parameters: spec.parameters,
                body,
            });
            format!("{} = {implementation}\n\n", spec.slot)
        }
        LuauFunctionBody::ExternalModuleExport {
            require_argument,
            export_name,
        } => format!(
            concat!(
                "do\n",
                "    local gleam_external = require({require_argument})[{export}]\n",
                "    {slot} = function({parameters})\n",
                "        return {call}\n",
                "    end\n",
                "end\n\n",
            ),
            require_argument = require_argument,
            export = quote_string(export_name),
            slot = spec.slot,
            parameters = spec.parameters,
            call = render_single_value_call(LuauCall {
                function: "gleam_external",
                arguments: spec.parameters,
            }),
        ),
    }
}

fn render_imports(
    module_name: &str,
    import_locals: &BTreeMap<&str, usize>,
    references: &BTreeSet<MemberReference<'_>>,
    require_style: LuauRequireStyle,
    source: &mut String,
) {
    let direct_imports = import_locals
        .iter()
        .map(|(&module, &index)| (index, module))
        .collect::<BTreeMap<_, _>>();
    let table_modules = references
        .iter()
        .map(|reference| reference.module)
        .filter(|&module| module != module_name && !import_locals.contains_key(module))
        .collect::<BTreeSet<_>>();
    if direct_imports.is_empty() && table_modules.is_empty() {
        return;
    }

    let require_of = |target_module_name| {
        render_gleam_require_argument(
            require_style,
            &GleamRequire {
                importer_module_name: module_name,
                target_module_name,
            },
        )
    };
    if !direct_imports.is_empty() {
        for (index, module) in direct_imports {
            let require_argument = require_of(module);
            source.push_str("local ");
            source.push_str(&import_local_name(index));
            source.push_str(" = require(");
            source.push_str(&require_argument);
            source.push_str(")\n");
        }
        source.push('\n');
    }
    if table_modules.is_empty() {
        return;
    }

    source.push_str("local ");
    source.push_str(IMPORTS_TABLE);
    source.push_str(" = {\n");
    for module in table_modules {
        let require_argument = require_of(module);
        source.push_str("    [");
        source.push_str(&quote_string(module));
        source.push_str("] = require(");
        source.push_str(&require_argument);
        source.push_str("),\n");
    }
    source.push_str("}\n\n");
}
