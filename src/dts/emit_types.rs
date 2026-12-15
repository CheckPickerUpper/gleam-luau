use std::collections::{BTreeMap, BTreeSet, VecDeque, btree_map::Entry};
use std::sync::Arc;

use gleam_core::{
    ast::Publicity,
    type_::{Type, TypeVar, is_prelude_module},
};

use super::ModuleDtsContext;

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
enum BuiltinHelperKind {
    BitArray,
    UtfCodepoint,
    List,
    Result,
    Option,
    Dict,
    Set,
}

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
struct BuiltinHelper {
    kind: BuiltinHelperKind,
    arity: usize,
    default_name: &'static str,
}

#[derive(Clone, Copy)]
enum HelperVisibility {
    Exported,
    Local,
}

struct ResolvedHelper {
    ts_name: String,
    visibility: HelperVisibility,
}

const HELPER_BIT_ARRAY: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::BitArray,
    arity: 0,
    default_name: "GleamBitArray",
};
const HELPER_UTF_CODEPOINT: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::UtfCodepoint,
    arity: 0,
    default_name: "GleamUtfCodepoint",
};
const HELPER_LIST: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::List,
    arity: 1,
    default_name: "GleamList",
};
const HELPER_RESULT: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::Result,
    arity: 2,
    default_name: "GleamResult",
};
const HELPER_OPTION: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::Option,
    arity: 1,
    default_name: "GleamOption",
};
const HELPER_DICT: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::Dict,
    arity: 2,
    default_name: "GleamDict",
};
const HELPER_SET: BuiltinHelper = BuiltinHelper {
    kind: BuiltinHelperKind::Set,
    arity: 1,
    default_name: "GleamSet",
};
const ALL_BUILTIN_HELPERS: [BuiltinHelper; 7] = [
    HELPER_BIT_ARRAY,
    HELPER_UTF_CODEPOINT,
    HELPER_LIST,
    HELPER_RESULT,
    HELPER_OPTION,
    HELPER_DICT,
    HELPER_SET,
];

#[derive(Clone, Copy, PartialEq, Eq)]
pub(super) enum TypePosition {
    Value,
    Return,
}

pub(super) struct PendingInline {
    pub(super) module: String,
    pub(super) name: String,
    pub(super) alias: String,
    pub(super) observed_arity: usize,
}

pub(super) struct GenericScope {
    names_by_id: BTreeMap<u64, String>,
    ordered_names: Vec<String>,
    next_index: usize,
}

impl GenericScope {
    pub(super) fn empty() -> Self {
        Self {
            names_by_id: BTreeMap::new(),
            ordered_names: Vec::new(),
            next_index: 0,
        }
    }

    fn register(&mut self, id: u64, reserved: &BTreeSet<&str>) {
        if let Entry::Vacant(entry) = self.names_by_id.entry(id) {
            let name = next_generic_name(&mut self.next_index, reserved);
            self.ordered_names.push(name.clone());
            entry.insert(name);
        }
    }

    pub(super) fn parameter_names(&self) -> &[String] {
        &self.ordered_names
    }

    pub(super) fn into_parameter_names(self) -> Vec<String> {
        self.ordered_names
    }

    pub(super) fn format_header(&self) -> String {
        format_generic_list(&self.ordered_names)
    }
}

struct NamedTypeRef<'a> {
    package: &'a str,
    module: &'a str,
    name: &'a str,
    publicity: Publicity,
    arguments: &'a [Arc<Type>],
}

#[derive(Clone, Copy)]
struct QualifiedTypeName<'a> {
    module: &'a str,
    name: &'a str,
}

pub(super) struct TypeEmitter<'a> {
    context: &'a ModuleDtsContext<'a>,
    emitted_own_types: BTreeSet<&'a str>,
    helpers: BTreeMap<BuiltinHelper, ResolvedHelper>,
    imports: BTreeMap<String, BTreeMap<String, String>>,
    inlined_aliases: BTreeMap<(String, String), String>,
    pending_inlines: VecDeque<PendingInline>,
    used_aliases: BTreeSet<String>,
}

impl<'a> TypeEmitter<'a> {
    pub(super) fn new(
        context: &'a ModuleDtsContext<'a>,
        emitted_own_types: BTreeSet<&'a str>,
    ) -> Self {
        let used_aliases = ALL_BUILTIN_HELPERS
            .iter()
            .map(|helper| helper.default_name.to_owned())
            .chain(emitted_own_types.iter().map(|name| (*name).to_owned()))
            .collect();
        Self {
            context,
            emitted_own_types,
            helpers: BTreeMap::new(),
            imports: BTreeMap::new(),
            inlined_aliases: BTreeMap::new(),
            pending_inlines: VecDeque::new(),
            used_aliases,
        }
    }

    pub(super) fn emitted_own_types(&self) -> &BTreeSet<&'a str> {
        &self.emitted_own_types
    }

    pub(super) fn render_type(
        &mut self,
        type_: &Type,
        position: TypePosition,
        scope: &GenericScope,
    ) -> String {
        match type_ {
            Type::Var { type_ } => match &*type_.borrow() {
                TypeVar::Link { type_ } => self.render_type(type_, position, scope),
                TypeVar::Generic { id } => scope
                    .names_by_id
                    .get(id)
                    .map_or_else(|| "unknown".to_owned(), Clone::clone),
                TypeVar::Unbound { .. } => "unknown".to_owned(),
            },
            Type::Tuple { elements } => {
                let rendered = elements
                    .iter()
                    .map(|element| self.render_type(element, TypePosition::Value, scope))
                    .collect::<Vec<_>>();
                format!("readonly [{}]", rendered.join(", "))
            }
            Type::Fn { arguments, return_ } => self.render_function_type(arguments, return_, scope),
            Type::Named {
                publicity,
                package,
                module,
                name,
                arguments,
                inferred_variant: _,
            } => self.render_named_type(
                &NamedTypeRef {
                    package: package.as_str(),
                    module: module.as_str(),
                    name: name.as_str(),
                    publicity: *publicity,
                    arguments,
                },
                position,
                scope,
            ),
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
        scope: &GenericScope,
    ) -> String {
        let argument_refs = arguments.iter().map(Arc::as_ref).collect::<Vec<_>>();
        let optional_yield_start = trailing_yield_start(&argument_refs);
        let rendered_params = arguments
            .iter()
            .enumerate()
            .map(|(index, argument)| {
                let name = format!("arg{index}");
                let rendered_type = self.render_type(argument, TypePosition::Value, scope);
                format_ts_parameter(&TsParameter {
                    name: &name,
                    rendered_type: &rendered_type,
                    optionality: parameter_optionality(index, optional_yield_start),
                })
            })
            .collect::<Vec<_>>()
            .join(", ");
        let rendered_return = self.render_type(return_, TypePosition::Return, scope);
        format!("({rendered_params}) => {rendered_return}")
    }

    fn render_named_type(
        &mut self,
        named: &NamedTypeRef<'_>,
        position: TypePosition,
        scope: &GenericScope,
    ) -> String {
        if let Some(rendered) = self
            .try_render_prelude_type(named, position, scope)
            .or_else(|| self.try_render_stdlib_type(named, scope))
            .or_else(|| self.try_render_roblox_type(named, scope))
        {
            return rendered;
        }
        let rendered_args = named
            .arguments
            .iter()
            .map(|argument| self.render_type(argument, TypePosition::Value, scope))
            .collect::<Vec<_>>();
        let ts_name = self.resolve_custom_type_name(named);
        format!("{ts_name}{}", format_generic_list(&rendered_args))
    }

    fn resolve_helper_name(&mut self, helper: BuiltinHelper) -> String {
        match self.helpers.entry(helper) {
            Entry::Occupied(entry) => entry.get().ts_name.clone(),
            Entry::Vacant(entry) => {
                let resolved = build_resolved_helper(
                    helper.default_name,
                    &self.emitted_own_types,
                    &mut self.used_aliases,
                );
                let ts_name = resolved.ts_name.clone();
                entry.insert(resolved);
                ts_name
            }
        }
    }

    fn render_helper_type(
        &mut self,
        helper: BuiltinHelper,
        arguments: &[Arc<Type>],
        scope: &GenericScope,
    ) -> String {
        let name = self.resolve_helper_name(helper);
        if helper.arity == 0 {
            return name;
        }
        let rendered = (0..helper.arity)
            .map(|index| match arguments.get(index) {
                Some(argument) => self.render_type(argument, TypePosition::Value, scope),
                None => "unknown".to_owned(),
            })
            .collect::<Vec<_>>()
            .join(", ");
        format!("{name}<{rendered}>")
    }

    fn try_render_prelude_type(
        &mut self,
        named: &NamedTypeRef<'_>,
        position: TypePosition,
        scope: &GenericScope,
    ) -> Option<String> {
        if !named.package.is_empty() || !is_prelude_module(named.module) {
            return None;
        }
        match named.name {
            "Int" | "Float" => Some("number".to_owned()),
            "String" => Some("string".to_owned()),
            "Bool" => Some("boolean".to_owned()),
            "Nil" => match position {
                TypePosition::Return => Some("void".to_owned()),
                TypePosition::Value => Some("undefined".to_owned()),
            },
            "BitArray" => Some(self.render_helper_type(HELPER_BIT_ARRAY, &[], scope)),
            "UtfCodepoint" => Some(self.render_helper_type(HELPER_UTF_CODEPOINT, &[], scope)),
            "List" => Some(self.render_helper_type(HELPER_LIST, named.arguments, scope)),
            "Result" => Some(self.render_helper_type(HELPER_RESULT, named.arguments, scope)),
            _ => None,
        }
    }

    fn try_render_stdlib_type(
        &mut self,
        named: &NamedTypeRef<'_>,
        scope: &GenericScope,
    ) -> Option<String> {
        match (named.module, named.name) {
            ("gleam/dynamic", "Dynamic") => Some("unknown".to_owned()),
            ("gleam/option", "Option") => {
                Some(self.render_helper_type(HELPER_OPTION, named.arguments, scope))
            }
            ("gleam/dict", "Dict") => {
                Some(self.render_helper_type(HELPER_DICT, named.arguments, scope))
            }
            ("gleam/set", "Set") => {
                self.resolve_helper_name(HELPER_DICT);
                Some(self.render_helper_type(HELPER_SET, named.arguments, scope))
            }
            _ => None,
        }
    }

    fn try_render_roblox_type(
        &mut self,
        named: &NamedTypeRef<'_>,
        scope: &GenericScope,
    ) -> Option<String> {
        if !is_roblox_module(named.package, named.module) {
            return None;
        }
        if named.module.starts_with("roblox/enums/") {
            return Some(format!("Enum.{}", named.name));
        }
        if named.module != "roblox/types" {
            return None;
        }
        match named.name {
            "Instance" => Some(named.arguments.first().map_or_else(
                || "Instance".to_owned(),
                |inner| resolve_roblox_instance_class(inner, "Instance"),
            )),
            "Connection" => Some("RBXScriptConnection".to_owned()),
            "Signal" => Some(named.arguments.first().map_or_else(
                || "RBXScriptSignal<() => void>".to_owned(),
                |payload| {
                    let rendered = self.render_type(payload, TypePosition::Value, scope);
                    format!("RBXScriptSignal<(payload: {rendered}) => void>")
                },
            )),
            "Thread" => Some("thread".to_owned()),
            "Yield" => Some("undefined".to_owned()),
            "Variant" => Some("unknown".to_owned()),
            "LuauBuffer" => Some("buffer".to_owned()),
            "LuauFunction" => Some("(...args: unknown[]) => unknown".to_owned()),
            "ClassToken" => Some(named.arguments.first().map_or_else(
                || "{ readonly gleam_tag: 0; readonly [1]: string }".to_owned(),
                |target| {
                    let rendered = self.render_type(target, TypePosition::Value, scope);
                    format!(
                        "{{ readonly gleam_tag: 0; readonly [1]: string; readonly _gleam_target?: {rendered} }}"
                    )
                },
            )),
            other if named.arguments.is_empty() && !self.has_non_empty_variants(named) => {
                Some(other.to_owned())
            }
            _ => None,
        }
    }

    fn has_non_empty_variants(&self, named: &NamedTypeRef<'_>) -> bool {
        self.context
            .module_interfaces
            .get(named.module)
            .and_then(|interface| interface.types_value_constructors.get(named.name))
            .is_some_and(|constructors| !constructors.variants.is_empty())
    }

    fn resolve_custom_type_name(&mut self, named: &NamedTypeRef<'_>) -> String {
        let current_module = self.context.module.name.as_str();
        if named.module == current_module && self.emitted_own_types.contains(named.name) {
            return named.name.to_owned();
        }
        let qualified = QualifiedTypeName {
            module: named.module,
            name: named.name,
        };
        if named.module != current_module
            && self.context.emitted_dts_modules.contains(named.module)
            && named.publicity.is_public()
        {
            return self.register_import(qualified);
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

fn build_resolved_helper(
    default_name: &str,
    emitted_own_types: &BTreeSet<&str>,
    used_aliases: &mut BTreeSet<String>,
) -> ResolvedHelper {
    if emitted_own_types.contains(default_name) {
        return ResolvedHelper {
            ts_name: claim_unique_name(used_aliases, format!("_{default_name}")),
            visibility: HelperVisibility::Local,
        };
    }
    ResolvedHelper {
        ts_name: default_name.to_owned(),
        visibility: HelperVisibility::Exported,
    }
}

fn render_helper_declaration(
    kind: BuiltinHelperKind,
    resolved: &ResolvedHelper,
    dict_name: &str,
) -> String {
    let export_prefix = match resolved.visibility {
        HelperVisibility::Exported => "export ",
        HelperVisibility::Local => "",
    };
    let name = resolved.ts_name.as_str();
    match kind {
        BuiltinHelperKind::BitArray => format!(
            "{export_prefix}interface {name} {{ readonly buf: buffer; readonly bit_size: number; readonly bit_offset: number; }}"
        ),
        BuiltinHelperKind::UtfCodepoint => {
            format!("{export_prefix}interface {name} {{ readonly value: number; }}")
        }
        BuiltinHelperKind::List => format!(
            "{export_prefix}type {name}<T> = {{ readonly first: T; readonly rest: {name}<T> }} | undefined;"
        ),
        BuiltinHelperKind::Result => format!(
            "{export_prefix}type {name}<T, E> = {{ readonly gleam_tag: 0; readonly [1]: T }} | {{ readonly gleam_tag: 1; readonly [1]: E }};"
        ),
        BuiltinHelperKind::Option => format!(
            "{export_prefix}type {name}<T> = {{ readonly gleam_tag: 0; readonly [1]: T }} | {{ readonly gleam_tag: 1 }};"
        ),
        BuiltinHelperKind::Dict => format!(
            "{export_prefix}interface {name}<K, V> {{ readonly _gleam_dict?: readonly [K, V]; }}"
        ),
        BuiltinHelperKind::Set => format!(
            "{export_prefix}type {name}<T> = {{ readonly gleam_tag: 0; readonly [1]: {dict_name}<T, undefined> }};"
        ),
    }
}

fn next_generic_name(next_index: &mut usize, reserved: &BTreeSet<&str>) -> String {
    let start = *next_index;
    for index in start.. {
        let candidate = format!("T{index}");
        if !reserved.contains(candidate.as_str()) {
            *next_index = index + 1;
            return candidate;
        }
    }
    format!("T{start}")
}

pub(super) fn scope_from_optional_ids(
    ids: impl IntoIterator<Item = Option<u64>>,
    reserved: &BTreeSet<&str>,
) -> GenericScope {
    let mut scope = GenericScope::empty();
    for maybe_id in ids {
        let name = next_generic_name(&mut scope.next_index, reserved);
        scope.ordered_names.push(name.clone());
        if let Some(id) = maybe_id {
            scope.names_by_id.insert(id, name);
        }
    }
    scope
}

pub(super) fn scope_from_type_parameters(
    parameters: &[Arc<Type>],
    reserved: &BTreeSet<&str>,
) -> GenericScope {
    scope_from_optional_ids(
        parameters
            .iter()
            .map(|parameter| extract_generic_id(parameter)),
        reserved,
    )
}

pub(super) fn collect_generics<'a>(
    types: impl IntoIterator<Item = &'a Type>,
    reserved: &BTreeSet<&str>,
) -> GenericScope {
    let mut scope = GenericScope::empty();
    for type_ in types {
        collect_visible_generics(type_, &mut scope, reserved);
    }
    scope
}

fn collect_visible_generics(type_: &Type, scope: &mut GenericScope, reserved: &BTreeSet<&str>) {
    match type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => collect_visible_generics(type_, scope, reserved),
            TypeVar::Generic { id } => scope.register(*id, reserved),
            TypeVar::Unbound { .. } => {}
        },
        Type::Named {
            package,
            module,
            name,
            arguments,
            ..
        } => {
            if is_roblox_module(package, module) && module == "roblox/types" && name == "Instance" {
                return;
            }
            for argument in arguments {
                collect_visible_generics(argument, scope, reserved);
            }
        }
        Type::Fn { arguments, return_ } => {
            for argument in arguments {
                collect_visible_generics(argument, scope, reserved);
            }
            collect_visible_generics(return_, scope, reserved);
        }
        Type::Tuple { elements } => {
            for element in elements {
                collect_visible_generics(element, scope, reserved);
            }
        }
    }
}

pub(super) fn is_roblox_yield_type(type_: &Type) -> bool {
    match type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => is_roblox_yield_type(type_),
            TypeVar::Generic { .. } | TypeVar::Unbound { .. } => false,
        },
        Type::Named {
            package,
            module,
            name,
            ..
        } => is_roblox_module(package, module) && module == "roblox/types" && name == "Yield",
        Type::Fn { .. } | Type::Tuple { .. } => false,
    }
}

pub(super) fn trailing_yield_start(types: &[&Type]) -> usize {
    let trailing = types
        .iter()
        .rev()
        .take_while(|type_| is_roblox_yield_type(type_))
        .count();
    types.len() - trailing
}

pub(super) fn format_generic_list(names: &[String]) -> String {
    if names.is_empty() {
        return String::new();
    }
    format!("<{}>", names.join(", "))
}

fn is_roblox_module(package: &str, module: &str) -> bool {
    package == "gleam_roblox" || module.starts_with("roblox/")
}

fn resolve_roblox_instance_class(type_: &Type, best: &str) -> String {
    match type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => resolve_roblox_instance_class(type_, best),
            TypeVar::Generic { .. } | TypeVar::Unbound { .. } => best.to_owned(),
        },
        Type::Named {
            name, arguments, ..
        } => {
            if name == "Exact" || name == "Unknown" {
                return best.to_owned();
            }
            match arguments.first() {
                Some(next) => resolve_roblox_instance_class(next, name),
                None => name.as_str().to_owned(),
            }
        }
        Type::Fn { .. } | Type::Tuple { .. } => best.to_owned(),
    }
}

fn extract_generic_id(type_: &Type) -> Option<u64> {
    match type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => extract_generic_id(type_),
            TypeVar::Generic { id } => Some(*id),
            TypeVar::Unbound { .. } => None,
        },
        Type::Named { .. } | Type::Fn { .. } | Type::Tuple { .. } => None,
    }
}

#[derive(Clone, Copy)]
pub(super) enum ParameterOptionality {
    Required,
    Optional,
}

pub(super) struct TsParameter<'a> {
    pub(super) name: &'a str,
    pub(super) rendered_type: &'a str,
    pub(super) optionality: ParameterOptionality,
}

pub(super) fn parameter_optionality(
    index: usize,
    optional_yield_start: usize,
) -> ParameterOptionality {
    if index >= optional_yield_start {
        ParameterOptionality::Optional
    } else {
        ParameterOptionality::Required
    }
}

pub(super) fn format_ts_parameter(parameter: &TsParameter<'_>) -> String {
    match parameter.optionality {
        ParameterOptionality::Optional => {
            format!("{}?: {}", parameter.name, parameter.rendered_type)
        }
        ParameterOptionality::Required => {
            format!("{}: {}", parameter.name, parameter.rendered_type)
        }
    }
}

pub(super) fn claim_unique_name(used_names: &mut BTreeSet<String>, base: String) -> String {
    if used_names.insert(base.clone()) {
        return base;
    }
    for suffix in 2_usize.. {
        let candidate = format!("{base}_{suffix}");
        if used_names.insert(candidate.clone()) {
            return candidate;
        }
    }
    base
}

fn sanitize_module_char(ch: char) -> char {
    if ch.is_ascii_alphanumeric() || ch == '_' {
        ch
    } else {
        '_'
    }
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
