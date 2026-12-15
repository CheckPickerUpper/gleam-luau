import roblox/types.{type AnimationController, type ClassToken, type Instance}

/// Class token for narrowing values to `AnimationController`.
pub fn class() -> ClassToken(Instance(AnimationController)) {
  types.class_token("AnimationController")
}

/// Creates a new `AnimationController` instance.
@external(javascript, "roblox:new", "AnimationController")
pub fn new() -> Instance(AnimationController)
