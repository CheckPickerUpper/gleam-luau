import roblox/types.{type ClassToken, type Instance, type LuaWebService}

/// Class token for narrowing values to `LuaWebService`.
pub fn class() -> ClassToken(Instance(LuaWebService)) {
  types.class_token("LuaWebService")
}

/// Returns the `LuaWebService` singleton service.
@external(javascript, "roblox:service", "LuaWebService")
pub fn service() -> Instance(LuaWebService)
