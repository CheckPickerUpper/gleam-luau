import roblox/types.{
  type ClassToken, type Exact, type Instance, type JointInstance, type Motor,
  type Unknown,
}

/// Class token for narrowing values to `Motor`.
pub fn class() -> ClassToken(Instance(JointInstance(Motor(Unknown)))) {
  types.class_token("Motor")
}

/// Creates a new `Motor` instance.
@external(javascript, "roblox:new", "Motor")
pub fn new() -> Instance(JointInstance(Motor(Exact)))

/// Reads the `CurrentAngle` property of `Motor`.
@external(javascript, "roblox:get", "CurrentAngle")
pub fn current_angle(self: Instance(JointInstance(Motor(sub)))) -> Float

/// Sets the `CurrentAngle` property of `Motor`.
@external(javascript, "roblox:set", "CurrentAngle")
pub fn set_current_angle(
  self: Instance(JointInstance(Motor(sub))),
  value value: Float,
) -> Nil

/// Reads the `DesiredAngle` property of `Motor`.
@external(javascript, "roblox:get", "DesiredAngle")
pub fn desired_angle(self: Instance(JointInstance(Motor(sub)))) -> Float

/// Sets the `DesiredAngle` property of `Motor`.
@external(javascript, "roblox:set", "DesiredAngle")
pub fn set_desired_angle(
  self: Instance(JointInstance(Motor(sub))),
  value value: Float,
) -> Nil

/// Reads the `MaxVelocity` property of `Motor`.
@external(javascript, "roblox:get", "MaxVelocity")
pub fn max_velocity(self: Instance(JointInstance(Motor(sub)))) -> Float

/// Sets the `MaxVelocity` property of `Motor`.
@external(javascript, "roblox:set", "MaxVelocity")
pub fn set_max_velocity(
  self: Instance(JointInstance(Motor(sub))),
  value value: Float,
) -> Nil

/// Calls `Motor:SetDesiredAngle`.
@external(javascript, "roblox:method", "SetDesiredAngle")
pub fn set_desired_angle_2(
  self: Instance(JointInstance(Motor(sub))),
  value value: Float,
) -> Nil
