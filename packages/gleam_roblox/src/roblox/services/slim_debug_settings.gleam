import roblox/types.{type ClassToken, type Instance, type SlimDebugSettings}

/// Class token for narrowing values to `SlimDebugSettings`.
pub fn class() -> ClassToken(Instance(SlimDebugSettings)) {
  types.class_token("SlimDebugSettings")
}

/// Returns the `SlimDebugSettings` singleton service.
@external(javascript, "roblox:service", "SlimDebugSettings")
pub fn service() -> Instance(SlimDebugSettings)
