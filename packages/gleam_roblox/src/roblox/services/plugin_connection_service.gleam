import roblox/types.{
  type ClassToken, type Instance, type PluginConnectionService,
}

/// Class token for narrowing values to `PluginConnectionService`.
pub fn class() -> ClassToken(Instance(PluginConnectionService)) {
  types.class_token("PluginConnectionService")
}

/// Returns the `PluginConnectionService` singleton service.
@external(javascript, "roblox:service", "PluginConnectionService")
pub fn service() -> Instance(PluginConnectionService)
