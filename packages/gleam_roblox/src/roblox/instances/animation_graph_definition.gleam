import roblox/types.{
  type AnimationClip, type AnimationGraphDefinition, type ClassToken,
  type Instance,
}

/// Class token for narrowing values to `AnimationGraphDefinition`.
pub fn class() -> ClassToken(Instance(AnimationClip(AnimationGraphDefinition))) {
  types.class_token("AnimationGraphDefinition")
}

/// Creates a new `AnimationGraphDefinition` instance.
@external(javascript, "roblox:new", "AnimationGraphDefinition")
pub fn new() -> Instance(AnimationClip(AnimationGraphDefinition))
