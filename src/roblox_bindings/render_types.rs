use std::collections::{BTreeMap, BTreeSet};

use crate::luau::roblox_intrinsic::{
    SPEC_GET, SPEC_GET_ARRAY, SPEC_GET_OPTION, SPEC_METHOD, SPEC_METHOD_ARRAY, SPEC_METHOD_OPTION,
    SPEC_METHOD_TUPLE, SPEC_SET, SPEC_SET_OPTION, SPEC_YIELD_METHOD, SPEC_YIELD_METHOD_ARRAY,
    SPEC_YIELD_METHOD_OPTION, SPEC_YIELD_METHOD_TUPLE,
};

use super::api_model::{
    ClassLeafKind, EnumModel, InstanceClassModel, Nullability, ResolvedReturn, ResolvedType,
    RobloxApiModel, TypedSlot, YieldKind,
};
use super::foundation::FoundationPreludeType;

/// Collected Gleam imports required by one emitted Roblox class module.
pub(super) struct ModuleImports {
    uses_option: bool,
    types_imports: BTreeSet<String>,
    enum_imports: BTreeMap<String, String>,
}

impl ModuleImports {
    /// Creates an empty import accumulator.
    #[must_use]
    pub(super) fn new() -> Self {
        Self {
            uses_option: false,
            types_imports: BTreeSet::new(),
            enum_imports: BTreeMap::new(),
        }
    }

    /// Records a type import from `roblox/types`.
    pub(super) fn require_type(&mut self, name: &str) {
        self.types_imports.insert(name.to_owned());
    }

    /// Records that `gleam/option.{type Option}` is needed.
    pub(super) fn require_option(&mut self) {
        self.uses_option = true;
    }

    /// Records an import of a generated Roblox enum module.
    pub(super) fn require_enum(&mut self, enum_model: &EnumModel) {
        self.enum_imports.insert(
            enum_model.module_name.clone(),
            enum_model.import_alias.clone(),
        );
    }

    /// Renders the sorted Gleam `import` block for the module header.
    #[must_use]
    pub(super) fn render_header(&self) -> String {
        let mut lines = Vec::new();
        if self.uses_option {
            lines.push("import gleam/option.{type Option}".to_owned());
        }
        for (module_name, alias) in &self.enum_imports {
            if module_name == alias {
                lines.push(format!("import roblox/enums/{module_name}"));
            } else {
                lines.push(format!("import roblox/enums/{module_name} as {alias}"));
            }
        }
        if !self.types_imports.is_empty() {
            let imported_types = self
                .types_imports
                .iter()
                .map(|name| format!("type {name}"))
                .collect::<Vec<_>>()
                .join(", ");
            lines.push(format!("import roblox/types.{{{imported_types}}}"));
        }
        lines.join("\n")
    }
}

/// Phantom parameter position when rendering an `Instance` class type.
#[derive(Clone, Copy)]
pub(super) enum ClassTypePosition<'var> {
    /// Polymorphic subtype parameter such as `sub` or `sub_1`.
    Polymorphic(&'var str),
    /// Concrete terminal marker `Exact` for constructors and services.
    Exact,
    /// Dynamically narrowed or returned `Unknown` marker.
    Unknown,
}

/// Intrinsic `@external` directives for one method yield mode.
struct MethodDirectives {
    /// Directive for direct or unit returns.
    direct: &'static str,
    /// Directive for `Option`-marshalled single returns.
    option: &'static str,
    /// Directive for single returns of a Luau array, read as a Gleam `Array`.
    array: &'static str,
    /// Directive for multi-return tuple results.
    tuple: &'static str,
}

const SYNCHRONOUS_METHOD_DIRECTIVES: MethodDirectives = MethodDirectives {
    direct: SPEC_METHOD,
    option: SPEC_METHOD_OPTION,
    array: SPEC_METHOD_ARRAY,
    tuple: SPEC_METHOD_TUPLE,
};

const YIELDING_METHOD_DIRECTIVES: MethodDirectives = MethodDirectives {
    direct: SPEC_YIELD_METHOD,
    option: SPEC_YIELD_METHOD_OPTION,
    array: SPEC_YIELD_METHOD_ARRAY,
    tuple: SPEC_YIELD_METHOD_TUPLE,
};

/// Renders the `@external` directive and return type for a property getter.
pub(super) fn render_getter_spec(
    model: &RobloxApiModel,
    slot: &TypedSlot,
    imports: &mut ModuleImports,
) -> (&'static str, String) {
    if is_option_marshalled(slot) {
        imports.require_option();
        let inner = render_return_type(model, &slot.base_type, imports);
        return (SPEC_GET_OPTION, format!("Option({inner})"));
    }
    if is_array_type(&slot.base_type) {
        let rendered = render_return_type(model, &slot.base_type, imports);
        return (SPEC_GET_ARRAY, rendered);
    }
    (
        SPEC_GET,
        render_return_type(model, &slot.base_type, imports),
    )
}

/// Renders the `@external` directive and value parameter type for a property setter.
pub(super) fn render_setter_spec(
    model: &RobloxApiModel,
    slot: &TypedSlot,
    next_type_var: &mut usize,
    imports: &mut ModuleImports,
) -> (&'static str, String) {
    let inner = render_param_type(model, &slot.base_type, next_type_var, imports);
    if is_option_marshalled(slot) {
        imports.require_option();
        return (SPEC_SET_OPTION, format!("Option({inner})"));
    }
    (SPEC_SET, inner)
}

/// Renders the `@external` directive and return type for a synchronous or yielding method.
pub(super) fn render_method_return_spec(
    model: &RobloxApiModel,
    return_shape: &ResolvedReturn,
    yield_kind: YieldKind,
    imports: &mut ModuleImports,
) -> (&'static str, String) {
    let directives = match yield_kind {
        YieldKind::Synchronous => &SYNCHRONOUS_METHOD_DIRECTIVES,
        YieldKind::Yielding => &YIELDING_METHOD_DIRECTIVES,
    };
    match return_shape {
        ResolvedReturn::Unit => (directives.direct, "Nil".to_owned()),
        ResolvedReturn::Single(slot) => {
            if is_option_marshalled(slot) {
                imports.require_option();
                let inner = render_return_type(model, &slot.base_type, imports);
                return (directives.option, format!("Option({inner})"));
            }
            if is_array_type(&slot.base_type) {
                let rendered = render_return_type(model, &slot.base_type, imports);
                return (directives.array, rendered);
            }
            (
                directives.direct,
                render_return_type(model, &slot.base_type, imports),
            )
        }
        ResolvedReturn::Tuple(slots) => {
            let elements = slots
                .iter()
                .map(|slot| render_return_slot_type(model, slot, imports))
                .collect::<Vec<_>>()
                .join(", ");
            (directives.tuple, format!("#({elements})"))
        }
    }
}

/// Renders the expected return type of a Roblox callback setter with polymorphic instance slots.
pub(super) fn render_callback_return_type(
    model: &RobloxApiModel,
    return_shape: &ResolvedReturn,
    next_type_var: &mut usize,
    imports: &mut ModuleImports,
) -> String {
    match return_shape {
        ResolvedReturn::Unit => "Nil".to_owned(),
        ResolvedReturn::Single(slot) => {
            render_callback_return_slot_type(model, slot, next_type_var, imports)
        }
        ResolvedReturn::Tuple(slots) => {
            let elements = slots
                .iter()
                .map(|slot| render_callback_return_slot_type(model, slot, next_type_var, imports))
                .collect::<Vec<_>>()
                .join(", ");
            format!("#({elements})")
        }
    }
}

/// Renders a single return slot, wrapping nullable or instance types in `Option(...)`.
fn render_return_slot_type(
    model: &RobloxApiModel,
    slot: &TypedSlot,
    imports: &mut ModuleImports,
) -> String {
    let inner = render_return_type(model, &slot.base_type, imports);
    if is_option_marshalled(slot) {
        imports.require_option();
        return format!("Option({inner})");
    }
    inner
}

/// Renders a method parameter slot with polymorphic instance class parameters.
pub(super) fn render_param_slot_type(
    model: &RobloxApiModel,
    slot: &TypedSlot,
    next_type_var: &mut usize,
    imports: &mut ModuleImports,
) -> String {
    let inner = render_param_type(model, &slot.base_type, next_type_var, imports);
    match slot.nullability {
        Nullability::Nullable => {
            imports.require_option();
            format!("Option({inner})")
        }
        Nullability::NonNullable => inner,
    }
}

/// Renders an event or callback argument slot delivered from Roblox into Gleam.
pub(super) fn render_event_slot_type(
    model: &RobloxApiModel,
    slot: &TypedSlot,
    imports: &mut ModuleImports,
) -> String {
    let inner = render_return_type(model, &slot.base_type, imports);
    match slot.nullability {
        Nullability::Nullable => {
            imports.require_option();
            format!("Option({inner})")
        }
        Nullability::NonNullable => inner,
    }
}

/// Renders the nested phantom type chain for a kept Roblox `Instance` class.
pub(super) fn render_class_type(
    class_model: &InstanceClassModel,
    position: ClassTypePosition<'_>,
    imports: &mut ModuleImports,
) -> String {
    for ancestor in &class_model.ancestor_types {
        imports.require_type(ancestor);
    }

    let mut rendered = match class_model.leaf_kind {
        ClassLeafKind::NonLeaf => match position {
            ClassTypePosition::Polymorphic(variable) => variable.to_owned(),
            ClassTypePosition::Exact => {
                imports.require_type("Exact");
                "Exact".to_owned()
            }
            ClassTypePosition::Unknown => {
                imports.require_type("Unknown");
                "Unknown".to_owned()
            }
        },
        ClassLeafKind::Leaf => String::new(),
    };

    for ancestor in class_model.ancestor_types.iter().rev() {
        if rendered.is_empty() {
            rendered.clone_from(ancestor);
        } else {
            rendered = format!("{ancestor}({rendered})");
        }
    }
    rendered
}

fn render_callback_return_slot_type(
    model: &RobloxApiModel,
    slot: &TypedSlot,
    next_type_var: &mut usize,
    imports: &mut ModuleImports,
) -> String {
    let inner = render_param_type(model, &slot.base_type, next_type_var, imports);
    if is_option_marshalled(slot) {
        imports.require_option();
        return format!("Option({inner})");
    }
    inner
}

fn render_param_type(
    model: &RobloxApiModel,
    resolved: &ResolvedType,
    next_type_var: &mut usize,
    imports: &mut ModuleImports,
) -> String {
    match resolved {
        ResolvedType::InstanceClass(class_name) => {
            render_param_instance_class(model, class_name, next_type_var, imports)
        }
        ResolvedType::InstanceArray => {
            let array = array_type_name();
            imports.require_type(array);
            imports.require_type("Instance");
            let variable = allocate_type_variable(next_type_var);
            format!("{array}(Instance({variable}))")
        }
        ResolvedType::GleamString
        | ResolvedType::Bool
        | ResolvedType::Int
        | ResolvedType::Float
        | ResolvedType::Nil
        | ResolvedType::Variant
        | ResolvedType::Connection
        | ResolvedType::SignalVariant
        | ResolvedType::VariantArray
        | ResolvedType::DataType(_)
        | ResolvedType::OpaqueClass(_)
        | ResolvedType::Enum(_) => render_return_type(model, resolved, imports),
    }
}

fn render_param_instance_class(
    model: &RobloxApiModel,
    class_name: &str,
    next_type_var: &mut usize,
    imports: &mut ModuleImports,
) -> String {
    let Some(class_model) = model.instance_classes.get(class_name) else {
        imports.require_type("Variant");
        return "Variant".to_owned();
    };
    match class_model.leaf_kind {
        ClassLeafKind::NonLeaf => {
            let variable = allocate_type_variable(next_type_var);
            render_class_type(
                class_model,
                ClassTypePosition::Polymorphic(&variable),
                imports,
            )
        }
        ClassLeafKind::Leaf => render_class_type(class_model, ClassTypePosition::Exact, imports),
    }
}

fn render_return_type(
    model: &RobloxApiModel,
    resolved: &ResolvedType,
    imports: &mut ModuleImports,
) -> String {
    match resolved {
        ResolvedType::GleamString => "String".to_owned(),
        ResolvedType::Bool => "Bool".to_owned(),
        ResolvedType::Int => "Int".to_owned(),
        ResolvedType::Float => "Float".to_owned(),
        ResolvedType::Nil => "Nil".to_owned(),
        ResolvedType::Variant => {
            imports.require_type("Variant");
            "Variant".to_owned()
        }
        ResolvedType::Connection => {
            imports.require_type("Connection");
            "Connection".to_owned()
        }
        ResolvedType::SignalVariant => {
            imports.require_type("Signal");
            imports.require_type("Variant");
            "Signal(Variant)".to_owned()
        }
        ResolvedType::InstanceArray => {
            let array = array_type_name();
            imports.require_type(array);
            imports.require_type("Instance");
            imports.require_type("Unknown");
            format!("{array}(Instance(Unknown))")
        }
        ResolvedType::VariantArray => {
            let array = array_type_name();
            imports.require_type(array);
            imports.require_type("Variant");
            format!("{array}(Variant)")
        }
        ResolvedType::DataType(name) | ResolvedType::OpaqueClass(name) => {
            imports.require_type(name);
            name.clone()
        }
        ResolvedType::InstanceClass(class_name) => {
            render_return_instance_class(model, class_name, imports)
        }
        ResolvedType::Enum(enum_name) => render_enum_type(model, enum_name, imports),
    }
}

fn render_return_instance_class(
    model: &RobloxApiModel,
    class_name: &str,
    imports: &mut ModuleImports,
) -> String {
    let Some(class_model) = model.instance_classes.get(class_name) else {
        imports.require_type("Variant");
        return "Variant".to_owned();
    };
    render_class_type(class_model, ClassTypePosition::Unknown, imports)
}

fn render_enum_type(
    model: &RobloxApiModel,
    enum_name: &str,
    imports: &mut ModuleImports,
) -> String {
    let Some(enum_model) = model.enums.get(enum_name) else {
        imports.require_type("Variant");
        return "Variant".to_owned();
    };
    imports.require_enum(enum_model);
    format!("{}.{}", enum_model.import_alias, enum_model.gleam_type_name)
}

#[must_use]
fn allocate_type_variable(next_type_var: &mut usize) -> String {
    let current = *next_type_var;
    *next_type_var += 1;
    format!("sub_{current}")
}

#[must_use]
fn is_option_marshalled(slot: &TypedSlot) -> bool {
    match slot.nullability {
        Nullability::Nullable => return true,
        Nullability::NonNullable => {}
    }
    match slot.base_type {
        ResolvedType::InstanceClass(_) | ResolvedType::OpaqueClass(_) => true,
        ResolvedType::GleamString
        | ResolvedType::Bool
        | ResolvedType::Int
        | ResolvedType::Float
        | ResolvedType::Nil
        | ResolvedType::Variant
        | ResolvedType::Connection
        | ResolvedType::SignalVariant
        | ResolvedType::InstanceArray
        | ResolvedType::VariantArray
        | ResolvedType::DataType(_)
        | ResolvedType::Enum(_) => false,
    }
}

/// The Gleam name of `roblox/types.Array`, the type a Roblox array binds to.
fn array_type_name() -> &'static str {
    <&'static str>::from(FoundationPreludeType::Array)
}

#[must_use]
fn is_array_type(resolved: &ResolvedType) -> bool {
    match resolved {
        ResolvedType::InstanceArray | ResolvedType::VariantArray => true,
        ResolvedType::GleamString
        | ResolvedType::Bool
        | ResolvedType::Int
        | ResolvedType::Float
        | ResolvedType::Nil
        | ResolvedType::Variant
        | ResolvedType::Connection
        | ResolvedType::SignalVariant
        | ResolvedType::DataType(_)
        | ResolvedType::OpaqueClass(_)
        | ResolvedType::InstanceClass(_)
        | ResolvedType::Enum(_) => false,
    }
}
