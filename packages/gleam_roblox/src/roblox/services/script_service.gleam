import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type ScriptService, type Unknown,
}

/// Class token for narrowing values to `ScriptService`.
pub fn class() -> ClassToken(Instance(ScriptService)) {
  types.class_token("ScriptService")
}

/// Returns the `ScriptService` singleton service.
@external(javascript, "roblox:service", "ScriptService")
pub fn service() -> Instance(ScriptService)

/// Calls `ScriptService:ResolveModulePath`.
@external(javascript, "roblox:method_option", "ResolveModulePath")
pub fn resolve_module_path(
  self: Instance(ScriptService),
  relative_to relative_to: Instance(sub_1),
  path path: String,
) -> Option(Instance(Unknown))
