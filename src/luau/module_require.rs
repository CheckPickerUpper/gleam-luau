use std::{borrow::Cow, ffi::OsStr};

use strum::IntoEnumIterator;

use super::syntax::quote_string;
use crate::{LuauRefusal, NativeRequire, RequirePathRefusal, UncheckedPlace};

/// Which argument the generated Luau passes to `require`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum LuauRequireStyle {
    /// Pass a string path to a loader that resolves paths.
    StringPath,
    /// Resolve the path from Roblox's `script` or `game` and pass the `ModuleScript`.
    ModuleScript,
}

/// A file stem a tool reads as its folder's own file, so no module can be named after one.
#[derive(
    Debug,
    Clone,
    Copy,
    PartialEq,
    Eq,
    PartialOrd,
    Ord,
    strum::IntoStaticStr,
    strum::Display,
    strum::EnumIter,
)]
#[strum(serialize_all = "lowercase")]
pub enum FolderFileStem {
    /// Rojo builds `folder/init.luau` as the `ModuleScript` named `folder`, and the folder's
    /// other files as its children.
    Init,
    /// TypeScript reads `folder/index.d.ts` for the import path `./folder`, and roblox-ts
    /// takes it as the declaration of `folder/init.luau`.
    Index,
}

/// The folder file stem `segment` is, if it is one.
#[must_use]
pub(crate) fn find_folder_file_stem<Segment: AsRef<OsStr> + ?Sized>(
    segment: &Segment,
) -> Option<FolderFileStem> {
    FolderFileStem::iter().find(|stem| segment.as_ref() == OsStr::new(<&str>::from(*stem)))
}

/// Where a module's file sits.
#[derive(Debug, Clone, Copy)]
pub enum ModuleFilePlacement {
    /// The module's own file beside its siblings, such as `name.luau` or `name.d.ts`.
    OwnFile,
    /// The file inside the folder that holds the module's own modules, such as
    /// `name/init.luau` or `name/index.d.ts`.
    FolderFile,
}

/// The Roblox globals an instance path starts from.
#[derive(Debug, Clone, Copy, strum::EnumString, strum::IntoStaticStr)]
#[strum(serialize_all = "lowercase")]
pub enum InstanceRoot {
    /// The `ModuleScript` holding the `require`, where every relative path starts.
    Script,
    /// Roblox's `DataModel`, which an `@game` path names.
    Game,
}

/// The one instance property an instance path reads by name instead of finding a child.
#[derive(Debug, Clone, Copy, strum::EnumString, strum::IntoStaticStr)]
pub enum InstanceProperty {
    /// The instance holding the current one.
    Parent,
}

/// The methods an instance path uses to look up a child by name, which find a child even
/// where the instance has a property of the same name. Each is also read under the deprecated
/// spelling Roblox still runs.
#[derive(Debug, Clone, Copy, strum::EnumString, strum::IntoStaticStr)]
pub enum ChildLookupMethod {
    /// `:FindFirstChild(name[, recursive])`.
    #[strum(to_string = "FindFirstChild", serialize = "findFirstChild")]
    FindFirstChild,
    /// `:WaitForChild(name[, timeout])`.
    WaitForChild,
}

/// The global a generated instance path calls when a child lookup finds nothing, so the
/// `require` stops with a message naming the missing child instead of passing nil on.
#[derive(Debug, Clone, Copy, strum::EnumString, strum::IntoStaticStr)]
#[strum(serialize_all = "lowercase")]
pub enum ChildLookupFailure {
    /// `error(message)`, which never returns.
    Error,
}

/// How long each generated `:WaitForChild` step waits for its child. A client can run a
/// module before the modules it requires replicate, so a step waits rather than failing at
/// once, and the limit keeps a child that never arrives from hanging the `require` forever.
const CHILD_WAIT_SECONDS: u32 = 10;

/// The `DataModel` methods that find a service by its class name. Each is also read under the
/// deprecated spellings Roblox still runs.
#[derive(Debug, Clone, Copy, strum::EnumString, strum::IntoStaticStr)]
pub enum ServiceLookupMethod {
    /// `:GetService(className)`, which makes the service when it does not exist yet.
    #[strum(
        to_string = "GetService",
        serialize = "getService",
        serialize = "service"
    )]
    GetService,
    /// `:FindService(className)`, which finds the service only when it exists.
    FindService,
}

/// A name a `require` path steps into, built only by [`read_module_name`], so it is never
/// empty, `.` or `..`, holds no `/`, `\` or `:`, and has no `.luau` or `.lua` extension.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ModuleName<'name> {
    name: Cow<'name, str>,
}

/// One move a `require` path makes, as written.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum RequireStep<'path> {
    /// Up to the instance holding the current one.
    Parent,
    /// Into the child with this name.
    Child(ModuleName<'path>),
}

/// The moves of a `require` path: up some parents, then down through named children. Built
/// only by [`read_require_route`], so it never climbs back out of a child it stepped into.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct RequireRoute<'path> {
    parent_steps: usize,
    child_names: Vec<ModuleName<'path>>,
}

/// Names Luau and Roblox give a meaning of their own at the start of an `@` path. Luau matches
/// aliases without regard to case.
#[derive(Clone, Copy, strum::EnumString, strum::IntoStaticStr)]
#[strum(serialize_all = "lowercase", ascii_case_insensitive)]
enum ReservedAlias {
    /// `@self`: the module holding the `require`.
    #[strum(serialize = "self")]
    Importer,
    /// `@game`: Roblox's `DataModel`, which `ModuleScript` requires reach through `game`.
    Game,
}

/// The dot names a path segment uses to move instead of naming a child.
#[derive(Clone, Copy, strum::EnumString, strum::IntoStaticStr)]
enum DotSegment {
    /// `.`: where the path already is.
    #[strum(serialize = ".")]
    Current,
    /// `..`: the folder above.
    #[strum(serialize = "..")]
    Parent,
}

/// The file extensions Rojo builds a module from, which a `require` path leaves out.
#[derive(Debug, Clone, Copy, strum::EnumString, strum::IntoStaticStr, strum::EnumIter)]
#[strum(serialize_all = "lowercase")]
pub enum ModuleFileExtension {
    /// `.luau`, the extension every file this build writes uses.
    Luau,
    /// `.lua`, which Rojo also builds modules from.
    Lua,
}

/// A root outside the output folder that an `@` path starts from.
#[derive(Debug, PartialEq, Eq)]
pub enum RequireAlias<'path> {
    /// `@game`, Roblox's `DataModel`.
    Game,
    /// An alias a `.luaurc` file maps.
    Configured(ModuleName<'path>),
}

/// What a `require` path names.
#[derive(Debug, PartialEq, Eq)]
pub enum RequirePath<'path> {
    /// Moves from the importing module itself, ending inside the output folder or above it.
    /// `./` is one parent step, `../` two, and `@self` none.
    Relative(RequireRoute<'path>),
    /// Children under a root outside the output folder.
    Alias {
        /// The root the path starts from.
        alias: RequireAlias<'path>,
        /// The children below the root, in order.
        child_names: Vec<ModuleName<'path>>,
    },
}

/// A relative `require` read from one module.
pub struct RelativeRequire<'request> {
    /// The slash-separated name of the module file holding the `require`.
    pub importer_module_name: &'request str,
    /// The path's moves from the importing module.
    pub route: &'request RequireRoute<'request>,
    /// The path as written, for refusals and warnings.
    pub written_path: &'request str,
}

/// A require of one Gleam or bundled runtime module from another, both placed by the build.
pub(super) struct GleamRequire<'names> {
    /// The slash-separated name of the module holding the `require`.
    pub(super) importer_module_name: &'names str,
    /// The slash-separated name of the module it loads.
    pub(super) target_module_name: &'names str,
}

/// The text of a relative path to render: parent steps from the importing module itself, then
/// child names.
struct RouteText<'text> {
    parent_steps: usize,
    child_names: Vec<&'text str>,
}

/// The name of the file Rojo builds the `ModuleScript` named `module_name` from when that
/// module has children of its own.
#[must_use]
pub fn folder_module_name(module_name: &str) -> String {
    format!("{module_name}/{}", FolderFileStem::Init)
}

/// The path of the module a file stands for, from the file's path segments without its
/// suffix: the same segments without a last `folder_stem`, which the tool reading the file
/// takes as its folder's own file.
#[must_use]
pub fn strip_folder_stem<Segment: AsRef<OsStr>>(
    mut file_segments: Vec<Segment>,
    folder_stem: FolderFileStem,
) -> Vec<Segment> {
    match file_segments.last() {
        Some(last) if last.as_ref() == OsStr::new(<&str>::from(folder_stem)) => {
            file_segments.pop();
        }
        Some(_) | None => {}
    }
    file_segments
}

/// The instance path of the module the file with this slash-separated module name builds:
/// its segments without a last `init`, which Rojo merges into its folder.
#[must_use]
fn module_name_instance_path(file_module_name: &str) -> Vec<&str> {
    strip_folder_stem(file_module_name.split('/').collect(), FolderFileStem::Init)
}

/// Reads one name a `require` path steps into.
///
/// # Errors
///
/// Returns [`RequirePathRefusal::UnusableModuleName`] for a name no file or instance in the
/// output can carry (empty, `.`, `..`, or holding `/`, `\`, `:` or a control character), and
/// [`RequirePathRefusal::FileExtension`] for a name ending in `.luau` or `.lua`.
pub fn read_module_name<'name>(
    step: RequirePathName<'name, '_>,
) -> Result<ModuleName<'name>, RequirePathRefusal> {
    match step.name.parse::<DotSegment>() {
        Ok(DotSegment::Current | DotSegment::Parent) => {
            Err(RequirePathRefusal::UnusableModuleName {
                path: step.written_path.to_owned(),
                name: step.name.into_owned(),
            })
        }
        // strum's parse error carries nothing: the name is simply not a dot name.
        Err(_) => read_named_child(step),
    }
}

/// One name a `require` path steps into, with the whole path as written for refusals.
pub struct RequirePathName<'name, 'path> {
    /// The name, decoded from the path.
    pub name: Cow<'name, str>,
    /// The whole path as the `require` wrote it.
    pub written_path: &'path str,
}

/// Reads a name that is not a dot name as the name of a child module.
fn read_named_child<'name>(
    RequirePathName { name, written_path }: RequirePathName<'name, '_>,
) -> Result<ModuleName<'name>, RequirePathRefusal> {
    if name.is_empty() || name.contains(['/', '\\', ':']) || name.contains(char::is_control) {
        return Err(RequirePathRefusal::UnusableModuleName {
            path: written_path.to_owned(),
            name: name.into_owned(),
        });
    }
    let extension = name
        .rsplit_once('.')
        .map(|(_, extension)| extension.parse::<ModuleFileExtension>());
    match extension {
        Some(Ok(ModuleFileExtension::Luau | ModuleFileExtension::Lua)) => {
            Err(RequirePathRefusal::FileExtension {
                path: written_path.to_owned(),
                name: name.into_owned(),
            })
        }
        Some(Err(_)) | None => Ok(ModuleName { name }),
    }
}

/// Reads a path's moves as Luau and Roblox follow them.
///
/// # Errors
///
/// Returns [`RequirePathRefusal::StepsBackOut`] when a parent step follows a child step.
pub fn read_require_route<'path>(
    steps: impl IntoIterator<Item = RequireStep<'path>>,
    written_path: &str,
) -> Result<RequireRoute<'path>, RequirePathRefusal> {
    let mut route = RequireRoute {
        parent_steps: 0,
        child_names: Vec::new(),
    };
    for step in steps {
        match (step, route.child_names.last()) {
            (RequireStep::Parent, None) => route.parent_steps += 1,
            (RequireStep::Parent, Some(child)) => {
                return Err(RequirePathRefusal::StepsBackOut {
                    path: written_path.to_owned(),
                    name: child.name.clone().into_owned(),
                });
            }
            (RequireStep::Child(name), _) => route.child_names.push(name),
        }
    }
    Ok(route)
}

/// Reads a `require` string path: `./` and `../` start at the importer's folder, `@self` at
/// the importer, and any other `@alias` at a root outside the output folder.
///
/// # Errors
///
/// Returns a [`RequirePathRefusal`] when the path has none of those starts, has an empty
/// segment, steps into a name no module can carry, or names no module file.
pub fn read_require_string_path(path: &str) -> Result<RequirePath<'_>, RequirePathRefusal> {
    let (prefix, rest) = match path.split_once('/') {
        Some((prefix, rest)) => (prefix, Some(rest)),
        None => (path, None),
    };
    let mut steps = Vec::new();
    let start = match prefix.parse::<DotSegment>() {
        Ok(DotSegment::Current) => {
            steps.push(RequireStep::Parent);
            PathStart::Importer
        }
        Ok(DotSegment::Parent) => {
            steps.extend([RequireStep::Parent, RequireStep::Parent]);
            PathStart::Importer
        }
        // strum's parse error carries nothing: the start is simply not a dot name.
        Err(_) => match prefix.strip_prefix('@') {
            Some(alias) => read_alias(&PathPart {
                text: alias,
                written_path: path,
            })?,
            None => {
                return Err(RequirePathRefusal::NoPathPrefix {
                    path: path.to_owned(),
                });
            }
        },
    };
    if let Some(rest) = rest {
        steps.extend(read_path_segments(&PathPart {
            text: rest,
            written_path: path,
        })?);
    }
    match start {
        PathStart::Importer => {
            let route = read_require_route(steps, path)?;
            match (route.parent_steps, route.child_names.last()) {
                (_, Some(_)) => Ok(RequirePath::Relative(route)),
                // `@self` on its own is the importing module.
                (0, None) => Err(RequirePathRefusal::NamesImporter {
                    path: path.to_owned(),
                }),
                (_, None) => Err(RequirePathRefusal::NamesNoModule {
                    path: path.to_owned(),
                }),
            }
        }
        PathStart::Alias(alias) => {
            let route = read_require_route(steps, path)?;
            match (route.parent_steps, &alias, route.child_names.last()) {
                // A configured alias can map straight to a module, but `@game` alone is the
                // `DataModel`.
                (0, RequireAlias::Game, None) => Err(RequirePathRefusal::NamesDataModel {
                    path: path.to_owned(),
                }),
                (0, RequireAlias::Game, Some(_)) | (0, RequireAlias::Configured(_), _) => {
                    Ok(RequirePath::Alias {
                        alias,
                        child_names: route.child_names,
                    })
                }
                (_, RequireAlias::Game | RequireAlias::Configured(_), _) => {
                    Err(RequirePathRefusal::ClimbsAboveAlias {
                        path: path.to_owned(),
                    })
                }
            }
        }
    }
}

/// The start of a string path, before its segments are read.
enum PathStart<'path> {
    /// `./`, `../` or `@self`: the importing module, with `./` and `../` read as parent steps.
    Importer,
    /// Any other `@` alias.
    Alias(RequireAlias<'path>),
}

/// One part of a string path, with the whole path as written for refusals.
struct PathPart<'path> {
    text: &'path str,
    written_path: &'path str,
}

/// Reads the alias after a path's `@`.
fn read_alias<'path>(alias: &PathPart<'path>) -> Result<PathStart<'path>, RequirePathRefusal> {
    match alias.text.parse::<ReservedAlias>() {
        Ok(ReservedAlias::Importer) => Ok(PathStart::Importer),
        Ok(ReservedAlias::Game) => Ok(PathStart::Alias(RequireAlias::Game)),
        // strum's parse error carries nothing: the alias is simply not a reserved one.
        Err(_) => Ok(PathStart::Alias(RequireAlias::Configured(
            read_module_name(RequirePathName {
                name: Cow::Borrowed(alias.text),
                written_path: alias.written_path,
            })?,
        ))),
    }
}

/// Reads the `/`-separated segments after a path's start.
fn read_path_segments<'path>(
    segments: &PathPart<'path>,
) -> Result<Vec<RequireStep<'path>>, RequirePathRefusal> {
    let mut steps = Vec::new();
    for (index, segment) in segments.text.split('/').enumerate() {
        if segment.is_empty() {
            return Err(RequirePathRefusal::EmptySegment {
                path: segments.written_path.to_owned(),
                index: index + 1,
            });
        }
        match segment.parse::<DotSegment>() {
            Ok(DotSegment::Current) => {}
            Ok(DotSegment::Parent) => steps.push(RequireStep::Parent),
            // strum's parse error carries nothing: the segment is simply a child name.
            Err(_) => steps.push(RequireStep::Child(read_module_name(RequirePathName {
                name: Cow::Borrowed(segment),
                written_path: segments.written_path,
            })?)),
        }
    }
    Ok(steps)
}

/// Walks a relative `require` from its importer to the module it names in the output folder.
/// A module file named `folder/init` builds the module `folder` itself, as Rojo builds it.
///
/// # Errors
///
/// Returns [`RequirePathRefusal::NamesOutputFolder`] when the path ends at the output folder
/// itself rather than at a module, [`RequirePathRefusal::NamesImporter`] when it ends at the
/// importing module, and [`RequirePathRefusal::NamesInitFile`] when it ends at a child named
/// `init`, which Rojo builds into its folder.
pub fn resolve_relative_require(
    request: &RelativeRequire<'_>,
) -> Result<NativeRequire, RequirePathRefusal> {
    let importer_path = module_name_instance_path(request.importer_module_name);
    let mut instance_path = importer_path.clone();
    for _ in 0..request.route.parent_steps {
        let Some(_) = instance_path.pop() else {
            return Ok(NativeRequire::OutsideOutputFolder {
                written_path: request.written_path.to_owned(),
                place: UncheckedPlace::AboveOutputFolder,
            });
        };
    }
    let last_stem = request
        .route
        .child_names
        .last()
        .and_then(|last| find_folder_file_stem(&*last.name));
    match last_stem {
        Some(FolderFileStem::Init) => {
            return Err(RequirePathRefusal::NamesInitFile {
                path: request.written_path.to_owned(),
            });
        }
        // `index` names a file only TypeScript reads; Rojo builds `index.luau` as a module.
        Some(FolderFileStem::Index) | None => {}
    }
    instance_path.extend(request.route.child_names.iter().map(|name| &*name.name));
    if instance_path.is_empty() {
        return Err(RequirePathRefusal::NamesOutputFolder {
            path: request.written_path.to_owned(),
        });
    }
    if instance_path == importer_path {
        return Err(RequirePathRefusal::NamesImporter {
            path: request.written_path.to_owned(),
        });
    }
    Ok(NativeRequire::Module {
        module_name: instance_path.join("/"),
    })
}

/// Renders the `require` argument that loads one placed module from another: the route climbs
/// from the importer to the output folder and walks down the target's instance path.
#[must_use]
pub(super) fn render_gleam_require_argument(
    require_style: LuauRequireStyle,
    require: &GleamRequire<'_>,
) -> String {
    render_relative_require(
        require_style,
        &RouteText {
            parent_steps: module_name_instance_path(require.importer_module_name).len(),
            child_names: module_name_instance_path(require.target_module_name),
        },
    )
}

/// Renders the `require` argument for a read `roblox:` path.
pub(super) fn render_roblox_require_argument(
    require_style: LuauRequireStyle,
    path: &RequirePath<'_>,
    written_path: &str,
) -> Result<String, LuauRefusal> {
    let (alias, child_names) = match path {
        RequirePath::Relative(route) => {
            return Ok(render_relative_require(
                require_style,
                &RouteText {
                    parent_steps: route.parent_steps,
                    child_names: route.child_names.iter().map(|name| &*name.name).collect(),
                },
            ));
        }
        RequirePath::Alias { alias, child_names } => (alias, child_names),
    };
    let child_names = child_names.iter().map(|name| &*name.name);
    match (require_style, alias) {
        (LuauRequireStyle::StringPath, alias) => {
            let mut text = format!("@{}", alias_text(alias));
            push_child_path(&mut text, child_names);
            Ok(quote_string(&text))
        }
        (LuauRequireStyle::ModuleScript, RequireAlias::Game) => Ok(module_script_expression(
            InstanceRoot::Game.into(),
            child_names,
        )),
        (LuauRequireStyle::ModuleScript, RequireAlias::Configured(alias)) => {
            Err(LuauRefusal::UnsupportedRobloxModuleAlias {
                path: written_path.to_owned(),
                alias: format!("@{}", alias.name),
            })
        }
    }
}

#[must_use]
fn alias_text<'alias>(alias: &'alias RequireAlias<'_>) -> &'alias str {
    match alias {
        RequireAlias::Game => ReservedAlias::Game.into(),
        RequireAlias::Configured(name) => &name.name,
    }
}

#[must_use]
fn render_relative_require(require_style: LuauRequireStyle, route: &RouteText<'_>) -> String {
    match require_style {
        LuauRequireStyle::StringPath => quote_string(&string_require_path(route)),
        LuauRequireStyle::ModuleScript => {
            let mut root = <&str>::from(InstanceRoot::Script).to_owned();
            for _ in 0..route.parent_steps {
                root.push('.');
                root.push_str(InstanceProperty::Parent.into());
            }
            module_script_expression(&root, route.child_names.iter().copied())
        }
    }
}

/// Writes a relative route as the string path Luau resolves: `@self` for no parent steps, `.`
/// for the importer's folder, and `..` for each folder above it.
#[must_use]
fn string_require_path(route: &RouteText<'_>) -> String {
    let mut path = String::new();
    match route.parent_steps {
        0 => {
            path.push('@');
            path.push_str(ReservedAlias::Importer.into());
        }
        1 => path.push_str(DotSegment::Current.into()),
        more => {
            path.push_str(DotSegment::Parent.into());
            for _ in 2..more {
                path.push('/');
                path.push_str(DotSegment::Parent.into());
            }
        }
    }
    push_child_path(&mut path, route.child_names.iter().copied());
    path
}

fn push_child_path<'name>(path: &mut String, child_names: impl Iterator<Item = &'name str>) {
    for name in child_names {
        path.push('/');
        path.push_str(name);
    }
}

/// Writes the instance path from `root` through `child_names`. Each step waits for its child,
/// and a child still missing when the wait ends raises an error naming the whole path and that
/// child, so the `require` never receives nil.
#[must_use]
fn module_script_expression<'name>(
    root: &str,
    child_names: impl Iterator<Item = &'name str>,
) -> String {
    let child_names = child_names.collect::<Vec<_>>();
    let mut full_path = root.to_owned();
    push_child_path(&mut full_path, child_names.iter().copied());
    let mut expression = root.to_owned();
    for (position, name) in child_names.iter().enumerate() {
        match position {
            0 => {}
            // `or` binds looser than `:`, so the previous step's fallback needs its own
            // parentheses before the next lookup.
            _ => expression = format!("({expression})"),
        }
        let missing_message =
            format!("gleam-luau: {full_path} is missing {name} after {CHILD_WAIT_SECONDS} seconds");
        expression = format!(
            "{expression}:{lookup}({name}, {CHILD_WAIT_SECONDS}) or {failure}({message})",
            lookup = <&str>::from(ChildLookupMethod::WaitForChild),
            name = quote_string(name),
            failure = <&str>::from(ChildLookupFailure::Error),
            message = quote_string(&missing_message),
        );
    }
    expression
}
