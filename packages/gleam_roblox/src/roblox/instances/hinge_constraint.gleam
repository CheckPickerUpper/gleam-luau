import roblox/enums/actuator_type
import roblox/types.{
  type ClassToken, type Constraint, type HingeConstraint, type Instance,
}

/// Class token for narrowing values to `HingeConstraint`.
pub fn class() -> ClassToken(Instance(Constraint(HingeConstraint))) {
  types.class_token("HingeConstraint")
}

/// Creates a new `HingeConstraint` instance.
@external(javascript, "roblox:new", "HingeConstraint")
pub fn new() -> Instance(Constraint(HingeConstraint))

/// Reads the `ActuatorType` property of `HingeConstraint`.
@external(javascript, "roblox:get", "ActuatorType")
pub fn actuator_type(
  self: Instance(Constraint(HingeConstraint)),
) -> actuator_type.ActuatorType

/// Sets the `ActuatorType` property of `HingeConstraint`.
@external(javascript, "roblox:set", "ActuatorType")
pub fn set_actuator_type(
  self: Instance(Constraint(HingeConstraint)),
  value value: actuator_type.ActuatorType,
) -> Nil

/// Reads the `AngularResponsiveness` property of `HingeConstraint`.
@external(javascript, "roblox:get", "AngularResponsiveness")
pub fn angular_responsiveness(
  self: Instance(Constraint(HingeConstraint)),
) -> Float

/// Sets the `AngularResponsiveness` property of `HingeConstraint`.
@external(javascript, "roblox:set", "AngularResponsiveness")
pub fn set_angular_responsiveness(
  self: Instance(Constraint(HingeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `AngularSpeed` property of `HingeConstraint`.
@external(javascript, "roblox:get", "AngularSpeed")
pub fn angular_speed(self: Instance(Constraint(HingeConstraint))) -> Float

/// Sets the `AngularSpeed` property of `HingeConstraint`.
@external(javascript, "roblox:set", "AngularSpeed")
pub fn set_angular_speed(
  self: Instance(Constraint(HingeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `AngularVelocity` property of `HingeConstraint`.
@external(javascript, "roblox:get", "AngularVelocity")
pub fn angular_velocity(self: Instance(Constraint(HingeConstraint))) -> Float

/// Sets the `AngularVelocity` property of `HingeConstraint`.
@external(javascript, "roblox:set", "AngularVelocity")
pub fn set_angular_velocity(
  self: Instance(Constraint(HingeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `CurrentAngle` property of `HingeConstraint`.
@external(javascript, "roblox:get", "CurrentAngle")
pub fn current_angle(self: Instance(Constraint(HingeConstraint))) -> Float

/// Reads the `LimitsEnabled` property of `HingeConstraint`.
@external(javascript, "roblox:get", "LimitsEnabled")
pub fn limits_enabled(self: Instance(Constraint(HingeConstraint))) -> Bool

/// Sets the `LimitsEnabled` property of `HingeConstraint`.
@external(javascript, "roblox:set", "LimitsEnabled")
pub fn set_limits_enabled(
  self: Instance(Constraint(HingeConstraint)),
  value value: Bool,
) -> Nil

/// Reads the `LowerAngle` property of `HingeConstraint`.
@external(javascript, "roblox:get", "LowerAngle")
pub fn lower_angle(self: Instance(Constraint(HingeConstraint))) -> Float

/// Sets the `LowerAngle` property of `HingeConstraint`.
@external(javascript, "roblox:set", "LowerAngle")
pub fn set_lower_angle(
  self: Instance(Constraint(HingeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `MotorMaxAcceleration` property of `HingeConstraint`.
@external(javascript, "roblox:get", "MotorMaxAcceleration")
pub fn motor_max_acceleration(
  self: Instance(Constraint(HingeConstraint)),
) -> Float

/// Sets the `MotorMaxAcceleration` property of `HingeConstraint`.
@external(javascript, "roblox:set", "MotorMaxAcceleration")
pub fn set_motor_max_acceleration(
  self: Instance(Constraint(HingeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `MotorMaxTorque` property of `HingeConstraint`.
@external(javascript, "roblox:get", "MotorMaxTorque")
pub fn motor_max_torque(self: Instance(Constraint(HingeConstraint))) -> Float

/// Sets the `MotorMaxTorque` property of `HingeConstraint`.
@external(javascript, "roblox:set", "MotorMaxTorque")
pub fn set_motor_max_torque(
  self: Instance(Constraint(HingeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Radius` property of `HingeConstraint`.
@external(javascript, "roblox:get", "Radius")
pub fn radius(self: Instance(Constraint(HingeConstraint))) -> Float

/// Sets the `Radius` property of `HingeConstraint`.
@external(javascript, "roblox:set", "Radius")
pub fn set_radius(
  self: Instance(Constraint(HingeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Restitution` property of `HingeConstraint`.
@external(javascript, "roblox:get", "Restitution")
pub fn restitution(self: Instance(Constraint(HingeConstraint))) -> Float

/// Sets the `Restitution` property of `HingeConstraint`.
@external(javascript, "roblox:set", "Restitution")
pub fn set_restitution(
  self: Instance(Constraint(HingeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `ServoMaxTorque` property of `HingeConstraint`.
@external(javascript, "roblox:get", "ServoMaxTorque")
pub fn servo_max_torque(self: Instance(Constraint(HingeConstraint))) -> Float

/// Sets the `ServoMaxTorque` property of `HingeConstraint`.
@external(javascript, "roblox:set", "ServoMaxTorque")
pub fn set_servo_max_torque(
  self: Instance(Constraint(HingeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `TargetAngle` property of `HingeConstraint`.
@external(javascript, "roblox:get", "TargetAngle")
pub fn target_angle(self: Instance(Constraint(HingeConstraint))) -> Float

/// Sets the `TargetAngle` property of `HingeConstraint`.
@external(javascript, "roblox:set", "TargetAngle")
pub fn set_target_angle(
  self: Instance(Constraint(HingeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `UpperAngle` property of `HingeConstraint`.
@external(javascript, "roblox:get", "UpperAngle")
pub fn upper_angle(self: Instance(Constraint(HingeConstraint))) -> Float

/// Sets the `UpperAngle` property of `HingeConstraint`.
@external(javascript, "roblox:set", "UpperAngle")
pub fn set_upper_angle(
  self: Instance(Constraint(HingeConstraint)),
  value value: Float,
) -> Nil
