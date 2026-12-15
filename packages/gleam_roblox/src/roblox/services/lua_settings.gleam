import roblox/types.{type ClassToken, type Instance, type LuaSettings}

/// Class token for narrowing values to `LuaSettings`.
pub fn class() -> ClassToken(Instance(LuaSettings)) {
  types.class_token("LuaSettings")
}

/// Returns the `LuaSettings` singleton service.
@external(javascript, "roblox:service", "LuaSettings")
pub fn service() -> Instance(LuaSettings)
