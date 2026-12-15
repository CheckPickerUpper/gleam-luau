import roblox/types.{
  type ClassToken, type Instance, type NumberPose, type PoseBase,
}

/// Class token for narrowing values to `NumberPose`.
pub fn class() -> ClassToken(Instance(PoseBase(NumberPose))) {
  types.class_token("NumberPose")
}

/// Creates a new `NumberPose` instance.
@external(javascript, "roblox:new", "NumberPose")
pub fn new() -> Instance(PoseBase(NumberPose))

/// Reads the `Value` property of `NumberPose`.
@external(javascript, "roblox:get", "Value")
pub fn value(self: Instance(PoseBase(NumberPose))) -> Float

/// Sets the `Value` property of `NumberPose`.
@external(javascript, "roblox:set", "Value")
pub fn set_value(
  self: Instance(PoseBase(NumberPose)),
  value value: Float,
) -> Nil
