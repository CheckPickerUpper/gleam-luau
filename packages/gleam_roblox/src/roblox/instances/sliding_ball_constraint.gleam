import roblox/enums/actuator_type
import roblox/types.{
  type ClassToken, type Constraint, type Instance, type SlidingBallConstraint,
  type Unknown,
}

/// Class token for narrowing values to `SlidingBallConstraint`.
pub fn class() -> ClassToken(
  Instance(Constraint(SlidingBallConstraint(Unknown))),
) {
  types.class_token("SlidingBallConstraint")
}

/// Reads the `ActuatorType` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "ActuatorType")
pub fn actuator_type(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
) -> actuator_type.ActuatorType

/// Sets the `ActuatorType` property of `SlidingBallConstraint`.
@external(javascript, "roblox:set", "ActuatorType")
pub fn set_actuator_type(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
  value value: actuator_type.ActuatorType,
) -> Nil

/// Reads the `CurrentPosition` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "CurrentPosition")
pub fn current_position(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
) -> Float

/// Reads the `LimitsEnabled` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "LimitsEnabled")
pub fn limits_enabled(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
) -> Bool

/// Sets the `LimitsEnabled` property of `SlidingBallConstraint`.
@external(javascript, "roblox:set", "LimitsEnabled")
pub fn set_limits_enabled(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
  value value: Bool,
) -> Nil

/// Reads the `LinearResponsiveness` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "LinearResponsiveness")
pub fn linear_responsiveness(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
) -> Float

/// Sets the `LinearResponsiveness` property of `SlidingBallConstraint`.
@external(javascript, "roblox:set", "LinearResponsiveness")
pub fn set_linear_responsiveness(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
  value value: Float,
) -> Nil

/// Reads the `LowerLimit` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "LowerLimit")
pub fn lower_limit(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
) -> Float

/// Sets the `LowerLimit` property of `SlidingBallConstraint`.
@external(javascript, "roblox:set", "LowerLimit")
pub fn set_lower_limit(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
  value value: Float,
) -> Nil

/// Reads the `MotorMaxAcceleration` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "MotorMaxAcceleration")
pub fn motor_max_acceleration(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
) -> Float

/// Sets the `MotorMaxAcceleration` property of `SlidingBallConstraint`.
@external(javascript, "roblox:set", "MotorMaxAcceleration")
pub fn set_motor_max_acceleration(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
  value value: Float,
) -> Nil

/// Reads the `MotorMaxForce` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "MotorMaxForce")
pub fn motor_max_force(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
) -> Float

/// Sets the `MotorMaxForce` property of `SlidingBallConstraint`.
@external(javascript, "roblox:set", "MotorMaxForce")
pub fn set_motor_max_force(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
  value value: Float,
) -> Nil

/// Reads the `Restitution` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "Restitution")
pub fn restitution(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
) -> Float

/// Sets the `Restitution` property of `SlidingBallConstraint`.
@external(javascript, "roblox:set", "Restitution")
pub fn set_restitution(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
  value value: Float,
) -> Nil

/// Reads the `ServoMaxForce` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "ServoMaxForce")
pub fn servo_max_force(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
) -> Float

/// Sets the `ServoMaxForce` property of `SlidingBallConstraint`.
@external(javascript, "roblox:set", "ServoMaxForce")
pub fn set_servo_max_force(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
  value value: Float,
) -> Nil

/// Reads the `Size` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Instance(Constraint(SlidingBallConstraint(sub)))) -> Float

/// Sets the `Size` property of `SlidingBallConstraint`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
  value value: Float,
) -> Nil

/// Reads the `Speed` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "Speed")
pub fn speed(self: Instance(Constraint(SlidingBallConstraint(sub)))) -> Float

/// Sets the `Speed` property of `SlidingBallConstraint`.
@external(javascript, "roblox:set", "Speed")
pub fn set_speed(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
  value value: Float,
) -> Nil

/// Reads the `TargetPosition` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "TargetPosition")
pub fn target_position(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
) -> Float

/// Sets the `TargetPosition` property of `SlidingBallConstraint`.
@external(javascript, "roblox:set", "TargetPosition")
pub fn set_target_position(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
  value value: Float,
) -> Nil

/// Reads the `UpperLimit` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "UpperLimit")
pub fn upper_limit(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
) -> Float

/// Sets the `UpperLimit` property of `SlidingBallConstraint`.
@external(javascript, "roblox:set", "UpperLimit")
pub fn set_upper_limit(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
  value value: Float,
) -> Nil

/// Reads the `Velocity` property of `SlidingBallConstraint`.
@external(javascript, "roblox:get", "Velocity")
pub fn velocity(self: Instance(Constraint(SlidingBallConstraint(sub)))) -> Float

/// Sets the `Velocity` property of `SlidingBallConstraint`.
@external(javascript, "roblox:set", "Velocity")
pub fn set_velocity(
  self: Instance(Constraint(SlidingBallConstraint(sub))),
  value value: Float,
) -> Nil
