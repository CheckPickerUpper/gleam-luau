use std::borrow::Cow;

use gleam_core::{
    analyse::TargetSupport,
    ast::{Pattern, TypedClause, TypedPattern},
    build::Target,
    exhaustiveness::{CaseToCompile, CompiledCase, Variable},
    parse::LiteralFloatValue,
    strings::convert_string_escape_chars,
    type_::EnvironmentArguments,
    uid::UniqueIdGenerator,
};

use crate::luau::module_model::ModuleSource;

pub(super) fn recompile_case(
    source: &ModuleSource<'_>,
    subjects: &[Variable],
    clauses: &[Cow<'_, TypedClause>],
) -> CompiledCase {
    let environment = source.case_environment.get_or_init(|| {
        let module = &source.module.ast.type_info;
        let mut environment = EnvironmentArguments {
            ids: UniqueIdGenerator::new(),
            current_package: module.package.clone(),
            gleam_version: None,
            current_module: module.name.clone(),
            target: Target::JavaScript,
            importable_modules: &source.checked.module_interfaces,
            target_support: TargetSupport::Enforced,
            current_origin: module.origin,
            dev_dependencies: source.no_dev_dependencies,
        }
        .build();
        environment
            .module_types_constructors
            .clone_from(&module.types_value_constructors);
        environment
    });
    let subject_types = subjects
        .iter()
        .map(|subject| subject.type_.clone())
        .collect::<Vec<_>>();
    let mut case = CaseToCompile::new(&subject_types);
    for clause in clauses {
        case.add_clause(clause);
    }
    case.compile(environment).compiled_case
}

pub(super) fn normalized_clauses(clauses: &[TypedClause]) -> Option<Vec<Cow<'_, TypedClause>>> {
    if !clauses.iter().any(clause_needs_normalization) {
        return None;
    }
    let clauses = clauses
        .iter()
        .map(|clause| {
            if !clause_needs_normalization(clause) {
                return Cow::Borrowed(clause);
            }
            let mut clause = clause.clone();
            for pattern in clause
                .pattern
                .iter_mut()
                .chain(clause.alternative_patterns.iter_mut().flatten())
            {
                normalize_pattern(pattern);
            }
            Cow::Owned(clause)
        })
        .collect();
    Some(clauses)
}

fn clause_needs_normalization(clause: &TypedClause) -> bool {
    clause.patterns().flatten().any(pattern_needs_normalization)
}

fn pattern_needs_normalization(pattern: &TypedPattern) -> bool {
    match pattern {
        Pattern::String { value, .. }
        | Pattern::StringPrefix {
            left_side_string: value,
            ..
        } => value.contains('\\'),
        Pattern::Float { float_value, .. } => {
            let value = float_value.value();
            value.is_sign_negative() && value == 0.0
        }
        Pattern::Assign { pattern, .. } => pattern_needs_normalization(pattern),
        Pattern::Constructor { arguments, .. } => arguments
            .iter()
            .any(|argument| pattern_needs_normalization(&argument.value)),
        Pattern::List { elements, .. } | Pattern::Tuple { elements, .. } => {
            elements.iter().any(pattern_needs_normalization)
        }
        Pattern::Int { .. }
        | Pattern::Variable { .. }
        | Pattern::Discard { .. }
        | Pattern::BitArraySize(_)
        | Pattern::BitArray { .. }
        | Pattern::Invalid { .. } => false,
    }
}

fn normalize_pattern(pattern: &mut TypedPattern) {
    match pattern {
        Pattern::String { value, .. }
        | Pattern::StringPrefix {
            left_side_string: value,
            ..
        } if value.contains('\\') => {
            // Gleam compares spellings when building the tree. Encode each decoded
            // character consistently while keeping backslashes escaped for emission.
            *value = convert_string_escape_chars(value).replace("\\", "\\\\");
        }
        Pattern::Float { float_value, .. } if float_value.value() == 0.0 => {
            *float_value = LiteralFloatValue::ZERO;
        }
        Pattern::Assign { pattern, .. } => normalize_pattern(pattern),
        Pattern::Constructor { arguments, .. } => {
            for argument in arguments {
                normalize_pattern(&mut argument.value);
            }
        }
        Pattern::List { elements, .. } | Pattern::Tuple { elements, .. } => {
            for element in elements {
                normalize_pattern(element);
            }
        }
        Pattern::String { .. }
        | Pattern::StringPrefix { .. }
        | Pattern::Float { .. }
        | Pattern::Int { .. }
        | Pattern::Variable { .. }
        | Pattern::Discard { .. }
        | Pattern::BitArraySize(_)
        | Pattern::BitArray { .. }
        | Pattern::Invalid { .. } => {}
    }
}
