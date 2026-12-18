use std::collections::{BTreeMap, BTreeSet, btree_map::Entry};
use std::sync::Arc;

use gleam_core::type_::{Type, TypeVar, is_prelude_module};

use super::ts_identifiers::{
    ModuleIdentity, QualifiedTypeName, is_roblox_instance_type, is_roblox_module,
};

#[derive(Clone, Copy)]
pub(super) enum TypeVariance {
    Covariant,
    Contravariant,
    Invariant,
}

impl TypeVariance {
    pub(super) const fn flip(self) -> Self {
        match self {
            Self::Covariant => Self::Contravariant,
            Self::Contravariant => Self::Covariant,
            Self::Invariant => Self::Invariant,
        }
    }

    const fn is_contravariant_or_invariant(self) -> bool {
        match self {
            Self::Covariant => false,
            Self::Contravariant | Self::Invariant => true,
        }
    }
}

const COVARIANT_STDLIB_TYPES: &[(&str, &str)] = &[
    ("gleam/option", "Option"),
    ("gleam/dict", "Dict"),
    ("gleam/set", "Set"),
];

fn is_covariant_named_type(module_identity: ModuleIdentity<'_>, name: &str) -> bool {
    if module_identity.package.is_empty()
        && is_prelude_module(module_identity.module)
        && (name == "List" || name == "Result")
    {
        return true;
    }
    if COVARIANT_STDLIB_TYPES.contains(&(module_identity.module, name)) {
        return true;
    }
    is_roblox_module(module_identity)
        && module_identity.module == "roblox/types"
        && (name == "ClassToken" || name == "Signal" || name == "Array")
}

fn named_argument_variance(
    module_identity: ModuleIdentity<'_>,
    name: &str,
    outer: TypeVariance,
) -> TypeVariance {
    if is_covariant_named_type(module_identity, name) {
        return outer;
    }
    TypeVariance::Invariant
}

#[derive(Clone, Copy)]
pub(super) enum FreeGenericFallback {
    Unknown,
    CovariantNever,
}

#[derive(Clone, Copy)]
pub(super) enum TypeSubstitution<'a> {
    Empty,
    Frame(&'a BTreeMap<u64, SubstitutedType<'a>>),
}

#[derive(Clone, Copy)]
pub(super) struct SubstitutedType<'a> {
    pub(super) type_: &'a Type,
    pub(super) substitution: TypeSubstitution<'a>,
}

impl<'a> TypeSubstitution<'a> {
    pub(super) fn get(self, id: u64) -> Option<SubstitutedType<'a>> {
        match self {
            Self::Empty => None,
            Self::Frame(bindings) => bindings.get(&id).copied(),
        }
    }
}

impl<'a> SubstitutedType<'a> {
    pub(super) const fn unsubstituted(type_: &'a Type) -> Self {
        Self {
            type_,
            substitution: TypeSubstitution::Empty,
        }
    }

    pub(super) const fn with_type<'b>(self, type_: &'b Type) -> SubstitutedType<'b>
    where
        'a: 'b,
    {
        SubstitutedType {
            type_,
            substitution: self.substitution,
        }
    }
}

#[derive(Clone, Copy)]
pub(super) enum GenericResolution<'a> {
    Scope {
        substitution: TypeSubstitution<'a>,
        scope: &'a GenericScope,
    },
    Free {
        substitution: TypeSubstitution<'a>,
        fallback: FreeGenericFallback,
    },
}

impl<'a> GenericResolution<'a> {
    pub(super) const fn substitution(self) -> TypeSubstitution<'a> {
        match self {
            Self::Scope { substitution, .. } | Self::Free { substitution, .. } => substitution,
        }
    }
}

pub(super) const fn invariant_resolution(
    resolution: GenericResolution<'_>,
) -> GenericResolution<'_> {
    match resolution {
        GenericResolution::Scope {
            substitution,
            scope,
        } => GenericResolution::Scope {
            substitution,
            scope,
        },
        GenericResolution::Free { substitution, .. } => GenericResolution::Free {
            substitution,
            fallback: FreeGenericFallback::Unknown,
        },
    }
}

pub(super) const fn render_free_generic(fallback: FreeGenericFallback) -> &'static str {
    match fallback {
        FreeGenericFallback::Unknown => "unknown",
        FreeGenericFallback::CovariantNever => "never",
    }
}

#[derive(Clone, Copy)]
pub(super) enum TypeParameterCoverage {
    AllPresent,
    Partial,
}

struct ArmErasedInstanceGenerics {
    covariant_ids: BTreeSet<u64>,
    invariant_ids: BTreeSet<u64>,
}

pub(super) struct PhantomWitness<'a> {
    pub(super) parameter_index: usize,
    pub(super) id: Option<u64>,
    pub(super) name: &'a str,
    pub(super) fallback: FreeGenericFallback,
}

pub(super) struct InvariantWitness<'a> {
    pub(super) parameter_index: usize,
    pub(super) id: u64,
    pub(super) name: &'a str,
}

#[derive(Clone, Copy)]
pub(super) struct VariantArmScopes<'a> {
    pub(super) type_scope: &'a GenericScope,
    pub(super) union_visible: &'a GenericScope,
}

pub(super) struct VariantArmWitnesses<'a> {
    pub(super) phantom_parameters: Vec<PhantomWitness<'a>>,
    pub(super) invariant_parameters: Vec<InvariantWitness<'a>>,
}

struct GenericParameter {
    id: Option<u64>,
    name: String,
}

pub(super) struct GenericScope {
    names_by_id: BTreeMap<u64, String>,
    parameters: Vec<GenericParameter>,
    next_index: usize,
}

impl GenericScope {
    fn empty() -> Self {
        Self {
            names_by_id: BTreeMap::new(),
            parameters: Vec::new(),
            next_index: 0,
        }
    }

    fn register(&mut self, id: u64, reserved: &BTreeSet<String>) {
        if let Entry::Vacant(entry) = self.names_by_id.entry(id) {
            let name = next_generic_name(&mut self.next_index, reserved);
            self.parameters.push(GenericParameter {
                id: Some(id),
                name: name.clone(),
            });
            entry.insert(name);
        }
    }

    fn is_empty(&self) -> bool {
        self.parameters.is_empty()
    }

    pub(super) fn name_for_id(&self, id: u64) -> Option<&str> {
        self.names_by_id.get(&id).map(String::as_str)
    }

    fn contains_id(&self, id: u64) -> bool {
        self.names_by_id.contains_key(&id)
    }

    pub(super) fn into_parameter_names(self) -> Vec<String> {
        self.parameters
            .into_iter()
            .map(|parameter| parameter.name)
            .collect()
    }

    pub(super) fn format_header(&self) -> String {
        let names = self
            .parameters
            .iter()
            .map(|parameter| parameter.name.as_str())
            .collect::<Vec<_>>();
        format_generic_list(&names)
    }

    pub(super) fn parameter_coverage(&self, other: &Self) -> TypeParameterCoverage {
        if self.names_by_id.len() == self.parameters.len()
            && self
                .names_by_id
                .keys()
                .all(|id| other.names_by_id.contains_key(id))
        {
            return TypeParameterCoverage::AllPresent;
        }
        TypeParameterCoverage::Partial
    }
}

fn next_generic_name(next_index: &mut usize, reserved: &BTreeSet<String>) -> String {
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
    reserved: &BTreeSet<String>,
) -> GenericScope {
    let mut scope = GenericScope::empty();
    for maybe_id in ids {
        let name = next_generic_name(&mut scope.next_index, reserved);
        scope.parameters.push(GenericParameter {
            id: maybe_id,
            name: name.clone(),
        });
        if let Some(id) = maybe_id {
            scope.names_by_id.insert(id, name);
        }
    }
    scope
}

pub(super) fn scope_from_type_parameters(
    parameters: &[Arc<Type>],
    reserved: &BTreeSet<String>,
) -> GenericScope {
    scope_from_optional_ids(
        parameters
            .iter()
            .map(|parameter| extract_generic_id(parameter)),
        reserved,
    )
}

#[derive(Clone, Copy)]
enum SelfReferencePolicy<'a> {
    TraverseAll,
    SkipOwner(QualifiedTypeName<'a>),
}

#[derive(Clone, Copy)]
struct VisibleGenericWalk<'a> {
    excluded_ids: &'a BTreeSet<u64>,
    self_reference: SelfReferencePolicy<'a>,
    reserved: &'a BTreeSet<String>,
}

fn collect_visible_generics_from_types<'a>(
    types: impl IntoIterator<Item = &'a Type>,
    self_reference: SelfReferencePolicy<'_>,
    reserved: &BTreeSet<String>,
) -> GenericScope {
    let empty_excluded = BTreeSet::new();
    let walk = VisibleGenericWalk {
        excluded_ids: &empty_excluded,
        self_reference,
        reserved,
    };
    let mut scope = GenericScope::empty();
    for type_ in types {
        collect_visible_generics_in(SubstitutedType::unsubstituted(type_), walk, &mut scope);
    }
    scope
}

pub(super) fn collect_generics<'a>(
    types: impl IntoIterator<Item = &'a Type>,
    reserved: &BTreeSet<String>,
) -> GenericScope {
    collect_visible_generics_from_types(types, SelfReferencePolicy::TraverseAll, reserved)
}

pub(super) fn collect_union_visible_generics<'a>(
    owner: QualifiedTypeName<'_>,
    field_types: impl IntoIterator<Item = &'a Type>,
    reserved: &BTreeSet<String>,
) -> GenericScope {
    collect_visible_generics_from_types(
        field_types,
        SelfReferencePolicy::SkipOwner(owner),
        reserved,
    )
}

fn collect_erased_instance_generic_ids_in<'a>(
    arguments: impl IntoIterator<Item = SubstitutedType<'a>>,
    return_: Option<SubstitutedType<'_>>,
) -> BTreeSet<u64> {
    let mut excluded_ids = BTreeSet::new();
    for argument in arguments {
        collect_erased_instance_generic_ids_in_type(
            argument,
            TypeVariance::Contravariant,
            &mut excluded_ids,
        );
    }
    if let Some(return_type) = return_ {
        collect_erased_instance_generic_ids_in_type(
            return_type,
            TypeVariance::Covariant,
            &mut excluded_ids,
        );
    }
    excluded_ids
}

fn collect_arm_erased_instance_generics<'a>(
    types: impl IntoIterator<Item = &'a Type>,
) -> ArmErasedInstanceGenerics {
    let mut erased = ArmErasedInstanceGenerics {
        covariant_ids: BTreeSet::new(),
        invariant_ids: BTreeSet::new(),
    };
    for type_ in types {
        collect_arm_erased_instance_generics_in_type(
            SubstitutedType::unsubstituted(type_),
            TypeVariance::Covariant,
            &mut erased,
        );
    }
    erased
        .covariant_ids
        .retain(|id| !erased.invariant_ids.contains(id));
    erased
}

pub(super) fn classify_variant_arm_witnesses<'a, 'b>(
    scopes: VariantArmScopes<'a>,
    arm_field_types: impl IntoIterator<Item = &'b Type>,
) -> VariantArmWitnesses<'a> {
    if scopes.type_scope.is_empty() {
        return VariantArmWitnesses {
            phantom_parameters: Vec::new(),
            invariant_parameters: Vec::new(),
        };
    }
    let arm_erased = collect_arm_erased_instance_generics(arm_field_types);
    let mut phantom_parameters = Vec::new();
    let mut invariant_parameters = Vec::new();
    for (parameter_index, parameter) in scopes.type_scope.parameters.iter().enumerate() {
        match parameter.id {
            Some(id) if arm_erased.invariant_ids.contains(&id) => {
                invariant_parameters.push(InvariantWitness {
                    parameter_index,
                    id,
                    name: parameter.name.as_str(),
                });
            }
            Some(id) if arm_erased.covariant_ids.contains(&id) => {
                phantom_parameters.push(PhantomWitness {
                    parameter_index,
                    id: Some(id),
                    name: parameter.name.as_str(),
                    fallback: FreeGenericFallback::Unknown,
                });
            }
            Some(id) if !scopes.union_visible.contains_id(id) => {
                phantom_parameters.push(PhantomWitness {
                    parameter_index,
                    id: Some(id),
                    name: parameter.name.as_str(),
                    fallback: FreeGenericFallback::CovariantNever,
                });
            }
            None => {
                phantom_parameters.push(PhantomWitness {
                    parameter_index,
                    id: None,
                    name: parameter.name.as_str(),
                    fallback: FreeGenericFallback::CovariantNever,
                });
            }
            Some(_) => {}
        }
    }
    VariantArmWitnesses {
        phantom_parameters,
        invariant_parameters,
    }
}

pub(super) fn collect_function_generics_in<'a>(
    arguments: impl IntoIterator<Item = SubstitutedType<'a>>,
    return_: Option<SubstitutedType<'_>>,
    reserved: &BTreeSet<String>,
) -> GenericScope {
    let argument_list = arguments.into_iter().collect::<Vec<_>>();
    let excluded_ids =
        collect_erased_instance_generic_ids_in(argument_list.iter().copied(), return_);
    let walk = VisibleGenericWalk {
        excluded_ids: &excluded_ids,
        self_reference: SelfReferencePolicy::TraverseAll,
        reserved,
    };
    let mut scope = GenericScope::empty();
    for argument in argument_list {
        collect_visible_generics_in(argument, walk, &mut scope);
    }
    if let Some(return_type) = return_ {
        collect_visible_generics_in(return_type, walk, &mut scope);
    }
    scope
}

fn collect_visible_generics_in(
    target: SubstitutedType<'_>,
    walk: VisibleGenericWalk<'_>,
    scope: &mut GenericScope,
) {
    match target.type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => {
                collect_visible_generics_in(target.with_type(type_), walk, scope);
            }
            TypeVar::Generic { id } => match target.substitution.get(*id) {
                Some(bound) => {
                    collect_visible_generics_in(bound, walk, scope);
                }
                None => {
                    if !walk.excluded_ids.contains(id) {
                        scope.register(*id, walk.reserved);
                    }
                }
            },
            TypeVar::Unbound { .. } => {}
        },
        Type::Named {
            package,
            module,
            name,
            arguments,
            ..
        } => {
            if is_roblox_instance_type(ModuleIdentity { package, module }, name) {
                return;
            }
            match walk.self_reference {
                SelfReferencePolicy::SkipOwner(owner)
                    if module.as_str() == owner.module && name.as_str() == owner.name =>
                {
                    return;
                }
                SelfReferencePolicy::SkipOwner(_) | SelfReferencePolicy::TraverseAll => {}
            }
            for argument in arguments {
                collect_visible_generics_in(target.with_type(argument), walk, scope);
            }
        }
        Type::Fn { arguments, return_ } => {
            for argument in arguments {
                collect_visible_generics_in(target.with_type(argument), walk, scope);
            }
            collect_visible_generics_in(target.with_type(return_), walk, scope);
        }
        Type::Tuple { elements } => {
            for element in elements {
                collect_visible_generics_in(target.with_type(element), walk, scope);
            }
        }
    }
}

fn collect_erased_instance_generic_ids_in_type(
    target: SubstitutedType<'_>,
    variance: TypeVariance,
    excluded_ids: &mut BTreeSet<u64>,
) {
    match target.type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => {
                collect_erased_instance_generic_ids_in_type(
                    target.with_type(type_),
                    variance,
                    excluded_ids,
                );
            }
            TypeVar::Generic { id } => {
                if let Some(bound) = target.substitution.get(*id) {
                    collect_erased_instance_generic_ids_in_type(bound, variance, excluded_ids);
                }
            }
            TypeVar::Unbound { .. } => {}
        },
        Type::Tuple { elements } => {
            for element in elements {
                collect_erased_instance_generic_ids_in_type(
                    target.with_type(element),
                    variance,
                    excluded_ids,
                );
            }
        }
        Type::Fn { arguments, return_ } => {
            let argument_variance = variance.flip();
            for argument in arguments {
                collect_erased_instance_generic_ids_in_type(
                    target.with_type(argument),
                    argument_variance,
                    excluded_ids,
                );
            }
            collect_erased_instance_generic_ids_in_type(
                target.with_type(return_),
                variance,
                excluded_ids,
            );
        }
        Type::Named {
            package,
            module,
            name,
            arguments,
            ..
        } => {
            let identity = ModuleIdentity { package, module };
            if is_roblox_instance_type(identity, name) {
                if variance.is_contravariant_or_invariant() {
                    for argument in arguments {
                        collect_unresolved_generic_ids_in(target.with_type(argument), excluded_ids);
                    }
                }
                return;
            }
            let argument_variance = named_argument_variance(identity, name, variance);
            for argument in arguments {
                collect_erased_instance_generic_ids_in_type(
                    target.with_type(argument),
                    argument_variance,
                    excluded_ids,
                );
            }
        }
    }
}

fn collect_arm_erased_instance_generics_in_type(
    target: SubstitutedType<'_>,
    variance: TypeVariance,
    erased: &mut ArmErasedInstanceGenerics,
) {
    match target.type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => {
                collect_arm_erased_instance_generics_in_type(
                    target.with_type(type_),
                    variance,
                    erased,
                );
            }
            TypeVar::Generic { id } => {
                if let Some(bound) = target.substitution.get(*id) {
                    collect_arm_erased_instance_generics_in_type(bound, variance, erased);
                }
            }
            TypeVar::Unbound { .. } => {}
        },
        Type::Tuple { elements } => {
            for element in elements {
                collect_arm_erased_instance_generics_in_type(
                    target.with_type(element),
                    variance,
                    erased,
                );
            }
        }
        Type::Fn { arguments, return_ } => {
            let argument_variance = variance.flip();
            for argument in arguments {
                collect_arm_erased_instance_generics_in_type(
                    target.with_type(argument),
                    argument_variance,
                    erased,
                );
            }
            collect_arm_erased_instance_generics_in_type(
                target.with_type(return_),
                variance,
                erased,
            );
        }
        Type::Named {
            package,
            module,
            name,
            arguments,
            ..
        } => {
            let identity = ModuleIdentity { package, module };
            if is_roblox_instance_type(identity, name) {
                let bucket = match variance {
                    TypeVariance::Covariant => &mut erased.covariant_ids,
                    TypeVariance::Contravariant | TypeVariance::Invariant => {
                        &mut erased.invariant_ids
                    }
                };
                for argument in arguments {
                    collect_unresolved_generic_ids_in(target.with_type(argument), bucket);
                }
                return;
            }
            if !is_covariant_named_type(identity, name) {
                if arguments
                    .iter()
                    .any(|argument| contains_unresolved_erased_instance(target.with_type(argument)))
                {
                    for argument in arguments {
                        collect_unresolved_generic_ids_in(
                            target.with_type(argument),
                            &mut erased.invariant_ids,
                        );
                    }
                }
                return;
            }
            for argument in arguments {
                collect_arm_erased_instance_generics_in_type(
                    target.with_type(argument),
                    variance,
                    erased,
                );
            }
        }
    }
}

fn collect_unresolved_generic_ids_in(target: SubstitutedType<'_>, ids: &mut BTreeSet<u64>) {
    match target.type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => {
                collect_unresolved_generic_ids_in(target.with_type(type_), ids);
            }
            TypeVar::Generic { id } => match target.substitution.get(*id) {
                Some(bound) => collect_unresolved_generic_ids_in(bound, ids),
                None => {
                    ids.insert(*id);
                }
            },
            TypeVar::Unbound { .. } => {}
        },
        Type::Named { arguments, .. } => {
            for argument in arguments {
                collect_unresolved_generic_ids_in(target.with_type(argument), ids);
            }
        }
        Type::Fn { arguments, return_ } => {
            for argument in arguments {
                collect_unresolved_generic_ids_in(target.with_type(argument), ids);
            }
            collect_unresolved_generic_ids_in(target.with_type(return_), ids);
        }
        Type::Tuple { elements } => {
            for element in elements {
                collect_unresolved_generic_ids_in(target.with_type(element), ids);
            }
        }
    }
}

pub(super) fn type_contains_unresolved_generic(target: SubstitutedType<'_>) -> bool {
    match target.type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => type_contains_unresolved_generic(target.with_type(type_)),
            TypeVar::Generic { id } => match target.substitution.get(*id) {
                Some(bound) => type_contains_unresolved_generic(bound),
                None => true,
            },
            TypeVar::Unbound { .. } => false,
        },
        Type::Tuple { elements } => elements
            .iter()
            .any(|element| type_contains_unresolved_generic(target.with_type(element))),
        Type::Fn { arguments, return_ } => {
            arguments
                .iter()
                .any(|argument| type_contains_unresolved_generic(target.with_type(argument)))
                || type_contains_unresolved_generic(target.with_type(return_))
        }
        Type::Named { arguments, .. } => arguments
            .iter()
            .any(|argument| type_contains_unresolved_generic(target.with_type(argument))),
    }
}

pub(super) fn contains_unresolved_erased_instance(target: SubstitutedType<'_>) -> bool {
    match target.type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => contains_unresolved_erased_instance(target.with_type(type_)),
            TypeVar::Generic { id } => match target.substitution.get(*id) {
                Some(bound) => contains_unresolved_erased_instance(bound),
                None => false,
            },
            TypeVar::Unbound { .. } => false,
        },
        Type::Tuple { elements } => elements
            .iter()
            .any(|element| contains_unresolved_erased_instance(target.with_type(element))),
        Type::Fn { arguments, return_ } => {
            arguments
                .iter()
                .any(|argument| contains_unresolved_erased_instance(target.with_type(argument)))
                || contains_unresolved_erased_instance(target.with_type(return_))
        }
        Type::Named {
            package,
            module,
            name,
            arguments,
            ..
        } => {
            if is_roblox_instance_type(ModuleIdentity { package, module }, name) {
                return arguments
                    .iter()
                    .any(|argument| type_contains_unresolved_generic(target.with_type(argument)));
            }
            arguments
                .iter()
                .any(|argument| contains_unresolved_erased_instance(target.with_type(argument)))
        }
    }
}

pub(super) fn has_visible_generic_in(target: SubstitutedType<'_>) -> bool {
    match target.type_ {
        Type::Var { type_ } => match &*type_.borrow() {
            TypeVar::Link { type_ } => has_visible_generic_in(target.with_type(type_)),
            TypeVar::Generic { id } => match target.substitution.get(*id) {
                Some(bound) => has_visible_generic_in(bound),
                None => true,
            },
            TypeVar::Unbound { .. } => false,
        },
        Type::Named {
            package,
            module,
            name,
            arguments,
            ..
        } => {
            if is_roblox_instance_type(ModuleIdentity { package, module }, name) {
                return false;
            }
            arguments
                .iter()
                .any(|argument| has_visible_generic_in(target.with_type(argument)))
        }
        Type::Fn { arguments, return_ } => {
            arguments
                .iter()
                .any(|argument| has_visible_generic_in(target.with_type(argument)))
                || has_visible_generic_in(target.with_type(return_))
        }
        Type::Tuple { elements } => elements
            .iter()
            .any(|element| has_visible_generic_in(target.with_type(element))),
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

pub(super) fn format_generic_list<S: AsRef<str>>(names: &[S]) -> String {
    if names.is_empty() {
        return String::new();
    }
    let joined = names
        .iter()
        .map(AsRef::as_ref)
        .collect::<Vec<&str>>()
        .join(", ");
    format!("<{joined}>")
}
