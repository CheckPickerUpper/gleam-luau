use std::{env, fs, io, path::Path};

use gleam_luau::{
    CompileModuleError, CompileProjectError, GleamModule, ModuleCompilation, compile_module,
};
use mlua::{Lua, Table};

#[derive(Debug, thiserror::Error)]
pub(crate) enum ModuleTestError {
    #[error(transparent)]
    Compilation(#[from] CompileModuleError),
    #[error(transparent)]
    Project(#[from] CompileProjectError),
    #[error(transparent)]
    Luau(#[from] mlua::Error),
    #[error(transparent)]
    Filesystem(#[from] io::Error),
}

pub(crate) fn compile_demo(source: &str) -> ModuleCompilation {
    compile_module(GleamModule {
        module_name: "demo",
        source,
    })
}

pub(crate) fn run_luau_module(lua: &Lua, gleam_source: &str) -> Result<Table, ModuleTestError> {
    let luau_source = compile_demo(gleam_source).output?;
    Ok(lua.load(&luau_source).call(())?)
}

pub(crate) fn test_directory() -> io::Result<tempfile::TempDir> {
    match env::var_os("TEST_SCRATCH") {
        Some(scratch) => tempfile::tempdir_in(scratch),
        None => tempfile::tempdir(),
    }
}

pub(crate) fn write_source(path: &Path, source: &str) -> io::Result<()> {
    if let Some(parent) = path.parent() {
        fs::create_dir_all(parent)?;
    }
    fs::write(path, source)
}
