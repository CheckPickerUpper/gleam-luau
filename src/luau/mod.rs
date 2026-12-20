mod bit_array;
mod diagnostics_runtime;
mod emit_project;
mod equality;
mod lower;
mod module_model;
mod module_require;
mod render_module;
pub(crate) mod roblox_intrinsic;
mod shared_runtime;
mod stdlib_runtime;
pub(crate) mod syntax;
mod variant_representation;

pub(crate) use emit_project::{ProjectDeclarationRequirements, emit_project};
pub(crate) use lower::emit_modules;
pub use module_model::supports_direct_function_arity;
pub use module_require::{
    ChildLookupFailure, ChildLookupMethod, FolderFileStem, InstanceProperty, InstanceRoot,
    LuauRequireStyle, ModuleFileExtension, ModuleFilePlacement, ModuleName, RelativeRequire,
    RequireAlias, RequirePath, RequirePathName, RequireRoute, RequireStep, ServiceLookupMethod,
    folder_module_name, read_module_name, read_require_route, read_require_string_path,
    resolve_relative_require, strip_folder_stem,
};
pub(crate) use shared_runtime::{
    ExportScope, RUNTIME_EMPTY_LIST_EXPORT, RUNTIME_OPTION_NONE_EXPORT, RUNTIME_OPTION_SOME_EXPORT,
    RUNTIME_RESULT_ERROR_EXPORT, RUNTIME_RESULT_OK_EXPORT, RuntimeDeclarationExport,
    SHARED_RUNTIME_MODULE,
};
