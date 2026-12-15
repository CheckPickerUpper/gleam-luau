import roblox/types.{
  type AnimationFromVideoCreatorService, type ClassToken, type Instance,
}

/// Class token for narrowing values to `AnimationFromVideoCreatorService`.
pub fn class() -> ClassToken(Instance(AnimationFromVideoCreatorService)) {
  types.class_token("AnimationFromVideoCreatorService")
}

/// Returns the `AnimationFromVideoCreatorService` singleton service.
@external(javascript, "roblox:service", "AnimationFromVideoCreatorService")
pub fn service() -> Instance(AnimationFromVideoCreatorService)
