import roblox/types.{
  type ClassToken, type DynamicRotate, type Instance, type JointInstance,
}

/// Class token for narrowing values to `DynamicRotate`.
pub fn class() -> ClassToken(Instance(JointInstance(DynamicRotate))) {
  types.class_token("DynamicRotate")
}

/// Reads the `BaseAngle` property of `DynamicRotate`.
@external(javascript, "roblox:get", "BaseAngle")
pub fn base_angle(self: Instance(JointInstance(DynamicRotate))) -> Float

/// Sets the `BaseAngle` property of `DynamicRotate`.
@external(javascript, "roblox:set", "BaseAngle")
pub fn set_base_angle(
  self: Instance(JointInstance(DynamicRotate)),
  value value: Float,
) -> Nil
