import roblox/types.{
  type AnimationValueOutputDefinition, type ClassToken, type Instance,
}

/// Class token for narrowing values to `AnimationValueOutputDefinition`.
pub fn class() -> ClassToken(Instance(AnimationValueOutputDefinition)) {
  types.class_token("AnimationValueOutputDefinition")
}

/// Creates a new `AnimationValueOutputDefinition` instance.
@external(javascript, "roblox:new", "AnimationValueOutputDefinition")
pub fn new() -> Instance(AnimationValueOutputDefinition)
