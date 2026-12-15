import roblox/types.{type ClassToken, type ConfigureServerService, type Instance}

/// Class token for narrowing values to `ConfigureServerService`.
pub fn class() -> ClassToken(Instance(ConfigureServerService)) {
  types.class_token("ConfigureServerService")
}

/// Returns the `ConfigureServerService` singleton service.
@external(javascript, "roblox:service", "ConfigureServerService")
pub fn service() -> Instance(ConfigureServerService)
