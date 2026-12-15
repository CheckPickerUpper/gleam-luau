import roblox/types.{
  type AnimationClip, type ClassToken, type CurveAnimation, type Instance,
}

/// Class token for narrowing values to `CurveAnimation`.
pub fn class() -> ClassToken(Instance(AnimationClip(CurveAnimation))) {
  types.class_token("CurveAnimation")
}

/// Creates a new `CurveAnimation` instance.
@external(javascript, "roblox:new", "CurveAnimation")
pub fn new() -> Instance(AnimationClip(CurveAnimation))
