import roblox/types.{type ClassToken, type Instance, type PluginDebugService}

/// Class token for narrowing values to `PluginDebugService`.
pub fn class() -> ClassToken(Instance(PluginDebugService)) {
  types.class_token("PluginDebugService")
}

/// Returns the `PluginDebugService` singleton service.
@external(javascript, "roblox:service", "PluginDebugService")
pub fn service() -> Instance(PluginDebugService)
