import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Feature, type Hole, type Instance, type JointInstance,
  type VelocityMotor,
}

/// Class token for narrowing values to `VelocityMotor`.
pub fn class() -> ClassToken(Instance(JointInstance(VelocityMotor))) {
  types.class_token("VelocityMotor")
}

/// Creates a new `VelocityMotor` instance.
@external(javascript, "roblox:new", "VelocityMotor")
pub fn new() -> Instance(JointInstance(VelocityMotor))

/// Reads the `CurrentAngle` property of `VelocityMotor`.
@external(javascript, "roblox:get", "CurrentAngle")
pub fn current_angle(self: Instance(JointInstance(VelocityMotor))) -> Float

/// Sets the `CurrentAngle` property of `VelocityMotor`.
@external(javascript, "roblox:set", "CurrentAngle")
pub fn set_current_angle(
  self: Instance(JointInstance(VelocityMotor)),
  value value: Float,
) -> Nil

/// Reads the `DesiredAngle` property of `VelocityMotor`.
@external(javascript, "roblox:get", "DesiredAngle")
pub fn desired_angle(self: Instance(JointInstance(VelocityMotor))) -> Float

/// Sets the `DesiredAngle` property of `VelocityMotor`.
@external(javascript, "roblox:set", "DesiredAngle")
pub fn set_desired_angle(
  self: Instance(JointInstance(VelocityMotor)),
  value value: Float,
) -> Nil

/// Reads the `Hole` property of `VelocityMotor`.
@external(javascript, "roblox:get_option", "Hole")
pub fn hole(
  self: Instance(JointInstance(VelocityMotor)),
) -> Option(Instance(Feature(Hole)))

/// Sets the `Hole` property of `VelocityMotor`.
@external(javascript, "roblox:set_option", "Hole")
pub fn set_hole(
  self: Instance(JointInstance(VelocityMotor)),
  value value: Option(Instance(Feature(Hole))),
) -> Nil

/// Reads the `MaxVelocity` property of `VelocityMotor`.
@external(javascript, "roblox:get", "MaxVelocity")
pub fn max_velocity(self: Instance(JointInstance(VelocityMotor))) -> Float

/// Sets the `MaxVelocity` property of `VelocityMotor`.
@external(javascript, "roblox:set", "MaxVelocity")
pub fn set_max_velocity(
  self: Instance(JointInstance(VelocityMotor)),
  value value: Float,
) -> Nil
