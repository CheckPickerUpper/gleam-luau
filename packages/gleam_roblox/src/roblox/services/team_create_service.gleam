import roblox/types.{type ClassToken, type Instance, type TeamCreateService}

/// Class token for narrowing values to `TeamCreateService`.
pub fn class() -> ClassToken(Instance(TeamCreateService)) {
  types.class_token("TeamCreateService")
}

/// Returns the `TeamCreateService` singleton service.
@external(javascript, "roblox:service", "TeamCreateService")
pub fn service() -> Instance(TeamCreateService)
