import roblox/types.{type ClassToken, type Instance, type MomentsService}

/// Class token for narrowing values to `MomentsService`.
pub fn class() -> ClassToken(Instance(MomentsService)) {
  types.class_token("MomentsService")
}

/// Returns the `MomentsService` singleton service.
@external(javascript, "roblox:service", "MomentsService")
pub fn service() -> Instance(MomentsService)
