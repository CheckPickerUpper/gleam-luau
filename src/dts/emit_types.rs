use std::collections::{BTreeMap, BTreeSet, VecDeque, btree_map::Entry};
use std::sync::Arc;

use ecow::EcoString;
use gleam_core::type_::{ModuleInterface, Opaque, Type, TypeVar};

use super::{
    emit_stdlib_types::{
        ALL_BUILTIN_HELPERS, BuiltinHelper, HELPER_DICT, HELPER_LIST, HELPER_OPTION, HELPER_RESULT,
        HELPER_SET, PreludeOrStdlibType, ResolvedHelper, build_resolved_helper,
        classify_prelude_or_stdlib_type, render_helper_declaration,
    },
    generic_scope::{
        FreeGenericFallback, GenericResolution, GenericScope, SubstitutedType, TypeSubstitution,
        TypeVariance, contains_unresolved_erased_instance, format_generic_list,
        invariant_resolution, render_free_generic, type_contains_unresolved_generic,
    },
    roblox_types::{
        RobloxGlobalAlias, RobloxGlobalReference, RobloxTypeMapping, TsParameter,
        class_token_fields, classify_roblox_type, format_ts_parameter, parameter_optionality,
        resolve_roblox_instance_class, trailing_yield_start_in,
    },
    ts_identifiers::{NamedTypeReference, QualifiedTypeName, claim_unique_name},
};
use crate::luau::{RuntimeDeclarationExport, SHARED_RUNTIME_MODULE};

#[derive(Clone, Copy)]
enum TypePosition {
    Value,
    Return,
}

#[derive(Clone, Copy)]
enum TypeRenderContext {
    FunctionSignature,
    GenericTypeDefinition,
}

#[derive(Clone, Copy)]
pub(super) struct TypeRenderMode {
    position: TypePosition,
    context: TypeRenderContext,
    variance: TypeVariance,
}

impl TypeRenderMode {
    pub(super) const GENERIC_DEFINITION: Self = Self {
        position: TypePosition::Value,
        context: TypeRenderContext::GenericTypeDefinition,
        variance: TypeVariance::Covariant,
    };
    pub(super) const FUNCTION_PARAMETER: Self = Self {
        position: TypePosition::Value,
        context: TypeRenderContext::FunctionSignature,
        variance: TypeVariance::Contravariant,
    };
    pub(super) const FUNCTION_RETURN: Self = Self {
        position: TypePosition::Return,
        context: TypeRenderContext::FunctionSignature,
        variance: TypeVariance::Covariant,
    };
    pub(super) const SIGNATURE_VALUE: Self = Self {
        position: TypePosition::Value,
        context: TypeRenderContext::FunctionSignature,
        variance: TypeVariance::Covariant,
    };

    const fn as_value(self) -> Self {
        Self {
            position: TypePosition::Value,
            context: self.context,
            variance: self.variance,
        }
    }

    const fn as_return(self) -> Self {
        Self {
            position: TypePosition::Return,
            context: self.context,
            variance: self.variance,
        }
    }

    const fn flip_for_parameter(self) -> Self {
        Self {
            position: TypePosition::Value,
            context: self.context,
            variance: self.variance.flip(),
        }
    }

    const fn invariant_value(self) -> Self {
        Self {
            position: TypePosition::Value,
            context: self.context,
            variance: TypeVariance::Invariant,
        }
    }
}

pub(super) struct PendingInline {
    pub(super) module: String,
    pub(super) name: String,
    pub(super) alias: String,
    pub(super) observed_arity: usize,
}

pub(super) struct OwnModuleDeclarations<'a> {
    pub(super) own_types: BTreeSet<&'a str>,
    pub(super) local_declared_names: BTreeSet<&'a str>,
}

pub(super) struct TypeEmitterOutputs {
    pub(super) runtime_exports: BTreeSet<RuntimeDeclarationExport>,
    pub(super) referenced_dependency_types: BTreeMap<EcoString, BTreeSet<EcoString>>,
    pub(super) roblox_global_aliases: BTreeMap<String, RobloxGlobalAlias>,
}

/// Context required to emit TypeScript `.d.ts` declarations for one Gleam module.
pub(super) struct ModuleDtsContext<'a> {
    /// Gleam module name whose declarations are emitted.
    pub(super) module_name: &'a str,
    /// All module interfaces available in the checked project for expanding external types.
    pub(super) module_interfaces: &'a imbl::HashMap<EcoString, ModuleInterface>,
    /// Root `src/` module names that have sibling `.d.ts` files exporting all public types.
    pub(super) root_dts_modules: &'a BTreeSet<String>,
    /// Dependency modules and the specific public non-opaque custom types exported by their `.d.ts`.
    pub(super) dependency_dts_types: &'a BTreeMap<String, BTreeSet<String>>,
}

pub(super) struct TypeEmitter<'a> {
    context: &'a ModuleDtsContext<'a>,
    own_types: BTreeSet<&'a str>,
    local_declared_names: BTreeSet<&'a str>,
    reserved_type_names: BTreeSet<String>,
    helpers: BTreeMap<BuiltinHelper, ResolvedHelper>,
    imports: BTreeMap<String, BTreeMap<String, String>>,
    roblox_global_aliases: BTreeMap<String, RobloxGlobalAlias>,
    inlined_aliases: BTreeMap<(String, String), String>,
    pending_inlines: VecDeque<PendingInline>,
    referenced_dependency_types: BTreeMap<EcoString, BTreeSet<EcoString>>,
    used_aliases: BTreeSet<String>,
}

impl<'a> TypeEmitter<'a> {
    pub(super) fn new(
        context: &'a ModuleDtsContext<'a>,
        declarations: OwnModuleDeclarations<'a>,
    ) -> Self {
        let reserved_type_names = declarations
            .local_declared_names
            .iter()
            .copied()
            .map(str::to_owned)
            .collect::<BTreeSet<_>>();
        let used_aliases = ALL_BUILTIN_HELPERS
            .iter()
            .map(|helper| helper.default_name.to_owned())
            .chain(reserved_type_names.iter().cloned())
            .collect();
        Self {
            context,
            own_types: declarations.own_types,
            local_declared_names: declarations.local_declared_names,
            reserved_type_names,
            helpers: BTreeMap::new(),
            imports: BTreeMap::new(),
            roblox_global_aliases: BTreeMap::new(),
            inlined_aliases: BTreeMap::new(),
            pending_inlines: VecDeque::new(),
            referenced_dependency_types: BTreeMap::new(),
            used_aliases,
        }
    }

    pub(super) fn reserved_type_names(&self) -> &BTreeSet<String> {
        &self.reserved_type_names
    }

    pub(super) fn module_interfaces(&self) -> &'a imbl::HashMap<EcoString, ModuleInterface> {
        self.context.module_interfaces
    }

    pub(super) fn register_list_helper(&mut self) {
        self.ensure_helper(HELPER_LIST);
    }

    pub(super) fn register_option_helper(&mut self) {
        self.ensure_helper(HELPER_OPTION);
    }

    pub(super) fn register_result_helper(&mut self) {
        self.ensure_helper(HELPER_RESULT);
    }

    pub(super) fn into_outputs(self) -> TypeEmitterOutputs {
        let runtime_exports = self
            .helpers
            .keys()
            .filter_map(|helper| helper.runtime_export)
            .collect();
        TypeEmitterOutputs {
            runtime_exports,
            referenced_dependency_types: self.referenced_dependency_types,
            roblox_global_aliases: self.roblox_global_aliases,
        }
    }

    pub(super) fn render_type(
        &mut self,
        type_: &Type,
        mode: TypeRenderMode,
        scope: &GenericScope,
    ) -> String {
        self.render_type_with_resolution(
            type_,
            mode,
            GenericResolution::Scope {
                substitution: TypeSubstitution::Empty,
                scope,
            },
        )
    }

    pub(super) fn render_type_with_substituted_scope(
        &mut self,
        target: SubstitutedType<'_>,
        mode: TypeRenderMode,
        scope: &GenericScope,
    ) -> String {
        self.render_type_with_resolution(
            target.type_,
            mode,
            GenericResolution::Scope {
                substitution: target.substitution,
                scope,
            },
        )
    }

    pub(super) fn render_type_with_substitution(
        &mut self,
        target: SubstitutedType<'_>,
        mode: TypeRenderMode,
        fallback: FreeGenericFallback,
    ) -> String {
        self.render_type_with_resolution(
            target.type_,
            mode,
            GenericResolution::Free {
                substitution: target.substitution,
                fallback,
            },
        )
    }

    fn render_type_with_resolution(
        &mut self,
        type_: &Type,
        mode: TypeRenderMode,
        resolution: GenericResolution<'_>,
    ) -> String {
        match type_ {
            Type::Var { type_ } => match &*type_.borrow() {
                TypeVar::Link { type_ } => {
                    self.render_type_with_resolution(type_, mode, resolution)
                }
                TypeVar::Generic { id } => self.render_generic_variable(*id, mode, resolution),
                TypeVar::Unbound { .. } => "unknown".to_owned(),
            },
            Type::Tuple { elements } => {
                let element_mode = mode.as_value();
                let rendered = elements
                    .iter()
                    .map(|element| {
                        self.render_type_with_resolution(element, element_mode, resolution)
                    })
                    .collect::<Vec<_>>();
                format!("readonly [{}]", rendered.join(", "))
            }
            Type::Fn { arguments, return_ } => self.render_function_type(
                arguments,
                return_,
                mode,
                invariant_resolution(resolution),
            ),
            Type::Named {
                publicity,
                package,
                module,
                name,
                arguments,
                inferred_variant: _,
            } => self.render_named_type(
                &NamedTypeReference {
                    package: package.as_str(),
                    module: module.as_str(),
                    name: name.as_str(),
                    publicity: *publicity,
                    arguments,
                },
                mode,
                resolution,
            ),
        }
    }

    fn render_generic_variable(
        &mut self,
        id: u64,
        mode: TypeRenderMode,
        resolution: GenericResolution<'_>,
    ) -> String {
        match resolution {
            GenericResolution::Scope {
                substitution,
                scope,
            } => match substitution.get(id) {
                Some(bound) => self.render_type_with_resolution(
                    bound.type_,
                    mode,
                    GenericResolution::Scope {
                        substitution: bound.substitution,
                        scope,
                    },
                ),
                None => scope
                    .name_for_id(id)
                    .map_or_else(|| "unknown".to_owned(), str::to_owned),
            },
            GenericResolution::Free {
                substitution,
                fallback,
            } => match substitution.get(id) {
                Some(bound) => self.render_type_with_resolution(
                    bound.type_,
                    mode,
                    GenericResolution::Free {
                        substitution: bound.substitution,
                        fallback,
                    },
                ),
                None => render_free_generic(fallback).to_owned(),
            },
        }
    }

    pub(super) fn pop_pending_inline(&mut self) -> Option<PendingInline> {
        self.pending_inlines.pop_front()
    }

    pub(super) fn imports(&self) -> &BTreeMap<String, BTreeMap<String, String>> {
        &self.imports
    }

    pub(super) fn render_helpers(&self) -> Vec<String> {
        let dict_name = self
            .helpers
            .get(&HELPER_DICT)
            .map_or(HELPER_DICT.default_name, |resolved| {
                resolved.ts_name.as_str()
            });
        self.helpers
            .iter()
            .map(|(helper, resolved)| render_helper_declaration(helper.kind, resolved, dict_name))
            .collect()
    }

    fn render_function_type(
        &mut self,
        arguments: &[Arc<Type>],
        return_: &Type,
        mode: TypeRenderMode,
        resolution: GenericResolution<'_>,
    ) -> String {
        let argument_refs = arguments.iter().map(Arc::as_ref).collect::<Vec<_>>();
        let optional_yield_start =
            trailing_yield_start_in(&argument_refs, resolution.substitution());
        let parameter_mode = mode.flip_for_parameter();
        let rendered_parameters = arguments
            .iter()
            .enumerate()
            .map(|(index, argument)| {
                let name = format!("arg{index}");
                let rendered_type =
                    self.render_type_with_resolution(argument, parameter_mode, resolution);
                format_ts_parameter(&TsParameter {
                    name: &name,
                    rendered_type: &rendered_type,
                    optionality: parameter_optionality(index, optional_yield_start),
                })
            })
            .collect::<Vec<_>>()
            .join(", ");
        let rendered_return =
            self.render_type_with_resolution(return_, mode.as_return(), resolution);
        format!("({rendered_parameters}) => {rendered_return}")
    }

    fn render_named_type(
        &mut self,
        named: &NamedTypeReference<'_>,
        mode: TypeRenderMode,
        resolution: GenericResolution<'_>,
    ) -> String {
        if let Some(rendered) = self
            .try_render_prelude_or_stdlib_type(named, mode, resolution)
            .or_else(|| self.try_render_roblox_type(named, mode, invariant_resolution(resolution)))
        {
            return rendered;
        }
        if let Some(override_type) =
            invariant_named_erased_override(named.arguments, mode, resolution.substitution())
        {
            return override_type.to_owned();
        }
        let argument_mode = mode.invariant_value();
        let argument_resolution = invariant_resolution(resolution);
        let rendered_arguments = named
            .arguments
            .iter()
            .map(|argument| {
                self.render_type_with_resolution(argument, argument_mode, argument_resolution)
            })
            .collect::<Vec<_>>();
        let ts_name = self.resolve_custom_type_name(named);
        format!("{ts_name}{}", format_generic_list(&rendered_arguments))
    }

    fn resolve_helper_entry(&mut self, helper: BuiltinHelper) -> &ResolvedHelper {
        match self.helpers.entry(helper) {
            Entry::Occupied(entry) => entry.into_mut(),
            Entry::Vacant(entry) => entry.insert(build_resolved_helper(
                helper.default_name,
                &self.local_declared_names,
                &mut self.used_aliases,
            )),
        }
    }

    fn ensure_helper(&mut self, helper: BuiltinHelper) {
        self.resolve_helper_entry(helper);
    }

    fn resolve_helper_name(&mut self, helper: BuiltinHelper) -> String {
        self.resolve_helper_entry(helper).ts_name.clone()
    }

    fn render_helper_type(
        &mut self,
        helper: BuiltinHelper,
        arguments: &[Arc<Type>],
        mode: TypeRenderMode,
        resolution: GenericResolution<'_>,
    ) -> String {
        let name = self.resolve_helper_name(helper);
        if helper.arity == 0 {
            return name;
        }
        let argument_mode = mode.as_value();
        let rendered = (0..helper.arity)
            .map(|index| match arguments.get(index) {
                Some(argument) => {
                    self.render_type_with_resolution(argument, argument_mode, resolution)
                }
                None => "unknown".to_owned(),
            })
            .collect::<Vec<_>>()
            .join(", ");
        format!("{name}<{rendered}>")
    }

    fn try_render_prelude_or_stdlib_type(
        &mut self,
        named: &NamedTypeReference<'_>,
        mode: TypeRenderMode,
        resolution: GenericResolution<'_>,
    ) -> Option<String> {
        let rendered = match classify_prelude_or_stdlib_type(named)? {
            PreludeOrStdlibType::Primitive(ts_name) => ts_name.to_owned(),
            PreludeOrStdlibType::Nil => match mode.position {
                TypePosition::Return => "void".to_owned(),
                TypePosition::Value => "undefined".to_owned(),
            },
            PreludeOrStdlibType::Helper(helper) => {
                self.render_helper_type(helper, named.arguments, mode, resolution)
            }
            PreludeOrStdlibType::SetHelper => {
                self.ensure_helper(HELPER_DICT);
                self.render_helper_type(HELPER_SET, named.arguments, mode, resolution)
            }
        };
        Some(rendered)
    }

    fn try_render_roblox_type(
        &mut self,
        named: &NamedTypeReference<'_>,
        mode: TypeRenderMode,
        resolution: GenericResolution<'_>,
    ) -> Option<String> {
        let mapping = classify_roblox_type(self.context.module_interfaces, named)?;
        let rendered = match mapping {
            RobloxTypeMapping::Enum { name } => {
                let target = format!("Enum.{name}");
                self.resolve_roblox_global_type(RobloxGlobalReference {
                    global_root: "Enum",
                    rendered: &target,
                })
            }
            RobloxTypeMapping::Instance { target } => {
                self.render_roblox_instance(target, mode, resolution.substitution())
            }
            RobloxTypeMapping::Connection => {
                self.resolve_roblox_global_type(RobloxGlobalReference {
                    global_root: "RBXScriptConnection",
                    rendered: "RBXScriptConnection",
                })
            }
            RobloxTypeMapping::Signal { payload } => {
                self.render_roblox_signal(payload, mode, resolution)
            }
            RobloxTypeMapping::Thread => "thread".to_owned(),
            RobloxTypeMapping::Yield => "undefined".to_owned(),
            RobloxTypeMapping::Variant => "unknown".to_owned(),
            RobloxTypeMapping::LuauBuffer => "buffer".to_owned(),
            RobloxTypeMapping::LuauFunction => "(...args: unknown[]) => unknown".to_owned(),
            RobloxTypeMapping::ClassToken { target } => match target {
                Some(target) => {
                    let rendered_target =
                        self.render_type_with_resolution(target, mode.as_value(), resolution);
                    format!(
                        "{{ {}; readonly _gleam_target: {rendered_target} }}",
                        class_token_fields()
                    )
                }
                None => format!("{{ {} }}", class_token_fields()),
            },
            RobloxTypeMapping::Array { element } => {
                self.render_roblox_array(element, mode, resolution)
            }
            RobloxTypeMapping::GlobalType { name } => {
                self.resolve_roblox_global_type(RobloxGlobalReference {
                    global_root: name,
                    rendered: name,
                })
            }
        };
        Some(rendered)
    }

    fn render_roblox_instance(
        &mut self,
        target: Option<&Type>,
        mode: TypeRenderMode,
        substitution: TypeSubstitution<'_>,
    ) -> String {
        if let Some(override_type) = erased_instance_override(target, mode, substitution) {
            return override_type.to_owned();
        }
        let class_name = resolve_roblox_instance_class(target, substitution);
        self.resolve_roblox_global_type(RobloxGlobalReference {
            global_root: &class_name,
            rendered: &class_name,
        })
    }

    fn resolve_roblox_global_type(&mut self, reference: RobloxGlobalReference<'_>) -> String {
        if !self.local_declared_names.contains(reference.global_root) {
            return reference.rendered.to_owned();
        }
        let alias = format!("_GleamRoblox_{}", reference.rendered.replace('.', "_"));
        self.register_roblox_global_alias(
            alias.clone(),
            RobloxGlobalAlias {
                type_parameters: "",
                target: reference.rendered.to_owned(),
            },
        );
        alias
    }

    /// A frozen Luau array reads as `ReadonlyArray`, under an alias when the module declares a
    /// type of that name.
    fn render_roblox_array(
        &mut self,
        element: Option<&Type>,
        mode: TypeRenderMode,
        resolution: GenericResolution<'_>,
    ) -> String {
        let rendered_element = match element {
            Some(element) => self.render_type_with_resolution(element, mode.as_value(), resolution),
            None => "unknown".to_owned(),
        };
        if !self.local_declared_names.contains("ReadonlyArray") {
            return format!("ReadonlyArray<{rendered_element}>");
        }
        let alias = "_GleamRoblox_ReadonlyArray";
        self.register_roblox_global_alias(
            alias.to_owned(),
            RobloxGlobalAlias {
                type_parameters: "<T>",
                target: "ReadonlyArray<T>".to_owned(),
            },
        );
        format!("{alias}<{rendered_element}>")
    }

    fn render_roblox_signal(
        &mut self,
        payload: Option<&Type>,
        mode: TypeRenderMode,
        resolution: GenericResolution<'_>,
    ) -> String {
        match (
            payload,
            self.local_declared_names.contains("RBXScriptSignal"),
        ) {
            (Some(payload), true) => {
                let rendered_payload =
                    self.render_type_with_resolution(payload, mode.as_value(), resolution);
                let alias = "_GleamRoblox_RBXScriptSignal";
                self.register_roblox_global_alias(
                    alias.to_owned(),
                    RobloxGlobalAlias {
                        type_parameters: "<T>",
                        target: "RBXScriptSignal<(payload: T) => void>".to_owned(),
                    },
                );
                format!("{alias}<{rendered_payload}>")
            }
            (Some(payload), false) => {
                let rendered_payload =
                    self.render_type_with_resolution(payload, mode.as_value(), resolution);
                format!("RBXScriptSignal<(payload: {rendered_payload}) => void>")
            }
            (None, true) => {
                let alias = "_GleamRoblox_RBXScriptSignal_Void";
                self.register_roblox_global_alias(
                    alias.to_owned(),
                    RobloxGlobalAlias {
                        type_parameters: "",
                        target: "RBXScriptSignal<() => void>".to_owned(),
                    },
                );
                alias.to_owned()
            }
            (None, false) => "RBXScriptSignal<() => void>".to_owned(),
        }
    }

    fn register_roblox_global_alias(&mut self, alias: String, definition: RobloxGlobalAlias) {
        self.used_aliases.insert(alias.clone());
        self.imports
            .entry(SHARED_RUNTIME_MODULE.to_owned())
            .or_default()
            .insert(alias.clone(), alias.clone());
        self.roblox_global_aliases
            .entry(alias)
            .or_insert(definition);
    }

    fn resolve_custom_type_name(&mut self, named: &NamedTypeReference<'_>) -> String {
        let current_module = self.context.module_name;
        if named.module == current_module && self.own_types.contains(named.name) {
            return named.name.to_owned();
        }
        let qualified = QualifiedTypeName {
            module: named.module,
            name: named.name,
        };
        if named.module != current_module && named.publicity.is_public() {
            if self.context.root_dts_modules.contains(named.module) {
                return self.register_import(qualified);
            }
            if is_non_opaque_custom_type(self.context.module_interfaces, qualified) {
                if !dependency_dts_declares_type(self.context.dependency_dts_types, qualified) {
                    self.referenced_dependency_types
                        .entry(EcoString::from(named.module))
                        .or_default()
                        .insert(EcoString::from(named.name));
                }
                return self.register_import(qualified);
            }
        }
        self.register_inline(qualified, named.arguments.len())
    }

    fn register_import(&mut self, qualified: QualifiedTypeName<'_>) -> String {
        let module_imports = self.imports.entry(qualified.module.to_owned()).or_default();
        match module_imports.entry(qualified.name.to_owned()) {
            Entry::Occupied(entry) => entry.get().clone(),
            Entry::Vacant(entry) => {
                let alias = allocate_unique_alias(&mut self.used_aliases, qualified);
                entry.insert(alias.clone());
                alias
            }
        }
    }

    fn register_inline(
        &mut self,
        qualified: QualifiedTypeName<'_>,
        observed_arity: usize,
    ) -> String {
        let key = (qualified.module.to_owned(), qualified.name.to_owned());
        match self.inlined_aliases.entry(key) {
            Entry::Occupied(entry) => entry.get().clone(),
            Entry::Vacant(entry) => {
                let alias = allocate_unique_alias(&mut self.used_aliases, qualified);
                entry.insert(alias.clone());
                self.pending_inlines.push_back(PendingInline {
                    module: qualified.module.to_owned(),
                    name: qualified.name.to_owned(),
                    alias: alias.clone(),
                    observed_arity,
                });
                alias
            }
        }
    }
}

fn erased_instance_override(
    target: Option<&Type>,
    mode: TypeRenderMode,
    substitution: TypeSubstitution<'_>,
) -> Option<&'static str> {
    match mode.context {
        TypeRenderContext::FunctionSignature => None,
        TypeRenderContext::GenericTypeDefinition => {
            let inner = target?;
            if !type_contains_unresolved_generic(SubstitutedType {
                type_: inner,
                substitution,
            }) {
                return None;
            }
            match mode.variance {
                TypeVariance::Covariant => None,
                TypeVariance::Contravariant => Some("never"),
                TypeVariance::Invariant => Some("unknown"),
            }
        }
    }
}

fn invariant_named_erased_override(
    arguments: &[Arc<Type>],
    mode: TypeRenderMode,
    substitution: TypeSubstitution<'_>,
) -> Option<&'static str> {
    match mode.context {
        TypeRenderContext::FunctionSignature => None,
        TypeRenderContext::GenericTypeDefinition => {
            let has_erased_instance = arguments.iter().any(|argument| {
                contains_unresolved_erased_instance(SubstitutedType {
                    type_: argument,
                    substitution,
                })
            });
            if !has_erased_instance {
                return None;
            }
            match mode.variance {
                TypeVariance::Covariant | TypeVariance::Invariant => Some("unknown"),
                TypeVariance::Contravariant => Some("never"),
            }
        }
    }
}

pub(super) fn is_non_opaque_custom_type(
    module_interfaces: &imbl::HashMap<EcoString, ModuleInterface>,
    qualified: QualifiedTypeName<'_>,
) -> bool {
    match module_interfaces
        .get(qualified.module)
        .and_then(|interface| interface.types_value_constructors.get(qualified.name))
    {
        Some(constructors) => match constructors.opaque {
            Opaque::NotOpaque => !constructors.variants.is_empty(),
            Opaque::Opaque => false,
        },
        None => false,
    }
}

fn dependency_dts_declares_type(
    dependency_dts_types: &BTreeMap<String, BTreeSet<String>>,
    qualified: QualifiedTypeName<'_>,
) -> bool {
    match dependency_dts_types.get(qualified.module) {
        Some(types) => types.contains(qualified.name),
        None => false,
    }
}

fn sanitize_module_char(character: char) -> char {
    if character.is_ascii_alphanumeric() || character == '_' {
        return character;
    }
    '_'
}

fn allocate_unique_alias(
    used_aliases: &mut BTreeSet<String>,
    qualified: QualifiedTypeName<'_>,
) -> String {
    let sanitized_module = qualified
        .module
        .chars()
        .map(sanitize_module_char)
        .collect::<String>();
    claim_unique_name(
        used_aliases,
        format!("_{sanitized_module}__{}", qualified.name),
    )
}
