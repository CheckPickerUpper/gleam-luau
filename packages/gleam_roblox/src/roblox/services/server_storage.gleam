import roblox/types.{type ClassToken, type Instance, type ServerStorage}

/// Class token for narrowing values to `ServerStorage`.
pub fn class() -> ClassToken(Instance(ServerStorage)) {
  types.class_token("ServerStorage")
}

/// Returns the `ServerStorage` singleton service.
@external(javascript, "roblox:service", "ServerStorage")
pub fn service() -> Instance(ServerStorage)
