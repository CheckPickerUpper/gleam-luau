import roblox/enums/actuator_type
import roblox/types.{
  type ClassToken, type Constraint, type CylindricalConstraint, type Instance,
  type SlidingBallConstraint, type Vector3,
}

/// Class token for narrowing values to `CylindricalConstraint`.
pub fn class() -> ClassToken(
  Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) {
  types.class_token("CylindricalConstraint")
}

/// Creates a new `CylindricalConstraint` instance.
@external(javascript, "roblox:new", "CylindricalConstraint")
pub fn new() -> Instance(
  Constraint(SlidingBallConstraint(CylindricalConstraint)),
)

/// Reads the `AngularActuatorType` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "AngularActuatorType")
pub fn angular_actuator_type(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> actuator_type.ActuatorType

/// Sets the `AngularActuatorType` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "AngularActuatorType")
pub fn set_angular_actuator_type(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: actuator_type.ActuatorType,
) -> Nil

/// Reads the `AngularLimitsEnabled` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "AngularLimitsEnabled")
pub fn angular_limits_enabled(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Bool

/// Sets the `AngularLimitsEnabled` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "AngularLimitsEnabled")
pub fn set_angular_limits_enabled(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: Bool,
) -> Nil

/// Reads the `AngularResponsiveness` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "AngularResponsiveness")
pub fn angular_responsiveness(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Float

/// Sets the `AngularResponsiveness` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "AngularResponsiveness")
pub fn set_angular_responsiveness(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: Float,
) -> Nil

/// Reads the `AngularRestitution` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "AngularRestitution")
pub fn angular_restitution(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Float

/// Sets the `AngularRestitution` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "AngularRestitution")
pub fn set_angular_restitution(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: Float,
) -> Nil

/// Reads the `AngularSpeed` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "AngularSpeed")
pub fn angular_speed(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Float

/// Sets the `AngularSpeed` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "AngularSpeed")
pub fn set_angular_speed(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: Float,
) -> Nil

/// Reads the `AngularVelocity` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "AngularVelocity")
pub fn angular_velocity(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Float

/// Sets the `AngularVelocity` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "AngularVelocity")
pub fn set_angular_velocity(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: Float,
) -> Nil

/// Reads the `CurrentAngle` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "CurrentAngle")
pub fn current_angle(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Float

/// Reads the `InclinationAngle` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "InclinationAngle")
pub fn inclination_angle(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Float

/// Sets the `InclinationAngle` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "InclinationAngle")
pub fn set_inclination_angle(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: Float,
) -> Nil

/// Reads the `LowerAngle` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "LowerAngle")
pub fn lower_angle(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Float

/// Sets the `LowerAngle` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "LowerAngle")
pub fn set_lower_angle(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: Float,
) -> Nil

/// Reads the `MotorMaxAngularAcceleration` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "MotorMaxAngularAcceleration")
pub fn motor_max_angular_acceleration(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Float

/// Sets the `MotorMaxAngularAcceleration` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "MotorMaxAngularAcceleration")
pub fn set_motor_max_angular_acceleration(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: Float,
) -> Nil

/// Reads the `MotorMaxTorque` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "MotorMaxTorque")
pub fn motor_max_torque(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Float

/// Sets the `MotorMaxTorque` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "MotorMaxTorque")
pub fn set_motor_max_torque(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: Float,
) -> Nil

/// Reads the `RotationAxisVisible` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "RotationAxisVisible")
pub fn rotation_axis_visible(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Bool

/// Sets the `RotationAxisVisible` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "RotationAxisVisible")
pub fn set_rotation_axis_visible(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: Bool,
) -> Nil

/// Reads the `ServoMaxTorque` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "ServoMaxTorque")
pub fn servo_max_torque(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Float

/// Sets the `ServoMaxTorque` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "ServoMaxTorque")
pub fn set_servo_max_torque(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: Float,
) -> Nil

/// Reads the `TargetAngle` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "TargetAngle")
pub fn target_angle(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Float

/// Sets the `TargetAngle` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "TargetAngle")
pub fn set_target_angle(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: Float,
) -> Nil

/// Reads the `UpperAngle` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "UpperAngle")
pub fn upper_angle(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Float

/// Sets the `UpperAngle` property of `CylindricalConstraint`.
@external(javascript, "roblox:set", "UpperAngle")
pub fn set_upper_angle(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
  value value: Float,
) -> Nil

/// Reads the `WorldRotationAxis` property of `CylindricalConstraint`.
@external(javascript, "roblox:get", "WorldRotationAxis")
pub fn world_rotation_axis(
  self: Instance(Constraint(SlidingBallConstraint(CylindricalConstraint))),
) -> Vector3
