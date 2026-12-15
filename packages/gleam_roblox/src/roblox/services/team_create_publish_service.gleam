import roblox/types.{
  type ClassToken, type Instance, type TeamCreatePublishService,
}

/// Class token for narrowing values to `TeamCreatePublishService`.
pub fn class() -> ClassToken(Instance(TeamCreatePublishService)) {
  types.class_token("TeamCreatePublishService")
}

/// Returns the `TeamCreatePublishService` singleton service.
@external(javascript, "roblox:service", "TeamCreatePublishService")
pub fn service() -> Instance(TeamCreatePublishService)
