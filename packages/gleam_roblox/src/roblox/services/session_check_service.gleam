import roblox/types.{type ClassToken, type Instance, type SessionCheckService}

/// Class token for narrowing values to `SessionCheckService`.
pub fn class() -> ClassToken(Instance(SessionCheckService)) {
  types.class_token("SessionCheckService")
}

/// Returns the `SessionCheckService` singleton service.
@external(javascript, "roblox:service", "SessionCheckService")
pub fn service() -> Instance(SessionCheckService)
