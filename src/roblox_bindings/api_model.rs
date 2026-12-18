use std::collections::BTreeMap;

use super::api_dump::PropertyAccess;

/// Complete resolved model of the Roblox API ready for Gleam code emission.
#[derive(Debug)]
pub(super) struct RobloxApiModel {
    /// Kept `Instance`-descendant classes keyed by raw Roblox class name.
    pub(super) instance_classes: BTreeMap<String, InstanceClassModel>,
    /// Referenced non-`Instance` Roblox classes emitted as opaque types in `roblox/types`.
    pub(super) opaque_class_types: Vec<OpaqueTypeModel>,
    /// Roblox `DataType` definitions emitted as opaque types in `roblox/types`.
    pub(super) data_types: Vec<OpaqueTypeModel>,
    /// Generated Roblox enum modules keyed by raw Roblox enum name.
    pub(super) enums: BTreeMap<String, EnumModel>,
}

/// Whether a kept `Instance`-descendant class has kept subclasses.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum ClassLeafKind {
    /// At least one kept class inherits from this class.
    NonLeaf,
    /// No kept class inherits from this class.
    Leaf,
}

/// Whether a Roblox class can be instantiated with `Instance.new`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum ClassCreationKind {
    /// Class can be constructed via `Instance.new("<Name>")`.
    Creatable,
    /// Class is marked `NotCreatable`, overridden as non-creatable, or is `Instance` itself.
    NotCreatable,
}

/// Whether a Roblox class is a singleton service fetched with `game:GetService`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum ClassServiceKind {
    /// Tagged `Service` in the Roblox API dump.
    Service,
    /// Not a service class.
    NonService,
}

/// Whether a kept class emits its own module under `roblox/services/` or `roblox/instances/`.
#[derive(Debug)]
pub(super) enum ModuleEmission {
    /// Emit a dedicated `roblox/services/<module>.gleam` or `roblox/instances/<module>.gleam` module.
    Emit {
        /// Gleam module basename within `roblox/services/` or `roblox/instances/`.
        module_name: String,
        /// Whether `new()` is emitted for this class.
        creation_kind: ClassCreationKind,
        /// Whether `service()` is emitted for this class, also governing its target folder.
        service_kind: ClassServiceKind,
        /// Public scriptable non-deprecated emittable members declared on this class.
        members: Vec<ResolvedMember>,
    },
    /// Only emit the phantom type tag in `roblox/types.gleam`.
    TypeOnly,
}

/// Resolved representation of one kept `Instance`-descendant class.
#[derive(Debug)]
pub(super) struct InstanceClassModel {
    /// Raw Roblox class name, such as `BasePart`.
    pub(super) raw_name: String,
    /// Gleam type name in `roblox/types.gleam`.
    pub(super) gleam_type_name: String,
    /// Ordered Gleam type names from `Instance` down to this class.
    pub(super) ancestor_types: Vec<String>,
    /// Whether kept subclasses exist beneath this class.
    pub(super) leaf_kind: ClassLeafKind,
    /// Whether this class gets a generated module file, carrying its module payload when emitted.
    pub(super) emit_module: ModuleEmission,
}

/// One opaque type emitted in `roblox/types.gleam`.
#[derive(Debug)]
pub(super) struct OpaqueTypeModel {
    /// Original Roblox type name for documentation comments.
    pub(super) raw_name: String,
    /// Deduplicated Gleam type identifier.
    pub(super) gleam_type_name: String,
}

/// Resolved representation of one Roblox enum module.
#[derive(Debug)]
pub(super) struct EnumModel {
    /// Raw Roblox enum name, such as `Material`.
    pub(super) raw_name: String,
    /// Gleam type identifier exported from `roblox/enums/<module_name>`.
    pub(super) gleam_type_name: String,
    /// Module basename under `roblox/enums/`.
    pub(super) module_name: String,
    /// Import qualifier used in class modules to avoid clashing with `types` or `option`.
    pub(super) import_alias: String,
    /// Non-deprecated emittable enum items in dump order.
    pub(super) items: Vec<EnumItemModel>,
}

/// One constructor function inside a generated Roblox enum module.
#[derive(Debug)]
pub(super) struct EnumItemModel {
    /// Raw Roblox enum item name as exposed under `Enum.<Enum>.<Item>`.
    pub(super) raw_name: String,
    /// Deduplicated Gleam function name.
    pub(super) function_name: String,
}

/// Whether a Roblox type slot may be `nil` at runtime.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum Nullability {
    /// Always non-nil when present.
    NonNullable,
    /// Nullable (`?`-suffixed or declared nullable by override table).
    Nullable,
}

/// Whether a Roblox method yields the running Luau coroutine.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum YieldKind {
    /// Runs synchronously without yielding.
    Synchronous,
    /// Tagged `Yields` or `CanYield` and requires a `Yield` capability token.
    Yielding,
}

/// Resolved Gleam type target for any Roblox `ApiValueType`.
#[derive(Clone, Debug)]
pub(super) enum ResolvedType {
    /// Gleam prelude `String`.
    GleamString,
    /// Gleam prelude `Bool`.
    Bool,
    /// Gleam prelude `Int`.
    Int,
    /// Gleam prelude `Float`.
    Float,
    /// Gleam prelude `Nil`.
    Nil,
    /// `Variant` from `roblox/types`.
    Variant,
    /// `Connection` from `roblox/types`.
    Connection,
    /// `Signal(Variant)` from `roblox/types`.
    SignalVariant,
    /// A Luau array of Roblox instances (`Array(Instance(...))`).
    InstanceArray,
    /// A Luau array of untyped elements (`Array(Variant)`).
    VariantArray,
    /// A Roblox `DataType` declared in `roblox/types`.
    DataType(String),
    /// A non-`Instance` Roblox class declared in `roblox/types`.
    OpaqueClass(String),
    /// A kept `Instance`-descendant class keyed by raw Roblox class name.
    InstanceClass(String),
    /// A generated Roblox enum keyed by raw Roblox enum name.
    Enum(String),
}

/// One typed parameter, property value, or return slot.
#[derive(Clone, Debug)]
pub(super) struct TypedSlot {
    /// Underlying non-optional type.
    pub(super) base_type: ResolvedType,
    /// Whether the Roblox dump or nullability table marked the value nullable.
    pub(super) nullability: Nullability,
}

/// One named parameter of a resolved method, event, or callback.
#[derive(Clone, Debug)]
pub(super) struct ResolvedParameter {
    /// Raw parameter name from the dump.
    pub(super) raw_name: String,
    /// Parameter type and nullability.
    pub(super) slot: TypedSlot,
}

/// Return shape of a resolved method or callback.
#[derive(Clone, Debug)]
pub(super) enum ResolvedReturn {
    /// Returns `Nil` (no value).
    Unit,
    /// Returns a single typed value.
    Single(TypedSlot),
    /// Returns two or more values as a Gleam tuple.
    Tuple(Vec<TypedSlot>),
}

/// One resolved public emittable member on a Roblox `Instance`-descendant class.
#[derive(Debug)]
pub(super) enum ResolvedMember {
    /// A readable and/or writable property.
    Property {
        /// Raw Roblox property name.
        raw_name: String,
        /// Access classification from security and tags.
        access: PropertyAccess,
        /// Property type and nullability.
        slot: TypedSlot,
    },
    /// A callable method.
    Method {
        /// Raw Roblox method name.
        raw_name: String,
        /// Ordered parameters after `self`.
        parameters: Vec<ResolvedParameter>,
        /// Resolved return shape.
        return_shape: ResolvedReturn,
        /// Whether the method requires a `Yield` capability token.
        yield_kind: YieldKind,
    },
    /// A connectable `RBXScriptSignal` event.
    Event {
        /// Raw Roblox event name.
        raw_name: String,
        /// Ordered payload arguments delivered when the event fires.
        parameters: Vec<ResolvedParameter>,
    },
    /// A settable callback property.
    Callback {
        /// Raw Roblox callback name.
        raw_name: String,
        /// Ordered arguments passed to the callback.
        parameters: Vec<ResolvedParameter>,
        /// Expected return shape from the callback.
        return_shape: ResolvedReturn,
    },
}

/// Converts a single resolved slot into either `ResolvedReturn::Unit` (for `Nil`) or `Single`.
#[must_use]
pub(super) fn single_return_from_slot(slot: TypedSlot) -> ResolvedReturn {
    match slot.base_type {
        ResolvedType::Nil => ResolvedReturn::Unit,
        ResolvedType::GleamString
        | ResolvedType::Bool
        | ResolvedType::Int
        | ResolvedType::Float
        | ResolvedType::Variant
        | ResolvedType::Connection
        | ResolvedType::SignalVariant
        | ResolvedType::InstanceArray
        | ResolvedType::VariantArray
        | ResolvedType::DataType(_)
        | ResolvedType::OpaqueClass(_)
        | ResolvedType::InstanceClass(_)
        | ResolvedType::Enum(_) => ResolvedReturn::Single(slot),
    }
}
