import roblox/types.{
  type AnimationFromVideoCreatorStudioService, type ClassToken, type Instance,
}

/// Class token for narrowing values to `AnimationFromVideoCreatorStudioService`.
pub fn class() -> ClassToken(Instance(AnimationFromVideoCreatorStudioService)) {
  types.class_token("AnimationFromVideoCreatorStudioService")
}

/// Returns the `AnimationFromVideoCreatorStudioService` singleton service.
@external(javascript, "roblox:service", "AnimationFromVideoCreatorStudioService")
pub fn service() -> Instance(AnimationFromVideoCreatorStudioService)
