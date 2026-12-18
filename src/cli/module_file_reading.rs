use std::{
    collections::BTreeSet,
    ffi::OsStr,
    path::{Path, PathBuf},
};

use gleam_luau::{FolderFileStem, ModuleFileExtension, strip_folder_stem};
use strum::IntoEnumIterator;

use super::output_directory::{
    EndingReading, FileNameEnding, file_name_with_ending, has_extension, has_name_suffix,
    read_ending,
};

/// One kind of file the build writes for each module, with the names its files take.
#[derive(Clone, Copy)]
pub(super) struct ModuleFileKind {
    /// How the file's name ends after the module's name.
    pub(super) ending: FileNameEnding<'static>,
    /// The stem the tool reading this kind takes as its folder's own file.
    pub(super) folder_stem: FolderFileStem,
}

/// The name endings TypeScript reads for the import path `./name`, as `name.ts`, `name.tsx`
/// and `name.d.ts`, or the same files named `index` inside the folder `name`.
#[derive(Clone, Copy, strum::IntoStaticStr, strum::EnumIter)]
enum TypeScriptModuleEnding {
    #[strum(serialize = ".ts")]
    Source,
    #[strum(serialize = ".tsx")]
    JsxSource,
    #[strum(serialize = ".d.ts")]
    Declaration,
}

/// The file TypeScript reads for the import path `./name` before `name/index.d.ts`, taking
/// the module from the file its `types` or `main` names.
const TYPESCRIPT_FOLDER_MANIFEST: &str = "package.json";

/// The name endings of the files other than scripts that Rojo 7.7 reads, as its sourcemap
/// shows them.
#[derive(Clone, Copy, strum::IntoStaticStr, strum::EnumIter)]
enum RojoDataFileEnding {
    /// A `LocalizationTable`; `folder/init.csv` makes the folder one.
    #[strum(serialize = ".csv")]
    LocalizationTable,
    #[strum(serialize = ".json")]
    JsonModule,
    #[strum(serialize = ".jsonc")]
    JsoncModule,
    #[strum(serialize = ".toml")]
    TomlModule,
    #[strum(serialize = ".yaml")]
    YamlModule,
    #[strum(serialize = ".yml")]
    YmlModule,
    /// A `StringValue`.
    #[strum(serialize = ".txt")]
    StringValue,
    #[strum(serialize = ".model.json")]
    JsonModel,
    #[strum(serialize = ".model.jsonc")]
    JsoncModel,
    #[strum(serialize = ".rbxm")]
    BinaryModel,
    #[strum(serialize = ".rbxmx")]
    XmlModel,
    /// Properties for the instance of the same name, which builds no instance itself.
    #[strum(serialize = ".meta.json")]
    JsonMetadata,
    #[strum(serialize = ".meta.jsonc")]
    JsoncMetadata,
}

/// The name endings of Rojo project files. A project file inside the output folder is a nested
/// project; `folder/default.project.json` makes the folder that project. Each is longer than
/// the `.json` or `.jsonc` ending it ends with, so it is read before [`RojoDataFileEnding`].
#[derive(Clone, Copy, strum::IntoStaticStr, strum::EnumIter)]
enum RojoProjectFileEnding {
    #[strum(serialize = ".project.json")]
    Json,
    #[strum(serialize = ".project.jsonc")]
    Jsonc,
}

/// The stem of the project file Rojo reads a folder holding it as.
const ROJO_FOLDER_PROJECT_STEM: &str = "default";

/// The word before a script file's extension that makes Rojo build a `Script`, `LocalScript`
/// or plugin script where a plain file builds a `ModuleScript`, under the same name.
#[derive(Clone, Copy, strum::IntoStaticStr, strum::EnumIter)]
#[strum(serialize_all = "lowercase")]
enum RojoScriptSuffix {
    Server,
    Client,
    Plugin,
}

/// The module a file in the output folder stands for under the tool that reads it.
#[derive(Clone, PartialEq, Eq, PartialOrd, Ord)]
pub(super) struct ModuleReading {
    /// The stem the tool reading the file takes as its folder's own file.
    pub(super) folder_stem: FolderFileStem,
    /// The instance or import path the file builds, relative to the output folder.
    pub(super) location: PathBuf,
}

/// A file in the output folder read as the module it stands for.
pub(super) enum ModuleFileReading {
    /// A tool builds a module from the file.
    Module { module: ModuleReading },
    /// The tool takes the file as the output folder's own, as Rojo does a top-level
    /// `init.luau`, so the output folder itself becomes a module.
    OutputFolder,
    /// Rojo builds an instance from the file under the name written inside it, as a nested
    /// `name.project.json` takes its project's `name`, so its file name tells nothing.
    NamedInside,
    /// No tool reads the file as a module.
    OtherFile,
}

/// What each tool reads one file in the output folder as. A `package.json` is read by both.
pub(super) struct ModuleFileReadings {
    /// What TypeScript reads the file as.
    pub(super) typescript: ModuleFileReading,
    /// What Rojo builds from the file.
    pub(super) rojo: ModuleFileReading,
}

/// Whether a file builds an instance named like a folder this build writes modules into.
pub(super) enum FolderNaming {
    /// Rojo builds the file into an instance named like `folder`, beside the folder's own.
    NamesFolder { folder: PathBuf },
    /// The file names no such folder.
    NamesNoFolder,
}

/// The path the same written file takes under the module's other placement.
pub(super) enum OtherPlacement {
    /// `name/init.luau` for `name.luau` and back, `name/index.d.ts` for `name.d.ts` and back.
    At { path: PathBuf },
    /// The file has no other placement, as a top-level `init.luau` or a file no tool reads as
    /// a module.
    NoOtherPlacement,
}

/// The longest of a set of name endings a path has.
enum LongestEnding<Ending> {
    Ends {
        ending: Ending,
        without_ending: PathBuf,
    },
    EndsOtherwise,
}

/// The declaration file the build writes for each module.
#[must_use]
pub(super) fn typescript_declaration_file() -> ModuleFileKind {
    ModuleFileKind {
        ending: FileNameEnding::NameSuffix(TypeScriptModuleEnding::Declaration.into()),
        folder_stem: FolderFileStem::Index,
    }
}

/// The Luau file the build writes for each module.
#[must_use]
pub(super) fn luau_module_file() -> ModuleFileKind {
    ModuleFileKind {
        ending: FileNameEnding::Extension(ModuleFileExtension::Luau.into()),
        folder_stem: FolderFileStem::Init,
    }
}

/// The endings of every file kind the build writes or Rojo builds a script from: each script
/// extension and TypeScript's declaration files. `--clean` removes these files.
#[must_use]
pub(super) fn module_file_endings() -> Vec<FileNameEnding<'static>> {
    ModuleFileExtension::iter()
        .map(|extension| FileNameEnding::Extension(extension.into()))
        .chain([typescript_declaration_file().ending])
        .collect()
}

/// The file of `kind` for the module at `module_folder` when it has modules of its own.
#[must_use]
pub(super) fn folder_module_file(module_folder: &Path, kind: ModuleFileKind) -> PathBuf {
    module_folder.join(file_name_with_ending(kind.folder_stem.into(), kind.ending))
}

/// Reads a file in the output folder as the module each tool reading it builds.
#[must_use]
pub(super) fn read_module_file(path: &Path) -> ModuleFileReadings {
    ModuleFileReadings {
        typescript: read_typescript_module_file(path),
        rojo: read_rojo_module_file(path),
    }
}

/// Whether `path` names a Rojo project file.
#[must_use]
pub(super) fn is_rojo_project_file(path: &Path) -> bool {
    RojoProjectFileEnding::iter().any(|ending| has_name_suffix(path, ending.into()))
}

/// Reads a file as the module TypeScript resolves an import path to: a source or declaration
/// file, or the `package.json` of the folder an import path names. A top-level `package.json`
/// stands for the output folder itself, as TypeScript reads it for an import of that folder.
#[must_use]
fn read_typescript_module_file(path: &Path) -> ModuleFileReading {
    if path.file_name() == Some(OsStr::new(TYPESCRIPT_FOLDER_MANIFEST)) {
        let mut folder = path.to_path_buf();
        folder.pop();
        return folder_location(FolderFileStem::Index, folder);
    }
    match find_longest_ending::<TypeScriptModuleEnding>(path) {
        LongestEnding::Ends { without_ending, .. } => {
            module_location(FolderFileStem::Index, &without_ending)
        }
        LongestEnding::EndsOtherwise => ModuleFileReading::OtherFile,
    }
}

/// Reads a file as what Rojo builds from it: every script file, whose `.server`, `.client` or
/// `.plugin` word changes the kind of script and not its name, and every other file Rojo
/// builds an instance from.
#[must_use]
fn read_rojo_module_file(path: &Path) -> ModuleFileReading {
    match read_rojo_script_file(path) {
        EndingReading::Ends { without_ending } => {
            return module_location(FolderFileStem::Init, &without_ending);
        }
        EndingReading::EndsOtherwise => {}
    }
    match find_longest_ending::<RojoProjectFileEnding>(path) {
        LongestEnding::Ends { without_ending, .. } => {
            return read_rojo_project_file(&without_ending);
        }
        LongestEnding::EndsOtherwise => {}
    }
    match find_longest_ending::<RojoDataFileEnding>(path) {
        LongestEnding::Ends {
            ending,
            without_ending,
        } => read_rojo_data_file(ending, &without_ending),
        LongestEnding::EndsOtherwise => ModuleFileReading::OtherFile,
    }
}

/// Whether Rojo builds `file`, read as `module`, into an instance named like a folder this
/// build writes modules into. TypeScript reads `./lib/inner` straight to the file whatever
/// `lib.d.ts` holds, so a declaration beside a placed folder misleads nothing. A
/// `lib/init.luau` sits inside the folder and makes it the module that holds its children,
/// which lookups still find.
#[must_use]
pub(super) fn find_named_folder(
    file: &Path,
    module: &ModuleReading,
    placed_folders: &BTreeSet<PathBuf>,
) -> FolderNaming {
    match module.folder_stem {
        FolderFileStem::Init
            if placed_folders.contains(&module.location) && !file.starts_with(&module.location) =>
        {
            FolderNaming::NamesFolder {
                folder: module.location.clone(),
            }
        }
        FolderFileStem::Init | FolderFileStem::Index => FolderNaming::NamesNoFolder,
    }
}

/// The path a module file takes under the module's other placement, where the same tool reads
/// it as the same module.
#[must_use]
pub(super) fn find_other_placement(path: &Path) -> OtherPlacement {
    let declaration = typescript_declaration_file();
    match read_ending(path, declaration.ending) {
        EndingReading::Ends { without_ending } => {
            return place_otherwise(&PlacedModuleFile {
                path,
                without_ending: &without_ending,
                folder_stem: declaration.folder_stem,
            });
        }
        EndingReading::EndsOtherwise => {}
    }
    match read_rojo_script_file(path) {
        EndingReading::Ends { without_ending } => place_otherwise(&PlacedModuleFile {
            path,
            without_ending: &without_ending,
            folder_stem: FolderFileStem::Init,
        }),
        EndingReading::EndsOtherwise => OtherPlacement::NoOtherPlacement,
    }
}

/// A module file's path read against the ending its tool takes off.
struct PlacedModuleFile<'path> {
    /// The file's path.
    path: &'path Path,
    /// The same path with its ending taken off.
    without_ending: &'path Path,
    /// The stem the tool reading the file takes as its folder's own file.
    folder_stem: FolderFileStem,
}

/// Moves a file into the folder of its name as its folder's own file, or out of that folder
/// when it is the folder's own file already.
#[must_use]
fn place_otherwise(file: &PlacedModuleFile<'_>) -> OtherPlacement {
    let PlacedModuleFile {
        path,
        without_ending,
        folder_stem,
    } = *file;
    let (Some(file_name), Some(stem)) = (
        path.file_name().and_then(OsStr::to_str),
        without_ending.file_name().and_then(OsStr::to_str),
    ) else {
        return OtherPlacement::NoOtherPlacement;
    };
    let Some(ending) = file_name.strip_prefix(stem) else {
        return OtherPlacement::NoOtherPlacement;
    };
    let folder_stem_name: &str = folder_stem.into();
    if stem != folder_stem_name {
        return OtherPlacement::At {
            path: without_ending.join(format!("{folder_stem_name}{ending}")),
        };
    }
    let Some(folder) = without_ending.parent() else {
        return OtherPlacement::NoOtherPlacement;
    };
    let Some(folder_name) = folder.file_name().and_then(OsStr::to_str) else {
        return OtherPlacement::NoOtherPlacement;
    };
    OtherPlacement::At {
        path: folder.with_file_name(format!("{folder_name}{ending}")),
    }
}

/// Reads a Rojo script file name, taking off its extension and any script word before it.
#[must_use]
fn read_rojo_script_file(path: &Path) -> EndingReading {
    if !ModuleFileExtension::iter().any(|extension| has_extension(path, extension.into())) {
        return EndingReading::EndsOtherwise;
    }
    let mut without_ending = path.with_extension("");
    if RojoScriptSuffix::iter().any(|suffix| has_extension(&without_ending, suffix.into())) {
        without_ending = without_ending.with_extension("");
    }
    EndingReading::Ends { without_ending }
}

/// Reads a file Rojo builds something other than a script or project from. A file builds an
/// instance named by its name without the ending, except that `folder/init.csv` stands for its
/// folder, and a metadata file builds none.
#[must_use]
fn read_rojo_data_file(ending: RojoDataFileEnding, without_ending: &Path) -> ModuleFileReading {
    match ending {
        RojoDataFileEnding::LocalizationTable => {
            module_location(FolderFileStem::Init, without_ending)
        }
        RojoDataFileEnding::JsonModule
        | RojoDataFileEnding::JsoncModule
        | RojoDataFileEnding::TomlModule
        | RojoDataFileEnding::YamlModule
        | RojoDataFileEnding::YmlModule
        | RojoDataFileEnding::StringValue
        | RojoDataFileEnding::JsonModel
        | RojoDataFileEnding::JsoncModel
        | RojoDataFileEnding::BinaryModel
        | RojoDataFileEnding::XmlModel => ModuleFileReading::Module {
            module: ModuleReading {
                folder_stem: FolderFileStem::Init,
                location: without_ending.to_path_buf(),
            },
        },
        RojoDataFileEnding::JsonMetadata | RojoDataFileEnding::JsoncMetadata => {
            ModuleFileReading::OtherFile
        }
    }
}

/// Reads a nested Rojo project file: `default.project.json` stands for the folder holding it,
/// and any other builds an instance named by the project's `name` inside it.
#[must_use]
fn read_rojo_project_file(without_ending: &Path) -> ModuleFileReading {
    if without_ending.file_name() == Some(OsStr::new(ROJO_FOLDER_PROJECT_STEM)) {
        let mut folder = without_ending.to_path_buf();
        folder.pop();
        return folder_location(FolderFileStem::Init, folder);
    }
    ModuleFileReading::NamedInside
}

/// The longest ending of `Ending` that `path` has, after a non-empty stem.
#[must_use]
fn find_longest_ending<Ending>(path: &Path) -> LongestEnding<Ending>
where
    Ending: IntoEnumIterator + Copy + Into<&'static str>,
{
    let longest = Ending::iter()
        .filter_map(
            |ending| match read_ending(path, FileNameEnding::NameSuffix(ending.into())) {
                EndingReading::Ends { without_ending } => Some((ending, without_ending)),
                EndingReading::EndsOtherwise => None,
            },
        )
        .min_by_key(|(_, without_ending)| without_ending.as_os_str().len());
    match longest {
        Some((ending, without_ending)) => LongestEnding::Ends {
            ending,
            without_ending,
        },
        None => LongestEnding::EndsOtherwise,
    }
}

/// The module a file with its ending taken off stands for under the tool that takes
/// `folder_stem` as its folder's own file, with that stem taken off.
#[must_use]
fn module_location(folder_stem: FolderFileStem, file_without_ending: &Path) -> ModuleFileReading {
    let location: PathBuf = strip_folder_stem(file_without_ending.iter().collect(), folder_stem)
        .into_iter()
        .collect();
    folder_location(folder_stem, location)
}

/// The module at `location`, or the output folder itself when `location` is empty.
#[must_use]
fn folder_location(folder_stem: FolderFileStem, location: PathBuf) -> ModuleFileReading {
    if location.as_os_str().is_empty() {
        return ModuleFileReading::OutputFolder;
    }
    ModuleFileReading::Module {
        module: ModuleReading {
            folder_stem,
            location,
        },
    }
}
