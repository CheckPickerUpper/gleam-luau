import roblox/types.{type ClassToken, type Instance, type ServerScriptService}

/// Class token for narrowing values to `ServerScriptService`.
pub fn class() -> ClassToken(Instance(ServerScriptService)) {
  types.class_token("ServerScriptService")
}

/// Returns the `ServerScriptService` singleton service.
@external(javascript, "roblox:service", "ServerScriptService")
pub fn service() -> Instance(ServerScriptService)
