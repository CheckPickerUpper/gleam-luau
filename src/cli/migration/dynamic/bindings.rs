use std::collections::{BTreeMap, BTreeSet, btree_map::Entry};

use gleam_core::parse::lexer::string_to_keyword;

use super::super::translate::valid_name;
use super::runtime_signatures;

const GENERATED_PREFIX: &str = "migration_";
pub(super) const LOADERS: &str = "migration_loaders";

#[derive(Clone)]
pub(super) struct Names {
    claimed: BTreeSet<String>,
    next_suffix: BTreeMap<String, usize>,
}

pub(super) fn lexical_names(operation_names: impl Iterator<Item = &'static str>) -> Names {
    let claimed = runtime_signatures()
        .filter_map(|signature| signature.split_once('('))
        .map(|(name, _)| name.to_owned())
        .chain(operation_names.map(str::to_owned))
        .chain(["start".to_owned()])
        .collect();
    Names {
        claimed,
        next_suffix: BTreeMap::new(),
    }
}

pub(super) fn adapter_names(reserved: impl IntoIterator<Item = String>) -> Names {
    Names {
        claimed: reserved.into_iter().collect(),
        next_suffix: BTreeMap::new(),
    }
}

pub(super) fn claim(names: &mut Names, preferred: &str) -> String {
    let mut base = preferred.to_ascii_lowercase();
    base.retain(|character| character.is_ascii_alphanumeric() || character == '_');
    if !valid_name(&base) || base.starts_with(GENERATED_PREFIX) {
        base = format!("local_{}", base.trim_start_matches('_'));
    }
    if string_to_keyword(&base).is_some() {
        base.push_str("_value");
    }
    if names.claimed.insert(base.clone()) {
        return base;
    }
    let suffix = match names.next_suffix.entry(base.clone()) {
        Entry::Vacant(entry) => entry.insert(2),
        Entry::Occupied(entry) => entry.into_mut(),
    };
    loop {
        let candidate = format!("{base}_{suffix}");
        *suffix += 1;
        if names.claimed.insert(candidate.clone()) {
            return candidate;
        }
    }
}

pub(super) fn generated_name(name: &str) -> String {
    format!("{GENERATED_PREFIX}{name}")
}
