use std::collections::{BTreeMap, BTreeSet};

use super::{
    api_dump::{
        ApiClass, ApiDump, ApiEnum, ApiEnumItem, ApiMember, ApiParameter, ApiReturnType,
        ApiSecurity, ApiTag, ApiTypeCategory, ApiValueType, PropertyAccess,
        classify_property_access, has_tag, is_public_member, member_yields,
    },
    gleam_names::{
        IdentifierKind, ModuleCollisionKind, TypeCollisionKind, TypeNameRegistry,
        allocate_unique_module_name, claim_unique_identifier, is_luau_keyword,
        is_valid_enum_segment, is_valid_external_identifier, safe_enum_type_name,
        sanitize_gleam_identifier,
    },
};

const CORE_DATA_TYPES: &[&str] = &[
    "Vector3",
    "CFrame",
    "Color3",
    "Vector2",
    "UDim",
    "UDim2",
    "BrickColor",
    "NumberRange",
    "NumberSequence",
    "ColorSequence",
    "Ray",
    "Rect",
    "Region3",
    "Region3int16",
    "RaycastParams",
    "RaycastResult",
    "OverlapParams",
    "TweenInfo",
    "Font",
    "PhysicalProperties",
    "DateTime",
    "Faces",
    "Axes",
    "Vector3int16",
    "Path2DControlPoint",
    "FloatCurveKey",
    "RotationCurveKey",
    "ValueCurveKey",
    "SecurityCapabilities",
    "SharedTable",
    "AdReward",
    "CatalogSearchParams",
    "ClipEvaluator",
    "CollectionHandle",
    "ScopedInstanceIdentity",
    "Secret",
    "QDir",
    "User",
];

const CORE_ENUMS: &[&str] = &[
    "Material",
    "PartType",
    "HumanoidStateType",
    "KeyCode",
    "UserInputType",
    "EasingStyle",
    "EasingDirection",
    "Font",
    "TextXAlignment",
    "TextYAlignment",
    "SortOrder",
    "FillDirection",
    "ScaleType",
    "NormalId",
    "Axis",
    "SurfaceType",
    "CollisionFidelity",
];

const INSTANCE_OVERRIDDEN_MEMBERS: &[&str] = &[
    "Clone",
    "FindFirstChildWhichIsA",
    "FindFirstAncestorWhichIsA",
    "IsA",
];

const NON_CREATABLE_CLASS_OVERRIDES: &[&str] = &["Player"];

struct MemberOverride {
    class_name: &'static str,
    member_name: &'static str,
}

struct MemberParameterOverride {
    class_name: &'static str,
    member_name: &'static str,
    parameter_index: usize,
}

const NULLABLE_EVENT_PARAMETERS: &[MemberParameterOverride] = &[
    MemberParameterOverride {
        class_name: "Instance",
        member_name: "AncestryChanged",
        parameter_index: 1,
    },
    MemberParameterOverride {
        class_name: "Player",
        member_name: "Chatted",
        parameter_index: 1,
    },
    MemberParameterOverride {
        class_name: "Humanoid",
        member_name: "Seated",
        parameter_index: 1,
    },
];

const NULLABLE_PROPERTIES: &[MemberOverride] = &[MemberOverride {
    class_name: "BasePart",
    member_name: "CustomPhysicalProperties",
}];

const NULLABLE_METHOD_PARAMETERS: &[MemberParameterOverride] = &[
    MemberParameterOverride {
        class_name: "BasePart",
        member_name: "SetNetworkOwner",
        parameter_index: 0,
    },
    MemberParameterOverride {
        class_name: "Humanoid",
        member_name: "MoveTo",
        parameter_index: 1,
    },
];

#[derive(Clone, Copy)]
struct MemberIdentity<'name> {
    class_name: &'name str,
    member_name: &'name str,
}

#[derive(Clone, Copy)]
enum BuiltinDataType {
    InstanceList,
    SignalVariant,
    Connection,
    LuauFunction,
    LuauBuffer,
    Alias(&'static str),
}

/// Why a Roblox API dump could not be resolved into a valid Gleam type hierarchy.
#[derive(Debug, thiserror::Error)]
pub(crate) enum HierarchyError {
    /// The dump did not declare Roblox's root `Instance` class.
    #[error("API dump does not contain the root `Instance` class")]
    MissingInstanceClass,
    /// A class superclass chain formed a cycle.
    #[error("superclass cycle detected while resolving `{class_name}`")]
    CyclicSuperclass {
        /// The class where the cycle was encountered.
        class_name: String,
    },
}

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

impl ClassServiceKind {
    /// Returns the relative `.gleam` path under `<out>` for a class module named `module_name`.
    #[must_use]
    pub(super) fn relative_path(self, module_name: &str) -> String {
        match self {
            Self::Service => format!("roblox/services/{module_name}.gleam"),
            Self::NonService => format!("roblox/instances/{module_name}.gleam"),
        }
    }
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
    String,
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
    /// A list of Roblox instances (`List(Instance(...))`).
    InstanceList,
    /// A list of untyped Luau array elements (`List(Variant)`).
    VariantList,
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

struct ReferencedSymbols {
    classes: BTreeSet<String>,
    enums: BTreeSet<String>,
    data_types: BTreeSet<String>,
}

struct TypeResolver<'a> {
    kept_instance_classes: &'a BTreeSet<String>,
    opaque_class_names: &'a BTreeMap<String, String>,
    data_type_names: &'a BTreeMap<String, String>,
    enum_names: &'a BTreeSet<String>,
}

struct ClassModelContext<'a> {
    kept_classes: &'a BTreeSet<String>,
    classes_by_name: &'a BTreeMap<&'a str, &'a ApiClass>,
    object_members: &'a [ApiMember],
    effective_superclasses: &'a BTreeMap<String, String>,
    non_leaf_classes: &'a BTreeSet<String>,
    instance_gleam_types: &'a BTreeMap<String, String>,
    resolver: &'a TypeResolver<'a>,
}

/// Resolves a deserialized Roblox `Full-API-Dump.json` into a collision-free Gleam model.
pub(super) fn build_api_model(dump: &ApiDump) -> Result<RobloxApiModel, HierarchyError> {
    let classes_by_name: BTreeMap<&str, &ApiClass> = dump
        .classes
        .iter()
        .map(|class| (class.name.as_str(), class))
        .collect();
    if !classes_by_name.contains_key("Instance") {
        return Err(HierarchyError::MissingInstanceClass);
    }

    let instance_descendants = collect_instance_descendants(&classes_by_name)?;
    let initial_selected: BTreeSet<String> = instance_descendants
        .iter()
        .filter(|class_name| {
            *class_name == "Instance"
                || classes_by_name
                    .get(class_name.as_str())
                    .is_some_and(|class| !has_tag(&class.tags, "Deprecated"))
        })
        .cloned()
        .collect();

    let object_members: &[ApiMember] = match classes_by_name.get("Object") {
        Some(object_class) => object_class.members.as_slice(),
        None => &[],
    };

    let referenced =
        collect_referenced_symbols(&initial_selected, &classes_by_name, object_members);

    let mut selected_with_refs = initial_selected;
    for referenced_class in &referenced.classes {
        if instance_descendants.contains(referenced_class) {
            selected_with_refs.insert(referenced_class.clone());
        }
    }

    let kept_instance_classes = collapse_empty_intermediaries(
        &selected_with_refs,
        &classes_by_name,
        object_members,
        &referenced,
    );

    let effective_superclasses =
        resolve_effective_superclasses(&kept_instance_classes, &classes_by_name)?;
    let non_leaf_classes: BTreeSet<String> = effective_superclasses.values().cloned().collect();

    let mut type_registry = TypeNameRegistry::new();
    let instance_gleam_types =
        allocate_instance_type_names(&kept_instance_classes, &mut type_registry);
    let (opaque_class_types, opaque_class_names) =
        allocate_opaque_class_types(&referenced, &kept_instance_classes, &mut type_registry);
    let (data_types, data_type_names) =
        allocate_data_types(&referenced, &opaque_class_names, &mut type_registry);
    let enums = build_enums(&dump.enums, &referenced.enums);
    let enum_names: BTreeSet<String> = enums.keys().cloned().collect();

    let resolver = TypeResolver {
        kept_instance_classes: &kept_instance_classes,
        opaque_class_names: &opaque_class_names,
        data_type_names: &data_type_names,
        enum_names: &enum_names,
    };

    let context = ClassModelContext {
        kept_classes: &kept_instance_classes,
        classes_by_name: &classes_by_name,
        object_members,
        effective_superclasses: &effective_superclasses,
        non_leaf_classes: &non_leaf_classes,
        instance_gleam_types: &instance_gleam_types,
        resolver: &resolver,
    };
    let instance_classes = build_instance_class_models(&context)?;

    Ok(RobloxApiModel {
        instance_classes,
        opaque_class_types,
        data_types,
        enums,
    })
}

fn collect_instance_descendants(
    classes_by_name: &BTreeMap<&str, &ApiClass>,
) -> Result<BTreeSet<String>, HierarchyError> {
    let mut descendants = BTreeSet::new();
    for class_name in classes_by_name.keys() {
        if descends_from_instance(class_name, classes_by_name)? {
            descendants.insert((*class_name).to_owned());
        }
    }
    Ok(descendants)
}

fn descends_from_instance(
    class_name: &str,
    classes_by_name: &BTreeMap<&str, &ApiClass>,
) -> Result<bool, HierarchyError> {
    let mut current = class_name;
    let mut visited = BTreeSet::new();
    loop {
        if current == "Instance" {
            return Ok(true);
        }
        if !visited.insert(current) {
            return Err(HierarchyError::CyclicSuperclass {
                class_name: class_name.to_owned(),
            });
        }
        let Some(class) = classes_by_name.get(current) else {
            return Ok(false);
        };
        if class.superclass == "<<<ROOT>>>" || class.superclass.is_empty() {
            return Ok(false);
        }
        current = class.superclass.as_str();
    }
}

fn collect_referenced_symbols(
    selected_classes: &BTreeSet<String>,
    classes_by_name: &BTreeMap<&str, &ApiClass>,
    object_members: &[ApiMember],
) -> ReferencedSymbols {
    let mut symbols = ReferencedSymbols {
        classes: BTreeSet::new(),
        enums: BTreeSet::new(),
        data_types: BTreeSet::new(),
    };
    for class_name in selected_classes {
        let Some(class) = classes_by_name.get(class_name.as_str()) else {
            continue;
        };
        for member in &class.members {
            collect_member_symbols(class_name, member, &mut symbols);
        }
        if class_name == "Instance" {
            for member in object_members {
                collect_member_symbols(class_name, member, &mut symbols);
            }
        }
    }
    symbols
}

fn collect_member_symbols(class_name: &str, member: &ApiMember, symbols: &mut ReferencedSymbols) {
    if is_overridden_instance_member(class_name, member) || !is_emittable_member_name(member) {
        return;
    }
    match member {
        ApiMember::Property {
            value_type,
            security,
            tags,
            ..
        } => match classify_property_access(security, tags) {
            PropertyAccess::ReadOnly | PropertyAccess::WriteOnly | PropertyAccess::ReadWrite => {
                record_value_type_symbol(value_type, symbols);
            }
            PropertyAccess::Inaccessible => {}
        },
        ApiMember::Function {
            parameters,
            return_type,
            security,
            tags,
            ..
        }
        | ApiMember::Callback {
            parameters,
            return_type,
            security,
            tags,
            ..
        } => {
            if is_public_member(security, tags) {
                for parameter in parameters {
                    record_value_type_symbol(&parameter.value_type, symbols);
                }
                if let Some(return_descriptor) = return_type {
                    record_return_type_symbols(return_descriptor, symbols);
                }
            }
        }
        ApiMember::Event {
            parameters,
            security,
            tags,
            ..
        } => {
            if is_public_member(security, tags) {
                for parameter in parameters {
                    record_value_type_symbol(&parameter.value_type, symbols);
                }
            }
        }
    }
}

fn record_return_type_symbols(return_type: &ApiReturnType, symbols: &mut ReferencedSymbols) {
    match return_type {
        ApiReturnType::Single(value_type) => record_value_type_symbol(value_type, symbols),
        ApiReturnType::Multiple(value_types) => {
            for value_type in value_types {
                record_value_type_symbol(value_type, symbols);
            }
        }
    }
}

fn record_value_type_symbol(value_type: &ApiValueType, symbols: &mut ReferencedSymbols) {
    let base_name = strip_optional_suffix(&value_type.name);
    match &value_type.category {
        ApiTypeCategory::Class => {
            symbols.classes.insert(base_name.to_owned());
        }
        ApiTypeCategory::Enum => {
            symbols.enums.insert(base_name.to_owned());
        }
        ApiTypeCategory::DataType => match classify_builtin_datatype(base_name) {
            None => {
                symbols.data_types.insert(base_name.to_owned());
            }
            Some(BuiltinDataType::Alias(canonical_name)) => {
                symbols.data_types.insert(canonical_name.to_owned());
            }
            Some(
                BuiltinDataType::InstanceList
                | BuiltinDataType::SignalVariant
                | BuiltinDataType::Connection
                | BuiltinDataType::LuauFunction
                | BuiltinDataType::LuauBuffer,
            ) => {}
        },
        ApiTypeCategory::Primitive | ApiTypeCategory::Group | ApiTypeCategory::Other(_) => {}
    }
}

fn collapse_empty_intermediaries(
    selected_classes: &BTreeSet<String>,
    classes_by_name: &BTreeMap<&str, &ApiClass>,
    object_members: &[ApiMember],
    referenced: &ReferencedSymbols,
) -> BTreeSet<String> {
    let mut kept = BTreeSet::new();
    for class_name in selected_classes {
        if class_name == "Instance" {
            kept.insert(class_name.clone());
            continue;
        }
        let Some(class) = classes_by_name.get(class_name.as_str()) else {
            continue;
        };
        let is_not_creatable = has_tag(&class.tags, "NotCreatable")
            || NON_CREATABLE_CLASS_OVERRIDES.contains(&class.name.as_str());
        let is_service = has_tag(&class.tags, "Service");
        let is_referenced = referenced.classes.contains(class_name);
        let has_members = has_any_public_member(class, object_members);
        if is_not_creatable && !is_service && !is_referenced && !has_members {
            continue;
        }
        kept.insert(class_name.clone());
    }
    kept
}

#[must_use]
fn has_any_public_member(class: &ApiClass, object_members: &[ApiMember]) -> bool {
    let own_public = class
        .members
        .iter()
        .any(|member| is_kept_member(&class.name, member));
    if own_public {
        return true;
    }
    if class.name == "Instance" {
        return object_members
            .iter()
            .any(|member| is_kept_member(&class.name, member));
    }
    false
}

#[must_use]
fn is_kept_member(class_name: &str, member: &ApiMember) -> bool {
    if is_overridden_instance_member(class_name, member) || !is_emittable_member_name(member) {
        return false;
    }
    match member {
        ApiMember::Property { security, tags, .. } => {
            match classify_property_access(security, tags) {
                PropertyAccess::ReadOnly
                | PropertyAccess::WriteOnly
                | PropertyAccess::ReadWrite => true,
                PropertyAccess::Inaccessible => false,
            }
        }
        ApiMember::Function { security, tags, .. }
        | ApiMember::Event { security, tags, .. }
        | ApiMember::Callback { security, tags, .. } => is_public_member(security, tags),
    }
}

#[must_use]
fn is_emittable_member_name(member: &ApiMember) -> bool {
    match member {
        ApiMember::Property { name, .. }
        | ApiMember::Event { name, .. }
        | ApiMember::Callback { name, .. } => is_valid_external_identifier(name),
        ApiMember::Function { name, .. } => {
            is_valid_external_identifier(name) && !is_luau_keyword(name)
        }
    }
}

#[must_use]
fn is_overridden_instance_member(class_name: &str, member: &ApiMember) -> bool {
    if class_name != "Instance" {
        return false;
    }
    let member_name = match member {
        ApiMember::Property { name, .. }
        | ApiMember::Function { name, .. }
        | ApiMember::Event { name, .. }
        | ApiMember::Callback { name, .. } => name.as_str(),
    };
    INSTANCE_OVERRIDDEN_MEMBERS.contains(&member_name)
}

fn resolve_effective_superclasses(
    kept_classes: &BTreeSet<String>,
    classes_by_name: &BTreeMap<&str, &ApiClass>,
) -> Result<BTreeMap<String, String>, HierarchyError> {
    let mut parents = BTreeMap::new();
    for class_name in kept_classes {
        if class_name == "Instance" {
            continue;
        }
        let mut cursor = class_name.as_str();
        let mut visited = BTreeSet::new();
        let parent = loop {
            if !visited.insert(cursor) {
                return Err(HierarchyError::CyclicSuperclass {
                    class_name: class_name.clone(),
                });
            }
            let Some(class) = classes_by_name.get(cursor) else {
                break "Instance".to_owned();
            };
            let next = class.superclass.as_str();
            if kept_classes.contains(next) {
                break next.to_owned();
            }
            if next == "<<<ROOT>>>" || next.is_empty() {
                break "Instance".to_owned();
            }
            cursor = next;
        };
        parents.insert(class_name.clone(), parent);
    }
    Ok(parents)
}

fn allocate_instance_type_names(
    kept_instance_classes: &BTreeSet<String>,
    registry: &mut TypeNameRegistry,
) -> BTreeMap<String, String> {
    let mut mapping = BTreeMap::new();
    for class_name in kept_instance_classes {
        if class_name == "Instance" {
            mapping.insert(class_name.clone(), "Instance".to_owned());
            continue;
        }
        let gleam_name = registry.claim(class_name, TypeCollisionKind::Class);
        mapping.insert(class_name.clone(), gleam_name);
    }
    mapping
}

fn allocate_opaque_class_types(
    referenced: &ReferencedSymbols,
    kept_instance_classes: &BTreeSet<String>,
    registry: &mut TypeNameRegistry,
) -> (Vec<OpaqueTypeModel>, BTreeMap<String, String>) {
    let mut models = Vec::new();
    let mut names = BTreeMap::new();
    for class_name in &referenced.classes {
        if kept_instance_classes.contains(class_name) {
            continue;
        }
        let gleam_type_name = registry.claim(class_name, TypeCollisionKind::Class);
        names.insert(class_name.clone(), gleam_type_name.clone());
        models.push(OpaqueTypeModel {
            raw_name: class_name.clone(),
            gleam_type_name,
        });
    }
    (models, names)
}

fn allocate_data_types(
    referenced: &ReferencedSymbols,
    opaque_class_names: &BTreeMap<String, String>,
    registry: &mut TypeNameRegistry,
) -> (Vec<OpaqueTypeModel>, BTreeMap<String, String>) {
    let mut all_names = BTreeSet::new();
    for core_name in CORE_DATA_TYPES {
        all_names.insert((*core_name).to_owned());
    }
    for referenced_name in &referenced.data_types {
        all_names.insert(referenced_name.clone());
    }

    let mut models = Vec::new();
    let mut names = BTreeMap::new();
    for raw_name in all_names {
        if let Some(existing_opaque) = opaque_class_names.get(&raw_name) {
            names.insert(raw_name, existing_opaque.clone());
            continue;
        }
        let gleam_type_name = registry.claim(&raw_name, TypeCollisionKind::Data);
        names.insert(raw_name.clone(), gleam_type_name.clone());
        models.push(OpaqueTypeModel {
            raw_name,
            gleam_type_name,
        });
    }
    (models, names)
}

fn build_enums(
    api_enums: &[ApiEnum],
    referenced_enums: &BTreeSet<String>,
) -> BTreeMap<String, EnumModel> {
    let mut wanted: BTreeSet<&str> = CORE_ENUMS.iter().copied().collect();
    for referenced_name in referenced_enums {
        wanted.insert(referenced_name.as_str());
    }

    let mut sorted_enums: Vec<&ApiEnum> = api_enums
        .iter()
        .filter(|api_enum| wanted.contains(api_enum.name.as_str()))
        .collect();
    sorted_enums.sort_by(|left, right| left.name.cmp(&right.name));

    let mut claimed_modules = BTreeSet::new();
    let mut result = BTreeMap::new();
    for api_enum in sorted_enums {
        if !referenced_enums.contains(&api_enum.name) && has_tag(&api_enum.tags, "Deprecated") {
            continue;
        }
        let module_name = allocate_unique_module_name(
            &api_enum.name,
            &mut claimed_modules,
            ModuleCollisionKind::Enum,
        );
        let gleam_type_name = safe_enum_type_name(&api_enum.name);
        let import_alias = match module_name.as_str() {
            "types" | "option" => format!("{module_name}_enum"),
            _ => module_name.clone(),
        };
        let items = build_enum_items(&api_enum.name, &api_enum.items);
        result.insert(
            api_enum.name.clone(),
            EnumModel {
                raw_name: api_enum.name.clone(),
                gleam_type_name,
                module_name,
                import_alias,
                items,
            },
        );
    }
    result
}

fn build_enum_items(enum_name: &str, items: &[ApiEnumItem]) -> Vec<EnumItemModel> {
    if !is_valid_enum_segment(enum_name) {
        return Vec::new();
    }
    let mut claimed_names = BTreeSet::new();
    let mut resolved = Vec::new();
    for item in items {
        if has_tag(&item.tags, "Deprecated") || !is_valid_enum_segment(&item.name) {
            continue;
        }
        let base_name = sanitize_gleam_identifier(&item.name, IdentifierKind::EnumItem);
        let function_name = claim_unique_identifier(&mut claimed_names, &base_name);
        resolved.push(EnumItemModel {
            raw_name: item.name.clone(),
            function_name,
        });
    }
    resolved
}

struct ClaimedClassModules {
    services: BTreeSet<String>,
    instances: BTreeSet<String>,
}

impl ClaimedClassModules {
    fn new() -> Self {
        Self {
            services: BTreeSet::new(),
            instances: BTreeSet::new(),
        }
    }

    fn for_service_kind(&mut self, service_kind: ClassServiceKind) -> &mut BTreeSet<String> {
        match service_kind {
            ClassServiceKind::Service => &mut self.services,
            ClassServiceKind::NonService => &mut self.instances,
        }
    }
}

fn build_instance_class_models(
    context: &ClassModelContext<'_>,
) -> Result<BTreeMap<String, InstanceClassModel>, HierarchyError> {
    let mut claimed_modules = ClaimedClassModules::new();
    let mut models = BTreeMap::new();

    for class_name in context.kept_classes {
        let Some(class) = context.classes_by_name.get(class_name.as_str()) else {
            continue;
        };
        let Some(gleam_type_name) = context.instance_gleam_types.get(class_name) else {
            continue;
        };
        let ancestor_types = build_ancestor_type_chain(class_name, context)?;
        let leaf_kind = classify_leaf_kind(class_name, context.non_leaf_classes);
        let creation_kind = classify_creation_kind(class);
        let service_kind = classify_service_kind(class);
        let members = resolve_class_members(class, context.object_members, context.resolver);
        let emit_module = build_module_emission(
            class_name,
            creation_kind,
            service_kind,
            members,
            &mut claimed_modules,
        );

        models.insert(
            class_name.clone(),
            InstanceClassModel {
                raw_name: class_name.clone(),
                gleam_type_name: gleam_type_name.clone(),
                ancestor_types,
                leaf_kind,
                emit_module,
            },
        );
    }

    Ok(models)
}

#[must_use]
fn classify_leaf_kind(class_name: &str, non_leaf_classes: &BTreeSet<String>) -> ClassLeafKind {
    if class_name == "Instance" || non_leaf_classes.contains(class_name) {
        return ClassLeafKind::NonLeaf;
    }
    ClassLeafKind::Leaf
}

#[must_use]
fn classify_creation_kind(class: &ApiClass) -> ClassCreationKind {
    if class.name == "Instance"
        || NON_CREATABLE_CLASS_OVERRIDES.contains(&class.name.as_str())
        || has_tag(&class.tags, "NotCreatable")
        || has_tag(&class.tags, "Deprecated")
    {
        return ClassCreationKind::NotCreatable;
    }
    ClassCreationKind::Creatable
}

#[must_use]
fn classify_service_kind(class: &ApiClass) -> ClassServiceKind {
    if has_tag(&class.tags, "Service") && !has_tag(&class.tags, "Deprecated") {
        return ClassServiceKind::Service;
    }
    ClassServiceKind::NonService
}

fn build_module_emission(
    class_name: &str,
    creation_kind: ClassCreationKind,
    service_kind: ClassServiceKind,
    members: Vec<ResolvedMember>,
    claimed_modules: &mut ClaimedClassModules,
) -> ModuleEmission {
    let should_emit = match (creation_kind, service_kind) {
        (
            ClassCreationKind::Creatable,
            ClassServiceKind::Service | ClassServiceKind::NonService,
        )
        | (ClassCreationKind::NotCreatable, ClassServiceKind::Service) => true,
        (ClassCreationKind::NotCreatable, ClassServiceKind::NonService) => {
            class_name == "Instance" || !members.is_empty()
        }
    };
    if !should_emit {
        return ModuleEmission::TypeOnly;
    }
    let module_name = allocate_unique_module_name(
        class_name,
        claimed_modules.for_service_kind(service_kind),
        ModuleCollisionKind::Class,
    );
    ModuleEmission::Emit {
        module_name,
        creation_kind,
        service_kind,
        members,
    }
}

#[must_use]
fn classify_yield_kind(tags: &[ApiTag]) -> YieldKind {
    if member_yields(tags) {
        return YieldKind::Yielding;
    }
    YieldKind::Synchronous
}

fn build_ancestor_type_chain(
    class_name: &str,
    context: &ClassModelContext<'_>,
) -> Result<Vec<String>, HierarchyError> {
    let mut chain = Vec::new();
    let mut visited = BTreeSet::new();
    let mut current = class_name;
    loop {
        if !visited.insert(current) {
            return Err(HierarchyError::CyclicSuperclass {
                class_name: class_name.to_owned(),
            });
        }
        if let Some(gleam_type) = context.instance_gleam_types.get(current) {
            chain.push(gleam_type.clone());
        }
        if current == "Instance" {
            break;
        }
        match context.effective_superclasses.get(current) {
            Some(parent) => current = parent.as_str(),
            None => break,
        }
    }
    chain.reverse();
    Ok(chain)
}

fn resolve_class_members(
    class: &ApiClass,
    object_members: &[ApiMember],
    resolver: &TypeResolver<'_>,
) -> Vec<ResolvedMember> {
    if class.name != "Instance" && has_tag(&class.tags, "Deprecated") {
        return Vec::new();
    }
    let mut members = Vec::new();
    if class.name == "Instance" {
        for member in object_members {
            if let Some(resolved) = resolve_member(&class.name, member, resolver) {
                members.push(resolved);
            }
        }
    }
    for member in &class.members {
        if let Some(resolved) = resolve_member(&class.name, member, resolver) {
            members.push(resolved);
        }
    }
    members
}

fn resolve_member(
    class_name: &str,
    member: &ApiMember,
    resolver: &TypeResolver<'_>,
) -> Option<ResolvedMember> {
    if is_overridden_instance_member(class_name, member) || !is_emittable_member_name(member) {
        return None;
    }
    match member {
        ApiMember::Property {
            name,
            value_type,
            security,
            tags,
        } => resolve_property_member(
            MemberIdentity {
                class_name,
                member_name: name,
            },
            value_type,
            security,
            tags,
            resolver,
        ),
        ApiMember::Function {
            name,
            parameters,
            return_type,
            security,
            tags,
        } => {
            if !is_public_member(security, tags) {
                return None;
            }
            let identity = MemberIdentity {
                class_name,
                member_name: name,
            };
            Some(ResolvedMember::Method {
                raw_name: name.clone(),
                parameters: resolve_parameters_with_overrides(
                    identity,
                    parameters,
                    NULLABLE_METHOD_PARAMETERS,
                    resolver,
                ),
                return_shape: resolve_return_type(return_type.as_ref(), resolver),
                yield_kind: classify_yield_kind(tags),
            })
        }
        ApiMember::Event {
            name,
            parameters,
            security,
            tags,
        } => {
            if !is_public_member(security, tags) {
                return None;
            }
            let identity = MemberIdentity {
                class_name,
                member_name: name,
            };
            Some(ResolvedMember::Event {
                raw_name: name.clone(),
                parameters: resolve_parameters_with_overrides(
                    identity,
                    parameters,
                    NULLABLE_EVENT_PARAMETERS,
                    resolver,
                ),
            })
        }
        ApiMember::Callback {
            name,
            parameters,
            return_type,
            security,
            tags,
        } => {
            if !is_public_member(security, tags) {
                return None;
            }
            let identity = MemberIdentity {
                class_name,
                member_name: name,
            };
            Some(ResolvedMember::Callback {
                raw_name: name.clone(),
                parameters: resolve_parameters_with_overrides(identity, parameters, &[], resolver),
                return_shape: resolve_return_type(return_type.as_ref(), resolver),
            })
        }
    }
}

fn resolve_property_member(
    identity: MemberIdentity<'_>,
    value_type: &ApiValueType,
    security: &ApiSecurity,
    tags: &[ApiTag],
    resolver: &TypeResolver<'_>,
) -> Option<ResolvedMember> {
    let access = classify_property_access(security, tags);
    match access {
        PropertyAccess::Inaccessible => None,
        PropertyAccess::ReadOnly | PropertyAccess::WriteOnly | PropertyAccess::ReadWrite => {
            let mut slot = resolver.resolve_slot(value_type);
            if is_nullable_property(identity) {
                slot.nullability = Nullability::Nullable;
            }
            Some(ResolvedMember::Property {
                raw_name: identity.member_name.to_owned(),
                access,
                slot,
            })
        }
    }
}

fn resolve_parameters_with_overrides(
    identity: MemberIdentity<'_>,
    parameters: &[ApiParameter],
    overrides: &[MemberParameterOverride],
    resolver: &TypeResolver<'_>,
) -> Vec<ResolvedParameter> {
    parameters
        .iter()
        .enumerate()
        .map(|(index, parameter)| {
            let mut slot = resolver.resolve_slot(&parameter.value_type);
            if is_nullable_parameter(identity, index, overrides) {
                slot.nullability = Nullability::Nullable;
            }
            ResolvedParameter {
                raw_name: parameter.name.clone(),
                slot,
            }
        })
        .collect()
}

#[must_use]
fn is_nullable_property(identity: MemberIdentity<'_>) -> bool {
    NULLABLE_PROPERTIES.iter().any(|entry| {
        entry.class_name == identity.class_name && entry.member_name == identity.member_name
    })
}

#[must_use]
fn is_nullable_parameter(
    identity: MemberIdentity<'_>,
    parameter_index: usize,
    overrides: &[MemberParameterOverride],
) -> bool {
    overrides.iter().any(|entry| {
        entry.class_name == identity.class_name
            && entry.member_name == identity.member_name
            && entry.parameter_index == parameter_index
    })
}

fn resolve_return_type(
    return_type: Option<&ApiReturnType>,
    resolver: &TypeResolver<'_>,
) -> ResolvedReturn {
    let Some(return_descriptor) = return_type else {
        return ResolvedReturn::Unit;
    };
    match return_descriptor {
        ApiReturnType::Single(value_type) => {
            single_return_from_slot(resolver.resolve_slot(value_type))
        }
        ApiReturnType::Multiple(value_types) => match value_types.as_slice() {
            [] => ResolvedReturn::Unit,
            [single] => single_return_from_slot(resolver.resolve_slot(single)),
            multiple => {
                let slots = multiple
                    .iter()
                    .map(|value_type| resolver.resolve_slot(value_type))
                    .collect();
                ResolvedReturn::Tuple(slots)
            }
        },
    }
}

#[must_use]
fn single_return_from_slot(slot: TypedSlot) -> ResolvedReturn {
    match slot.base_type {
        ResolvedType::Nil => ResolvedReturn::Unit,
        ResolvedType::String
        | ResolvedType::Bool
        | ResolvedType::Int
        | ResolvedType::Float
        | ResolvedType::Variant
        | ResolvedType::Connection
        | ResolvedType::SignalVariant
        | ResolvedType::InstanceList
        | ResolvedType::VariantList
        | ResolvedType::DataType(_)
        | ResolvedType::OpaqueClass(_)
        | ResolvedType::InstanceClass(_)
        | ResolvedType::Enum(_) => ResolvedReturn::Single(slot),
    }
}

impl TypeResolver<'_> {
    #[must_use]
    fn resolve_slot(&self, value_type: &ApiValueType) -> TypedSlot {
        let (base_name, nullability) = match value_type.name.strip_suffix('?') {
            Some(stripped) => (stripped, Nullability::Nullable),
            None => (value_type.name.as_str(), Nullability::NonNullable),
        };
        let base_type = match &value_type.category {
            ApiTypeCategory::Primitive => match base_name {
                "string" => ResolvedType::String,
                "bool" => ResolvedType::Bool,
                "int" | "int64" => ResolvedType::Int,
                "float" | "double" | "number" => ResolvedType::Float,
                "null" | "void" => ResolvedType::Nil,
                "buffer" => ResolvedType::DataType("LuauBuffer".to_owned()),
                "Function" => ResolvedType::DataType("LuauFunction".to_owned()),
                _ => ResolvedType::Variant,
            },
            ApiTypeCategory::Group => match base_name {
                "Instances" | "Objects" => ResolvedType::InstanceList,
                "Array" => ResolvedType::VariantList,
                _ => ResolvedType::Variant,
            },
            ApiTypeCategory::DataType => match classify_builtin_datatype(base_name) {
                Some(BuiltinDataType::InstanceList) => ResolvedType::InstanceList,
                Some(BuiltinDataType::SignalVariant) => ResolvedType::SignalVariant,
                Some(BuiltinDataType::Connection) => ResolvedType::Connection,
                Some(BuiltinDataType::LuauFunction) => {
                    ResolvedType::DataType("LuauFunction".to_owned())
                }
                Some(BuiltinDataType::LuauBuffer) => {
                    ResolvedType::DataType("LuauBuffer".to_owned())
                }
                Some(BuiltinDataType::Alias(canonical_name)) => {
                    self.resolve_registered_datatype(canonical_name)
                }
                None => self.resolve_registered_datatype(base_name),
            },
            ApiTypeCategory::Class => {
                if self.kept_instance_classes.contains(base_name) {
                    ResolvedType::InstanceClass(base_name.to_owned())
                } else if let Some(gleam_name) = self.opaque_class_names.get(base_name) {
                    ResolvedType::OpaqueClass(gleam_name.clone())
                } else {
                    ResolvedType::Variant
                }
            }
            ApiTypeCategory::Enum => {
                if self.enum_names.contains(base_name) {
                    ResolvedType::Enum(base_name.to_owned())
                } else {
                    ResolvedType::Variant
                }
            }
            ApiTypeCategory::Other(_) => ResolvedType::Variant,
        };
        TypedSlot {
            base_type,
            nullability,
        }
    }

    #[must_use]
    fn resolve_registered_datatype(&self, raw_name: &str) -> ResolvedType {
        match self.data_type_names.get(raw_name) {
            Some(gleam_name) => ResolvedType::DataType(gleam_name.clone()),
            None => ResolvedType::Variant,
        }
    }
}

#[must_use]
fn classify_builtin_datatype(name: &str) -> Option<BuiltinDataType> {
    match name {
        "Instances" | "Objects" => Some(BuiltinDataType::InstanceList),
        "RBXScriptSignal" => Some(BuiltinDataType::SignalVariant),
        "RBXScriptConnection" => Some(BuiltinDataType::Connection),
        "Function" => Some(BuiltinDataType::LuauFunction),
        "buffer" => Some(BuiltinDataType::LuauBuffer),
        "CoordinateFrame" => Some(BuiltinDataType::Alias("CFrame")),
        "Rect2D" => Some(BuiltinDataType::Alias("Rect")),
        _ => None,
    }
}

#[must_use]
fn strip_optional_suffix(name: &str) -> &str {
    match name.strip_suffix('?') {
        Some(stripped) => stripped,
        None => name,
    }
}
