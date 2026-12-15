import roblox/types.{type ClassToken, type Instance, type SessionStorage}

/// Class token for narrowing values to `SessionStorage`.
pub fn class() -> ClassToken(Instance(SessionStorage)) {
  types.class_token("SessionStorage")
}

/// Returns the `SessionStorage` singleton service.
@external(javascript, "roblox:service", "SessionStorage")
pub fn service() -> Instance(SessionStorage)
