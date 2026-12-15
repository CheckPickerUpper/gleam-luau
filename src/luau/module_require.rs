use std::{borrow::Cow, iter::repeat_n, path::Path};

use super::quote_string;
use crate::LuauRefusal;

/// Which argument the generated Luau passes to `require`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum LuauRequireStyle {
    /// Pass a string path to a loader that resolves paths.
    StringPath,
    /// Resolve the path from Roblox's `script` or `game` and pass the `ModuleScript`.
    ModuleScript,
}

enum RequireArgument<'path> {
    StringPath(Cow<'path, str>),
    ModuleScript {
        root: ModuleScriptRoot,
        steps: Vec<ModuleScriptStep<'path>>,
    },
}

enum ModuleScriptRoot {
    ScriptParent,
    Script,
    Game,
}

#[derive(Clone, Copy)]
enum ModuleScriptStep<'path> {
    Parent,
    Child(&'path str),
}

pub(super) fn render_gleam_require_argument(
    require_style: LuauRequireStyle,
    importer_depth: usize,
    module: &str,
) -> String {
    let argument = match require_style {
        LuauRequireStyle::StringPath => {
            let package_root = match importer_depth {
                0 => "./".to_owned(),
                depth => "../".repeat(depth),
            };
            let path = Path::new(&package_root).join(module);
            RequireArgument::StringPath(path.to_string_lossy().replace('\\', "/").into())
        }
        LuauRequireStyle::ModuleScript => RequireArgument::ModuleScript {
            root: ModuleScriptRoot::ScriptParent,
            steps: repeat_n(ModuleScriptStep::Parent, importer_depth)
                .chain(module.split('/').map(ModuleScriptStep::Child))
                .collect(),
        },
    };
    render_require_argument(argument)
}

pub(super) fn render_roblox_require_argument(
    require_style: LuauRequireStyle,
    path: &str,
) -> Result<String, LuauRefusal> {
    if !(path.starts_with("./") || path.starts_with("../") || path.starts_with('@')) {
        return Err(LuauRefusal::InvalidRobloxModulePath {
            path: path.to_owned(),
        });
    }
    let argument = match require_style {
        LuauRequireStyle::StringPath => RequireArgument::StringPath(path.into()),
        LuauRequireStyle::ModuleScript => parse_module_script_path(path)?,
    };
    Ok(render_require_argument(argument))
}

fn parse_module_script_path(path: &str) -> Result<RequireArgument<'_>, LuauRefusal> {
    let (prefix, suffix) = match path.split_once('/') {
        Some(parts) => parts,
        None => (path, ""),
    };
    let mut steps = Vec::new();
    let root = match prefix {
        "." => ModuleScriptRoot::ScriptParent,
        ".." => {
            steps.push(ModuleScriptStep::Parent);
            ModuleScriptRoot::ScriptParent
        }
        "@self" => ModuleScriptRoot::Script,
        "@game" => ModuleScriptRoot::Game,
        alias => {
            return Err(LuauRefusal::UnsupportedRobloxModuleAlias {
                path: path.to_owned(),
                alias: alias.to_owned(),
            });
        }
    };
    for (index, segment) in suffix.split('/').enumerate() {
        match segment {
            "" => {
                return Err(LuauRefusal::EmptyRobloxModulePathSegment {
                    path: path.to_owned(),
                    index: index + 1,
                });
            }
            "." => {}
            ".." => steps.push(ModuleScriptStep::Parent),
            child => steps.push(ModuleScriptStep::Child(child)),
        }
    }
    Ok(RequireArgument::ModuleScript { root, steps })
}

fn render_require_argument(argument: RequireArgument<'_>) -> String {
    match argument {
        RequireArgument::StringPath(path) => quote_string(&path),
        RequireArgument::ModuleScript { root, steps } => {
            let mut expression = match root {
                ModuleScriptRoot::ScriptParent => "script.Parent",
                ModuleScriptRoot::Script => "script",
                ModuleScriptRoot::Game => "game",
            }
            .to_owned();
            for step in steps {
                match step {
                    ModuleScriptStep::Parent => expression.push_str(".Parent"),
                    ModuleScriptStep::Child(name) => {
                        expression.push_str(":FindFirstChild(");
                        expression.push_str(&quote_string(name));
                        expression.push(')');
                    }
                }
            }
            expression
        }
    }
}
