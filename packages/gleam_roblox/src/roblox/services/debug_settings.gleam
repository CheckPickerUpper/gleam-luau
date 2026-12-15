import roblox/types.{type ClassToken, type DebugSettings, type Instance}

/// Class token for narrowing values to `DebugSettings`.
pub fn class() -> ClassToken(Instance(DebugSettings)) {
  types.class_token("DebugSettings")
}

/// Returns the `DebugSettings` singleton service.
@external(javascript, "roblox:service", "DebugSettings")
pub fn service() -> Instance(DebugSettings)
