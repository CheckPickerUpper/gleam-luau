import roblox/types.{
  type ClassToken, type Instance, type PluginManagementService,
}

/// Class token for narrowing values to `PluginManagementService`.
pub fn class() -> ClassToken(Instance(PluginManagementService)) {
  types.class_token("PluginManagementService")
}

/// Returns the `PluginManagementService` singleton service.
@external(javascript, "roblox:service", "PluginManagementService")
pub fn service() -> Instance(PluginManagementService)
