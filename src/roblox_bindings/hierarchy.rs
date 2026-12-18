use std::collections::{BTreeMap, BTreeSet};

use crate::luau::syntax::is_luau_identifier;

use super::{
    api_dump::{
        ApiClass, ApiDump, ApiFlag, ApiMember, ApiReturnType, ApiTypeCategory, ApiValueType,
        BuiltinDataType, PropertyAccess, api_member_name, classify_builtin_datatype,
        classify_property_access, has_flag, is_public_member, strip_optional_suffix,
    },
    api_model::{ClassCreationKind, ClassLeafKind, ClassServiceKind},
    gleam_names::is_valid_external_identifier,
};

/// Why a Roblox API dump could not be resolved into a valid Gleam type hierarchy.
#[derive(Debug, thiserror::Error)]
pub(super) enum HierarchyError {
    /// The dump did not declare Roblox's root `Instance` class.
    #[error("API dump does not contain the root `Instance` class ({class_count} classes)")]
    MissingInstanceClass {
        /// Number of classes present in the parsed API dump.
        class_count: usize,
    },
    /// A class superclass chain formed a cycle.
    #[error("superclass cycle detected while resolving `{class_name}`")]
    CyclicSuperclass {
        /// The class where the cycle was encountered.
        class_name: String,
    },
}

/// Roblox symbols referenced by public members of the selected `Instance` classes.
pub(super) struct ReferencedSymbols {
    /// Referenced Roblox class names.
    pub(super) classes: BTreeSet<String>,
    /// Referenced Roblox enum names.
    pub(super) enums: BTreeSet<String>,
    /// Referenced non-builtin Roblox `DataType` names.
    pub(super) data_types: BTreeSet<String>,
}

/// Override lists controlling which classes and `Instance` members participate in the hierarchy.
#[derive(Clone, Copy)]
pub(super) struct HierarchyOverrides<'a> {
    /// `Instance` member names replaced by hand-authored helpers.
    pub(super) overridden_instance_members: &'a [&'a str],
    /// Class names treated as non-creatable even when untagged in the dump.
    pub(super) non_creatable_class_overrides: &'a [&'a str],
}

/// Resolved Roblox `Instance` hierarchy after filtering deprecated and empty intermediary classes.
pub(super) struct ResolvedHierarchy<'a> {
    /// All API classes indexed by raw Roblox class name.
    pub(super) classes_by_name: BTreeMap<&'a str, &'a ApiClass>,
    /// Members inherited from `Object` onto `Instance`.
    pub(super) object_members: &'a [ApiMember],
    /// Symbols referenced by public members of selected classes.
    pub(super) referenced: ReferencedSymbols,
    /// Kept `Instance`-descendant class names after intermediary collapsing.
    pub(super) kept_instance_classes: BTreeSet<String>,
    /// Nearest kept superclass for each kept non-root class.
    pub(super) effective_superclasses: BTreeMap<String, String>,
    /// Kept classes that have at least one kept subclass.
    pub(super) non_leaf_classes: BTreeSet<String>,
}

/// Resolves the `Instance` class graph, referenced symbols, and collapsed superclass links.
pub(super) fn resolve_class_hierarchy<'a>(
    dump: &'a ApiDump,
    overrides: HierarchyOverrides<'_>,
) -> Result<ResolvedHierarchy<'a>, HierarchyError> {
    let classes_by_name: BTreeMap<&str, &ApiClass> = dump
        .classes
        .iter()
        .map(|class| (class.name.as_str(), class))
        .collect();
    if !classes_by_name.contains_key("Instance") {
        return Err(HierarchyError::MissingInstanceClass {
            class_count: dump.classes.len(),
        });
    }

    let instance_descendants = collect_instance_descendants(&classes_by_name)?;
    let initial_selected: BTreeSet<String> = instance_descendants
        .iter()
        .filter(|class_name| {
            *class_name == "Instance" || is_undeprecated_class(&classes_by_name, class_name)
        })
        .cloned()
        .collect();

    let object_members: &[ApiMember] = match classes_by_name.get("Object") {
        Some(object_class) => object_class.members.as_slice(),
        None => &[],
    };

    let referenced = collect_referenced_symbols(
        &initial_selected,
        &classes_by_name,
        object_members,
        overrides.overridden_instance_members,
    );

    let mut selected_with_refs = initial_selected;
    for referenced_class in &referenced.classes {
        if instance_descendants.contains(referenced_class) {
            selected_with_refs.insert(referenced_class.clone());
        }
    }

    let kept_instance_classes = collapse_empty_intermediaries(
        &selected_with_refs,
        &classes_by_name,
        &referenced,
        overrides,
    );

    let effective_superclasses =
        resolve_effective_superclasses(&kept_instance_classes, &classes_by_name)?;
    let non_leaf_classes: BTreeSet<String> = effective_superclasses.values().cloned().collect();

    Ok(ResolvedHierarchy {
        classes_by_name,
        object_members,
        referenced,
        kept_instance_classes,
        effective_superclasses,
        non_leaf_classes,
    })
}

/// Builds the ordered Gleam phantom type chain from `Instance` down to `class_name`.
pub(super) fn build_ancestor_type_chain(
    class_name: &str,
    hierarchy: &ResolvedHierarchy<'_>,
    instance_gleam_types: &BTreeMap<String, String>,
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
        if let Some(gleam_type) = instance_gleam_types.get(current) {
            chain.push(gleam_type.clone());
        }
        if current == "Instance" {
            break;
        }
        match hierarchy.effective_superclasses.get(current) {
            Some(parent) => current = parent.as_str(),
            None => break,
        }
    }
    chain.reverse();
    Ok(chain)
}

/// Classifies whether `class_name` has any kept subclasses in `hierarchy`.
#[must_use]
pub(super) fn classify_leaf_kind(
    class_name: &str,
    hierarchy: &ResolvedHierarchy<'_>,
) -> ClassLeafKind {
    if class_name == "Instance" || hierarchy.non_leaf_classes.contains(class_name) {
        return ClassLeafKind::NonLeaf;
    }
    ClassLeafKind::Leaf
}

/// Classifies whether `class` can be instantiated with `Instance.new`.
#[must_use]
pub(super) fn classify_creation_kind(
    class: &ApiClass,
    non_creatable_class_overrides: &[&str],
) -> ClassCreationKind {
    if class.name == "Instance"
        || non_creatable_class_overrides.contains(&class.name.as_str())
        || has_flag(&class.tags, &ApiFlag::NotCreatable)
        || has_flag(&class.tags, &ApiFlag::Deprecated)
    {
        return ClassCreationKind::NotCreatable;
    }
    ClassCreationKind::Creatable
}

/// Classifies whether `class` is a non-deprecated Roblox singleton service.
#[must_use]
pub(super) fn classify_service_kind(class: &ApiClass) -> ClassServiceKind {
    if has_flag(&class.tags, &ApiFlag::Service) && !has_flag(&class.tags, &ApiFlag::Deprecated) {
        return ClassServiceKind::Service;
    }
    ClassServiceKind::NonService
}

/// Returns whether a Roblox member name can be emitted as an `@external` target.
#[must_use]
pub(super) fn is_emittable_member_name(member: &ApiMember) -> bool {
    match member {
        ApiMember::Property { name, .. }
        | ApiMember::Event { name, .. }
        | ApiMember::Callback { name, .. } => is_valid_external_identifier(name),
        ApiMember::Function { name, .. } => is_luau_identifier(name),
    }
}

/// Returns whether `member` on `class_name` is superseded by a hand-authored `Instance` helper.
#[must_use]
pub(super) fn is_overridden_instance_member(
    class_name: &str,
    member: &ApiMember,
    overridden_instance_members: &[&str],
) -> bool {
    class_name == "Instance" && overridden_instance_members.contains(&api_member_name(member))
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

fn is_undeprecated_class(classes_by_name: &BTreeMap<&str, &ApiClass>, class_name: &str) -> bool {
    match classes_by_name.get(class_name) {
        Some(class) => !has_flag(&class.tags, &ApiFlag::Deprecated),
        None => false,
    }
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
    overridden_instance_members: &[&str],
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
            collect_member_symbols(
                class_name,
                member,
                overridden_instance_members,
                &mut symbols,
            );
        }
        if class_name == "Instance" {
            for member in object_members {
                collect_member_symbols(
                    class_name,
                    member,
                    overridden_instance_members,
                    &mut symbols,
                );
            }
        }
    }
    symbols
}

fn collect_member_symbols(
    class_name: &str,
    member: &ApiMember,
    overridden_instance_members: &[&str],
    symbols: &mut ReferencedSymbols,
) {
    if is_overridden_instance_member(class_name, member, overridden_instance_members)
        || !is_emittable_member_name(member)
    {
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
    referenced: &ReferencedSymbols,
    overrides: HierarchyOverrides<'_>,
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
        let creation_kind = classify_creation_kind(class, overrides.non_creatable_class_overrides);
        let service_kind = classify_service_kind(class);
        let keep_class = match (creation_kind, service_kind) {
            (
                ClassCreationKind::Creatable,
                ClassServiceKind::Service | ClassServiceKind::NonService,
            )
            | (ClassCreationKind::NotCreatable, ClassServiceKind::Service) => true,
            (ClassCreationKind::NotCreatable, ClassServiceKind::NonService) => {
                referenced.classes.contains(class_name)
                    || has_any_public_member(class, overrides.overridden_instance_members)
            }
        };
        if keep_class {
            kept.insert(class_name.clone());
        }
    }
    kept
}

#[must_use]
fn has_any_public_member(class: &ApiClass, overridden_instance_members: &[&str]) -> bool {
    class
        .members
        .iter()
        .any(|member| is_kept_member(&class.name, member, overridden_instance_members))
}

#[must_use]
fn is_kept_member(
    class_name: &str,
    member: &ApiMember,
    overridden_instance_members: &[&str],
) -> bool {
    if is_overridden_instance_member(class_name, member, overridden_instance_members)
        || !is_emittable_member_name(member)
    {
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
