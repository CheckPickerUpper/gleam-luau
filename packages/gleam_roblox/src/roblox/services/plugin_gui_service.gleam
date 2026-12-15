import roblox/types.{type ClassToken, type Instance, type PluginGuiService}

/// Class token for narrowing values to `PluginGuiService`.
pub fn class() -> ClassToken(Instance(PluginGuiService)) {
  types.class_token("PluginGuiService")
}

/// Returns the `PluginGuiService` singleton service.
@external(javascript, "roblox:service", "PluginGuiService")
pub fn service() -> Instance(PluginGuiService)
