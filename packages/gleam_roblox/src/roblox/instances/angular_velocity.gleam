import roblox/enums/actuator_relative_to
import roblox/types.{
  type AngularVelocity, type ClassToken, type Constraint, type Instance,
  type Vector3,
}

/// Class token for narrowing values to `AngularVelocity`.
pub fn class() -> ClassToken(Instance(Constraint(AngularVelocity))) {
  types.class_token("AngularVelocity")
}

/// Creates a new `AngularVelocity` instance.
@external(javascript, "roblox:new", "AngularVelocity")
pub fn new() -> Instance(Constraint(AngularVelocity))

/// Reads the `AngularVelocity` property of `AngularVelocity`.
@external(javascript, "roblox:get", "AngularVelocity")
pub fn angular_velocity(self: Instance(Constraint(AngularVelocity))) -> Vector3

/// Sets the `AngularVelocity` property of `AngularVelocity`.
@external(javascript, "roblox:set", "AngularVelocity")
pub fn set_angular_velocity(
  self: Instance(Constraint(AngularVelocity)),
  value value: Vector3,
) -> Nil

/// Reads the `MaxTorque` property of `AngularVelocity`.
@external(javascript, "roblox:get", "MaxTorque")
pub fn max_torque(self: Instance(Constraint(AngularVelocity))) -> Float

/// Sets the `MaxTorque` property of `AngularVelocity`.
@external(javascript, "roblox:set", "MaxTorque")
pub fn set_max_torque(
  self: Instance(Constraint(AngularVelocity)),
  value value: Float,
) -> Nil

/// Reads the `ReactionTorqueEnabled` property of `AngularVelocity`.
@external(javascript, "roblox:get", "ReactionTorqueEnabled")
pub fn reaction_torque_enabled(
  self: Instance(Constraint(AngularVelocity)),
) -> Bool

/// Sets the `ReactionTorqueEnabled` property of `AngularVelocity`.
@external(javascript, "roblox:set", "ReactionTorqueEnabled")
pub fn set_reaction_torque_enabled(
  self: Instance(Constraint(AngularVelocity)),
  value value: Bool,
) -> Nil

/// Reads the `RelativeTo` property of `AngularVelocity`.
@external(javascript, "roblox:get", "RelativeTo")
pub fn relative_to(
  self: Instance(Constraint(AngularVelocity)),
) -> actuator_relative_to.ActuatorRelativeTo

/// Sets the `RelativeTo` property of `AngularVelocity`.
@external(javascript, "roblox:set", "RelativeTo")
pub fn set_relative_to(
  self: Instance(Constraint(AngularVelocity)),
  value value: actuator_relative_to.ActuatorRelativeTo,
) -> Nil
