import roblox/types.{type ClassToken, type Instance, type SessionService}

/// Class token for narrowing values to `SessionService`.
pub fn class() -> ClassToken(Instance(SessionService)) {
  types.class_token("SessionService")
}

/// Returns the `SessionService` singleton service.
@external(javascript, "roblox:service", "SessionService")
pub fn service() -> Instance(SessionService)
