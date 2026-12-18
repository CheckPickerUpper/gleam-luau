use std::collections::{BTreeMap, BTreeSet};

use super::{
    api_dump::{
        ApiClass, ApiDump, ApiEnum, ApiEnumItem, ApiFlag, ApiMember, ApiParameter, ApiReturnType,
        ApiSecurity, ApiTag, ApiTypeCategory, ApiValueType, BuiltinDataType, PropertyAccess,
        api_member_name, classify_builtin_datatype, classify_property_access, has_flag,
        is_public_member, member_yields,
    },
    api_model::{
        ClassCreationKind, ClassServiceKind, EnumItemModel, EnumModel, InstanceClassModel,
        ModuleEmission, Nullability, OpaqueTypeModel, ResolvedMember, ResolvedParameter,
        ResolvedReturn, ResolvedType, RobloxApiModel, TypedSlot, YieldKind,
        single_return_from_slot,
    },
    gleam_names::{
        IdentifierKind, ModuleCollisionKind, TypeCollisionKind, TypeNameRegistry,
        allocate_unique_module_name, claim_unique_identifier, is_valid_enum_segment,
        safe_enum_type_name, sanitize_gleam_identifier,
    },
    hierarchy::{
        HierarchyError, HierarchyOverrides, ReferencedSymbols, ResolvedHierarchy,
        build_ancestor_type_chain, classify_creation_kind, classify_leaf_kind,
        classify_service_kind, is_emittable_member_name, is_overridden_instance_member,
        resolve_class_hierarchy,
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
    "NumberSequenceKeypoint",
    "ColorSequence",
    "ColorSequenceKeypoint",
    "Random",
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
    "RaycastFilterType",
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

struct TypeResolver<'a> {
    kept_instance_classes: &'a BTreeSet<String>,
    opaque_class_names: &'a BTreeMap<String, String>,
    data_type_names: &'a BTreeMap<String, String>,
    enum_names: &'a BTreeSet<String>,
}

struct ClaimedClassModules {
    services: BTreeSet<String>,
    instances: BTreeSet<String>,
}

#[derive(Clone, Copy)]
enum NullabilityOverride {
    FromDump,
    ForceNullable,
}

fn claimed_modules_for_service_kind(
    claimed_modules: &mut ClaimedClassModules,
    service_kind: ClassServiceKind,
) -> &mut BTreeSet<String> {
    match service_kind {
        ClassServiceKind::Service => &mut claimed_modules.services,
        ClassServiceKind::NonService => &mut claimed_modules.instances,
    }
}

/// Resolves a deserialized Roblox `Full-API-Dump.json` into a collision-free Gleam model.
pub(super) fn build_api_model(dump: &ApiDump) -> Result<RobloxApiModel, HierarchyError> {
    let hierarchy = resolve_class_hierarchy(
        dump,
        HierarchyOverrides {
            overridden_instance_members: INSTANCE_OVERRIDDEN_MEMBERS,
            non_creatable_class_overrides: NON_CREATABLE_CLASS_OVERRIDES,
        },
    )?;

    let mut type_registry = TypeNameRegistry::new();
    let instance_gleam_types =
        allocate_instance_type_names(&hierarchy.kept_instance_classes, &mut type_registry);
    let (opaque_class_types, opaque_class_names) = allocate_opaque_class_types(
        &hierarchy.referenced,
        &hierarchy.kept_instance_classes,
        &mut type_registry,
    );
    let (data_types, data_type_names) = allocate_data_types(
        &hierarchy.referenced,
        &opaque_class_names,
        &mut type_registry,
    );
    let enums = build_enums(&dump.enums, &hierarchy.referenced.enums);
    let enum_names: BTreeSet<String> = enums.keys().cloned().collect();

    let resolver = TypeResolver {
        kept_instance_classes: &hierarchy.kept_instance_classes,
        opaque_class_names: &opaque_class_names,
        data_type_names: &data_type_names,
        enum_names: &enum_names,
    };
    let instance_classes =
        build_instance_class_models(&hierarchy, &instance_gleam_types, &resolver)?;

    Ok(RobloxApiModel {
        instance_classes,
        opaque_class_types,
        data_types,
        enums,
    })
}

fn allocate_instance_type_names(
    kept_instance_classes: &BTreeSet<String>,
    registry: &mut TypeNameRegistry,
) -> BTreeMap<String, String> {
    kept_instance_classes
        .iter()
        .map(|class_name| {
            let gleam_name = match class_name.as_str() {
                "Instance" => "Instance".to_owned(),
                _ => registry.claim(class_name, TypeCollisionKind::CLASS),
            };
            (class_name.clone(), gleam_name)
        })
        .collect()
}

fn register_opaque_type(
    raw_name: &str,
    collision_kind: TypeCollisionKind,
    registry: &mut TypeNameRegistry,
    names: &mut BTreeMap<String, String>,
    models: &mut Vec<OpaqueTypeModel>,
) {
    let gleam_type_name = registry.claim(raw_name, collision_kind);
    names.insert(raw_name.to_owned(), gleam_type_name.clone());
    models.push(OpaqueTypeModel {
        raw_name: raw_name.to_owned(),
        gleam_type_name,
    });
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
        register_opaque_type(
            class_name,
            TypeCollisionKind::CLASS,
            registry,
            &mut names,
            &mut models,
        );
    }
    (models, names)
}

fn allocate_data_types(
    referenced: &ReferencedSymbols,
    opaque_class_names: &BTreeMap<String, String>,
    registry: &mut TypeNameRegistry,
) -> (Vec<OpaqueTypeModel>, BTreeMap<String, String>) {
    let mut all_names: BTreeSet<&str> = CORE_DATA_TYPES.iter().copied().collect();
    all_names.extend(referenced.data_types.iter().map(String::as_str));

    let mut models = Vec::new();
    let mut names = BTreeMap::new();
    for raw_name in all_names {
        if let Some(existing_opaque) = opaque_class_names.get(raw_name) {
            names.insert(raw_name.to_owned(), existing_opaque.clone());
            continue;
        }
        register_opaque_type(
            raw_name,
            TypeCollisionKind::DATA,
            registry,
            &mut names,
            &mut models,
        );
    }
    (models, names)
}

fn build_enums(
    api_enums: &[ApiEnum],
    referenced_enums: &BTreeSet<String>,
) -> BTreeMap<String, EnumModel> {
    let mut wanted: BTreeSet<&str> = CORE_ENUMS.iter().copied().collect();
    wanted.extend(referenced_enums.iter().map(String::as_str));

    let mut sorted_enums: Vec<&ApiEnum> = api_enums
        .iter()
        .filter(|api_enum| wanted.contains(api_enum.name.as_str()))
        .collect();
    sorted_enums.sort_by(|left, right| left.name.cmp(&right.name));

    let mut claimed_modules = BTreeSet::new();
    let mut result = BTreeMap::new();
    for api_enum in sorted_enums {
        if !referenced_enums.contains(&api_enum.name)
            && has_flag(&api_enum.tags, &ApiFlag::Deprecated)
        {
            continue;
        }
        let module_name = allocate_unique_module_name(
            &api_enum.name,
            &mut claimed_modules,
            ModuleCollisionKind::ENUM,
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
        if has_flag(&item.tags, &ApiFlag::Deprecated) || !is_valid_enum_segment(&item.name) {
            continue;
        }
        let base_name = sanitize_gleam_identifier(&item.name, IdentifierKind::ENUM_ITEM);
        let function_name = claim_unique_identifier(&mut claimed_names, &base_name);
        resolved.push(EnumItemModel {
            raw_name: item.name.clone(),
            function_name,
        });
    }
    resolved
}

fn build_instance_class_models(
    hierarchy: &ResolvedHierarchy<'_>,
    instance_gleam_types: &BTreeMap<String, String>,
    resolver: &TypeResolver<'_>,
) -> Result<BTreeMap<String, InstanceClassModel>, HierarchyError> {
    let mut claimed_modules = ClaimedClassModules {
        services: BTreeSet::new(),
        instances: BTreeSet::new(),
    };
    let mut models = BTreeMap::new();

    for class_name in &hierarchy.kept_instance_classes {
        let Some(class) = hierarchy.classes_by_name.get(class_name.as_str()) else {
            continue;
        };
        let Some(gleam_type_name) = instance_gleam_types.get(class_name) else {
            continue;
        };
        let ancestor_types =
            build_ancestor_type_chain(class_name, hierarchy, instance_gleam_types)?;
        let leaf_kind = classify_leaf_kind(class_name, hierarchy);
        let creation_kind = classify_creation_kind(class, NON_CREATABLE_CLASS_OVERRIDES);
        let service_kind = classify_service_kind(class);
        let members = resolve_class_members(class, hierarchy.object_members, resolver);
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
        claimed_modules_for_service_kind(claimed_modules, service_kind),
        ModuleCollisionKind::CLASS,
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

fn resolve_class_members(
    class: &ApiClass,
    object_members: &[ApiMember],
    resolver: &TypeResolver<'_>,
) -> Vec<ResolvedMember> {
    if class.name != "Instance" && has_flag(&class.tags, &ApiFlag::Deprecated) {
        return Vec::new();
    }
    let inherited: &[ApiMember] = match class.name.as_str() {
        "Instance" => object_members,
        _ => &[],
    };
    inherited
        .iter()
        .chain(class.members.iter())
        .filter_map(|member| resolve_member(&class.name, member, resolver))
        .collect()
}

fn resolve_member(
    class_name: &str,
    member: &ApiMember,
    resolver: &TypeResolver<'_>,
) -> Option<ResolvedMember> {
    if is_overridden_instance_member(class_name, member, INSTANCE_OVERRIDDEN_MEMBERS)
        || !is_emittable_member_name(member)
    {
        return None;
    }
    let identity = MemberIdentity {
        class_name,
        member_name: api_member_name(member),
    };
    match member {
        ApiMember::Property {
            value_type,
            security,
            tags,
            ..
        } => resolve_property_member(identity, value_type, security, tags, resolver),
        ApiMember::Function {
            name,
            parameters,
            return_type,
            security,
            tags,
        } if is_public_member(security, tags) => Some(ResolvedMember::Method {
            raw_name: name.clone(),
            parameters: resolve_parameters_with_overrides(
                identity,
                parameters,
                NULLABLE_METHOD_PARAMETERS,
                resolver,
            ),
            return_shape: resolve_return_type(return_type.as_ref(), resolver),
            yield_kind: classify_yield_kind(tags),
        }),
        ApiMember::Event {
            name,
            parameters,
            security,
            tags,
        } if is_public_member(security, tags) => Some(ResolvedMember::Event {
            raw_name: name.clone(),
            parameters: resolve_parameters_with_overrides(
                identity,
                parameters,
                NULLABLE_EVENT_PARAMETERS,
                resolver,
            ),
        }),
        ApiMember::Callback {
            name,
            parameters,
            return_type,
            security,
            tags,
        } if is_public_member(security, tags) => Some(ResolvedMember::Callback {
            raw_name: name.clone(),
            parameters: resolve_parameters_with_overrides(identity, parameters, &[], resolver),
            return_shape: resolve_return_type(return_type.as_ref(), resolver),
        }),
        ApiMember::Function { .. } | ApiMember::Event { .. } | ApiMember::Callback { .. } => None,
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
            let slot = resolve_slot(
                resolver,
                value_type,
                property_nullability_override(identity),
            );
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
            let slot = resolve_slot(
                resolver,
                &parameter.value_type,
                parameter_nullability_override(identity, index, overrides),
            );
            ResolvedParameter {
                raw_name: parameter.name.clone(),
                slot,
            }
        })
        .collect()
}

#[must_use]
fn property_nullability_override(identity: MemberIdentity<'_>) -> NullabilityOverride {
    if NULLABLE_PROPERTIES.iter().any(|entry| {
        entry.class_name == identity.class_name && entry.member_name == identity.member_name
    }) {
        return NullabilityOverride::ForceNullable;
    }
    NullabilityOverride::FromDump
}

#[must_use]
fn parameter_nullability_override(
    identity: MemberIdentity<'_>,
    parameter_index: usize,
    overrides: &[MemberParameterOverride],
) -> NullabilityOverride {
    if overrides.iter().any(|entry| {
        entry.class_name == identity.class_name
            && entry.member_name == identity.member_name
            && entry.parameter_index == parameter_index
    }) {
        return NullabilityOverride::ForceNullable;
    }
    NullabilityOverride::FromDump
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
            let slot = resolve_slot(resolver, value_type, NullabilityOverride::FromDump);
            single_return_from_slot(slot)
        }
        ApiReturnType::Multiple(value_types) => match value_types.as_slice() {
            [] => ResolvedReturn::Unit,
            [single] => {
                let slot = resolve_slot(resolver, single, NullabilityOverride::FromDump);
                single_return_from_slot(slot)
            }
            multiple => {
                let slots = multiple
                    .iter()
                    .map(|value_type| {
                        resolve_slot(resolver, value_type, NullabilityOverride::FromDump)
                    })
                    .collect();
                ResolvedReturn::Tuple(slots)
            }
        },
    }
}

#[must_use]
fn resolve_slot(
    resolver: &TypeResolver<'_>,
    value_type: &ApiValueType,
    nullability_override: NullabilityOverride,
) -> TypedSlot {
    let (base_name, dump_nullability) = match value_type.name.strip_suffix('?') {
        Some(stripped) => (stripped, Nullability::Nullable),
        None => (value_type.name.as_str(), Nullability::NonNullable),
    };
    let nullability = match nullability_override {
        NullabilityOverride::FromDump => dump_nullability,
        NullabilityOverride::ForceNullable => Nullability::Nullable,
    };
    let base_type = match &value_type.category {
        ApiTypeCategory::Primitive => match base_name {
            "string" => ResolvedType::GleamString,
            "bool" => ResolvedType::Bool,
            "int" | "int64" => ResolvedType::Int,
            "float" | "double" | "number" => ResolvedType::Float,
            "null" | "void" => ResolvedType::Nil,
            "buffer" => ResolvedType::DataType("LuauBuffer".to_owned()),
            "Function" => ResolvedType::DataType("LuauFunction".to_owned()),
            _ => ResolvedType::Variant,
        },
        ApiTypeCategory::Group => match base_name {
            "Instances" | "Objects" => ResolvedType::InstanceArray,
            "Array" => ResolvedType::VariantArray,
            _ => ResolvedType::Variant,
        },
        ApiTypeCategory::DataType => match classify_builtin_datatype(base_name) {
            Some(BuiltinDataType::InstanceList) => ResolvedType::InstanceArray,
            Some(BuiltinDataType::SignalVariant) => ResolvedType::SignalVariant,
            Some(BuiltinDataType::Connection) => ResolvedType::Connection,
            Some(BuiltinDataType::LuauFunction) => {
                ResolvedType::DataType("LuauFunction".to_owned())
            }
            Some(BuiltinDataType::LuauBuffer) => ResolvedType::DataType("LuauBuffer".to_owned()),
            Some(BuiltinDataType::Alias(canonical_name)) => {
                resolve_registered_datatype(resolver, canonical_name)
            }
            None => resolve_registered_datatype(resolver, base_name),
        },
        ApiTypeCategory::Class => resolve_class_type(resolver, base_name),
        ApiTypeCategory::Enum => resolve_enum_type(resolver, base_name),
        ApiTypeCategory::Other(_) => ResolvedType::Variant,
    };
    TypedSlot {
        base_type,
        nullability,
    }
}

#[must_use]
fn resolve_class_type(resolver: &TypeResolver<'_>, base_name: &str) -> ResolvedType {
    if resolver.kept_instance_classes.contains(base_name) {
        return ResolvedType::InstanceClass(base_name.to_owned());
    }
    if let Some(gleam_name) = resolver.opaque_class_names.get(base_name) {
        return ResolvedType::OpaqueClass(gleam_name.clone());
    }
    ResolvedType::Variant
}

#[must_use]
fn resolve_enum_type(resolver: &TypeResolver<'_>, base_name: &str) -> ResolvedType {
    if resolver.enum_names.contains(base_name) {
        return ResolvedType::Enum(base_name.to_owned());
    }
    ResolvedType::Variant
}

#[must_use]
fn resolve_registered_datatype(resolver: &TypeResolver<'_>, raw_name: &str) -> ResolvedType {
    match resolver.data_type_names.get(raw_name) {
        Some(gleam_name) => ResolvedType::DataType(gleam_name.clone()),
        None => ResolvedType::Variant,
    }
}
