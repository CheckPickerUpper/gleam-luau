use std::{
    cell::{OnceCell, RefCell},
    collections::{BTreeMap, BTreeSet, HashSet, btree_map::Entry},
};

use camino::Utf8Path;
use ecow::EcoString;
use gleam_core::{
    ast::{Publicity, TypedDefinitions, TypedFunction, TypedModuleConstant},
    build::{Built, Module},
    type_::Environment,
};
use src_span::SrcSpan;

use super::{
    roblox_intrinsic::{IntrinsicDeclaration, RobloxIntrinsicIndex, emits_intrinsic_member},
    shared_runtime::RuntimeFunction,
    stdlib_runtime::StdlibRuntimeModule,
    syntax::quote_string,
};
use crate::{
    NativeRequire,
    variant_layout::{VariantFieldKey, variant_field_keys},
};

pub(super) const MEMBERS_TABLE: &str = "gleam_members";
pub(super) const IMPORTS_TABLE: &str = "gleam_imports";
const MEMBER_LOCAL_PREFIX: &str = "gleam_member_";
const IMPORT_LOCAL_PREFIX: &str = "gleam_import_";
const MAX_DIRECT_MODULE_LOCALS: usize = 140;
const MAX_LUAU_REGISTERS: usize = 255;
const MAX_CHUNK_RUNTIME_LOCALS: usize = 58;
pub(super) const CHUNK_CONSTANTS: &str = "gleam_chunk_constants";
pub(super) const OUTLINED_FUNCTIONS: &str = "gleam_outlined";
pub(super) const MAX_SYNTAX_DEPTH: usize = 20;
pub(super) const MAX_DIRECT_FUNCTION_PARAMS: usize = 120;
pub(super) const MAX_DIRECT_TAIL_LOOP_ARITY: usize = 40;
pub(super) const MAX_DIRECT_CALL_ARGS: usize = 120;
pub(super) const MAX_INLINE_EXPR_DEPTH: usize = 32;

#[doc = "Whether lowering can bind this many Luau parameters without spilling them."]
#[must_use]
pub const fn supports_direct_function_arity(parameter_count: usize) -> bool {
    parameter_count <= MAX_DIRECT_FUNCTION_PARAMS
}

#[derive(Clone)]
pub(super) struct ExportedConstructor<'module> {
    pub(super) name: &'module str,
    pub(super) field_keys: Vec<VariantFieldKey<'module>>,
}

#[derive(Clone, Copy)]
pub(super) enum ExportedTypeSelection<'a> {
    AllPublic,
    Named(&'a BTreeSet<String>),
}

pub(super) fn collect_exported_constructors<'module>(
    module: &'module Module,
    selection: ExportedTypeSelection<'_>,
) -> Vec<ExportedConstructor<'module>> {
    module
        .ast
        .definitions
        .custom_types
        .iter()
        .filter(|custom_type| {
            custom_type.publicity.is_public()
                && !custom_type.opaque
                && match selection {
                    ExportedTypeSelection::AllPublic => true,
                    ExportedTypeSelection::Named(names) => {
                        names.contains(custom_type.name.as_str())
                    }
                }
        })
        .flat_map(|custom_type| {
            custom_type
                .constructors
                .iter()
                .map(|constructor| ExportedConstructor {
                    name: constructor.name.as_str(),
                    field_keys: variant_field_keys(
                        constructor.arguments.iter().map(|argument| {
                            argument.label.as_ref().map(|(_, label)| label.as_str())
                        }),
                    ),
                })
        })
        .collect()
}

pub(super) enum FunctionParameterForm {
    Direct { header: String, names: Vec<String> },
    Varargs,
}

pub(super) fn function_parameter_header(form: &FunctionParameterForm) -> &str {
    match form {
        FunctionParameterForm::Direct { header, .. } => header,
        FunctionParameterForm::Varargs => "...",
    }
}

#[derive(Clone, Copy)]
pub(super) enum MemberBindingStrategy {
    DirectLocals,
    MembersTable,
}

pub(super) fn member_slot(strategy: MemberBindingStrategy, name: &str) -> String {
    match strategy {
        MemberBindingStrategy::DirectLocals => format!("{MEMBER_LOCAL_PREFIX}{name}"),
        MemberBindingStrategy::MembersTable => format!("{MEMBERS_TABLE}[{}]", quote_string(name)),
    }
}

#[derive(Clone, Copy)]
pub(super) enum ImportBinding {
    Local(usize),
    ImportsTable,
}

struct ModuleLocalBudget {
    member_binding: MemberBindingStrategy,
    import_local_limit: usize,
}

#[derive(Clone, Copy)]
struct ModuleBudgetInput {
    total_members: usize,
    max_constant_registers: usize,
}

fn select_module_local_budget(input: ModuleBudgetInput) -> ModuleLocalBudget {
    let local_limit = MAX_DIRECT_MODULE_LOCALS.min(
        MAX_LUAU_REGISTERS
            .saturating_sub(MAX_CHUNK_RUNTIME_LOCALS)
            .saturating_sub(input.max_constant_registers),
    );
    if input.total_members <= local_limit {
        return ModuleLocalBudget {
            member_binding: MemberBindingStrategy::DirectLocals,
            import_local_limit: local_limit.saturating_sub(input.total_members),
        };
    }
    ModuleLocalBudget {
        member_binding: MemberBindingStrategy::MembersTable,
        import_local_limit: local_limit.saturating_sub(1),
    }
}

pub(super) struct ModuleImportLocals<'module> {
    limit: usize,
    pub(super) assigned: BTreeMap<&'module str, usize>,
}

pub(super) struct LuauMember<'module> {
    pub(super) name: &'module str,
    pub(super) publicity: Publicity,
    pub(super) body: LuauMemberBody<'module>,
    pub(super) references: BTreeSet<MemberReference<'module>>,
    pub(super) runtime_functions: BTreeSet<RuntimeFunction>,
    pub(super) stdlib_runtimes: BTreeSet<StdlibRuntimeModule>,
    pub(super) external_luau_modules: BTreeSet<NativeRequire>,
}

pub(super) enum LuauMemberBody<'module> {
    Function {
        parameters: String,
        body: LuauFunctionBody<'module>,
    },
    Constant {
        initializer: String,
        order: usize,
    },
}

pub(super) fn member_chunk_constants<'a>(member: &'a LuauMember<'_>) -> &'a [String] {
    match &member.body {
        LuauMemberBody::Function {
            body: LuauFunctionBody::Statements {
                chunk_constants, ..
            },
            ..
        } => chunk_constants,
        LuauMemberBody::Function {
            body: LuauFunctionBody::ExternalModuleExport { .. },
            ..
        }
        | LuauMemberBody::Constant { .. } => &[],
    }
}

pub(super) fn member_outlined_functions<'a>(member: &'a LuauMember<'_>) -> &'a [String] {
    match &member.body {
        LuauMemberBody::Function {
            body:
                LuauFunctionBody::Statements {
                    outlined_functions, ..
                },
            ..
        } => outlined_functions,
        LuauMemberBody::Function {
            body: LuauFunctionBody::ExternalModuleExport { .. },
            ..
        }
        | LuauMemberBody::Constant { .. } => &[],
    }
}

#[derive(Clone, Copy)]
pub(super) enum CheckedMember<'module> {
    Function(&'module TypedFunction),
    Constant {
        definition: &'module TypedModuleConstant,
        order: usize,
    },
}

pub(super) fn checked_member_name(member: CheckedMember<'_>) -> Option<&str> {
    match member {
        CheckedMember::Function(function) => function.name.as_ref().map(|(_, name)| name.as_str()),
        CheckedMember::Constant { definition, .. } => Some(&definition.name),
    }
}

pub(super) fn checked_member_location(member: CheckedMember<'_>) -> SrcSpan {
    match member {
        CheckedMember::Function(function) => function.location,
        CheckedMember::Constant { definition, .. } => definition.location,
    }
}

pub(super) fn checked_members(
    definitions: &TypedDefinitions,
) -> impl Iterator<Item = CheckedMember<'_>> {
    definitions
        .functions
        .iter()
        .filter(|function| {
            function
                .external_javascript
                .as_ref()
                .is_none_or(|(specifier, target, _)| {
                    emits_intrinsic_member(IntrinsicDeclaration {
                        specifier: specifier.as_str(),
                        target: target.as_str(),
                        arity: function.arguments.len(),
                        return_type: function.return_type.as_ref(),
                    })
                })
        })
        .map(CheckedMember::Function)
        .chain(
            definitions
                .constants
                .iter()
                .enumerate()
                .map(|(order, definition)| CheckedMember::Constant { definition, order }),
        )
}

pub(super) enum LuauFunctionBody<'module> {
    Statements {
        body: String,
        chunk_constants: Vec<String>,
        outlined_functions: Vec<String>,
    },
    ExternalModuleExport {
        require_argument: String,
        export_name: &'module str,
    },
}

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub(super) enum MemberKind {
    Function,
    Constant,
}

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub(super) struct MemberReference<'module> {
    pub(super) module: &'module str,
    pub(super) name: &'module str,
    pub(super) kind: MemberKind,
}

pub(super) struct ModuleSource<'module> {
    pub(super) module: &'module Module,
    pub(super) checked: &'module Built,
    pub(super) project_root: Option<&'module Utf8Path>,
    pub(super) intrinsics: &'module RobloxIntrinsicIndex<'module>,
    pub(super) no_dev_dependencies: &'module HashSet<EcoString>,
    pub(super) case_environment: OnceCell<Environment<'module>>,
    pub(super) member_binding: MemberBindingStrategy,
    pub(super) import_locals: RefCell<ModuleImportLocals<'module>>,
}

impl<'module> ModuleSource<'module> {
    pub(super) fn new(
        module: &'module Module,
        checked: &'module Built,
        project_root: Option<&'module Utf8Path>,
        intrinsics: &'module RobloxIntrinsicIndex<'module>,
        no_dev_dependencies: &'module HashSet<EcoString>,
        max_constant_registers: usize,
    ) -> Self {
        let definitions = &module.ast.definitions;
        let total_members = definitions
            .functions
            .len()
            .saturating_add(definitions.constants.len());
        let budget = select_module_local_budget(ModuleBudgetInput {
            total_members,
            max_constant_registers,
        });
        Self {
            module,
            checked,
            project_root,
            intrinsics,
            no_dev_dependencies,
            case_environment: OnceCell::new(),
            member_binding: budget.member_binding,
            import_locals: RefCell::new(ModuleImportLocals {
                limit: budget.import_local_limit,
                assigned: BTreeMap::new(),
            }),
        }
    }

    pub(super) fn resolve_import(&self, module: &'module str) -> ImportBinding {
        let mut locals = self.import_locals.borrow_mut();
        let next_index = locals.assigned.len();
        let limit = locals.limit;
        match locals.assigned.entry(module) {
            Entry::Occupied(entry) => ImportBinding::Local(*entry.get()),
            Entry::Vacant(entry) if next_index < limit => {
                entry.insert(next_index);
                ImportBinding::Local(next_index)
            }
            Entry::Vacant(_) => ImportBinding::ImportsTable,
        }
    }
}

pub(super) struct EmittedModule<'module> {
    pub(super) source: String,
    pub(super) references: BTreeSet<MemberReference<'module>>,
    pub(super) runtime_functions: BTreeSet<RuntimeFunction>,
    pub(super) stdlib_runtimes: BTreeSet<StdlibRuntimeModule>,
    pub(super) external_luau_modules: BTreeSet<NativeRequire>,
}

pub(super) fn module_package<'a>(
    module: &'a Module,
    checked: &'a Built,
    target_module: &str,
) -> Option<&'a str> {
    if target_module == module.name.as_str() {
        return Some(module.ast.type_info.package.as_str());
    }
    checked
        .module_interfaces
        .get(target_module)
        .map(|interface| interface.package.as_str())
}

pub(super) fn import_local_name(index: usize) -> String {
    format!("{IMPORT_LOCAL_PREFIX}{index}")
}

pub(super) fn chunk_constant_slot(member: &str, index: usize) -> String {
    format!(
        "{CHUNK_CONSTANTS}[{}]",
        quote_string(&format!("{member}:{index}"))
    )
}

pub(super) fn outlined_function_slot(member: &str, index: usize) -> String {
    format!(
        "{OUTLINED_FUNCTIONS}[{}]",
        quote_string(&format!("{member}__{index}"))
    )
}
