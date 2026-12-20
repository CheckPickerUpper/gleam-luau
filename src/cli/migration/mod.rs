mod benchmark;
mod compare;
mod convert;
mod dynamic;
mod sequences;
mod structured;
mod translate;

use std::{
    collections::BTreeMap,
    fs,
    path::{Path, PathBuf},
};

pub(super) use compare::Comparison;
pub(super) use convert::Conversion;

#[derive(Debug, thiserror::Error)]
pub(crate) enum Failure {
    #[error("{path}: {cause}")]
    File {
        path: PathBuf,
        cause: std::io::Error,
    },
    #[error(transparent)]
    Walk(#[from] walkdir::Error),
    #[error("{0}")]
    Input(String),
    #[error("{side} execution: {cause}")]
    Run {
        side: &'static str,
        cause: mlua::Error,
    },
    #[error("observation {index} differs: original {original}, candidate {candidate}")]
    Difference {
        index: usize,
        original: String,
        candidate: String,
    },
    #[error("{0} blocked module(s). See report.json. No runnable project was generated.")]
    Blocked(usize),
}

fn file_error(path: &Path, cause: std::io::Error) -> Failure {
    Failure::File {
        path: path.to_owned(),
        cause,
    }
}

fn read(path: &Path) -> Result<String, Failure> {
    fs::read_to_string(path).map_err(|cause| file_error(path, cause))
}

type Sources = BTreeMap<String, String>;

fn sources(root: &Path) -> Result<Sources, Failure> {
    if !root.is_dir() {
        return Err(Failure::Input(format!(
            "{}: expected a source directory",
            root.display()
        )));
    }
    let mut modules = Sources::new();
    for entry in walkdir::WalkDir::new(root).sort_by_file_name() {
        let entry = entry?;
        let path = entry.path();
        if entry.file_type().is_dir() {
            continue;
        }
        if !entry.file_type().is_file() {
            return Err(Failure::Input(format!(
                "{}: expected a regular file",
                path.display()
            )));
        }
        if !matches!(
            path.extension().and_then(|s| s.to_str()),
            Some("luau" | "lua")
        ) {
            continue;
        }
        let name = path
            .strip_prefix(root)
            .ok()
            .and_then(Path::to_str)
            .ok_or_else(|| Failure::Input(format!("invalid source path: {}", path.display())))?;
        modules.insert(name.to_owned(), read(path)?);
    }
    if modules.is_empty() {
        return Err(Failure::Input(format!(
            "{}: no Luau modules",
            root.display()
        )));
    }
    Ok(modules)
}
