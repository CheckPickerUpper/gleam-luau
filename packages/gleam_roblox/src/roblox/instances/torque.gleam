import roblox/enums/actuator_relative_to
import roblox/types.{
  type ClassToken, type Constraint, type Instance, type Torque, type Vector3,
}

/// Class token for narrowing values to `Torque`.
pub fn class() -> ClassToken(Instance(Constraint(Torque))) {
  types.class_token("Torque")
}

/// Creates a new `Torque` instance.
@external(javascript, "roblox:new", "Torque")
pub fn new() -> Instance(Constraint(Torque))

/// Reads the `RelativeTo` property of `Torque`.
@external(javascript, "roblox:get", "RelativeTo")
pub fn relative_to(
  self: Instance(Constraint(Torque)),
) -> actuator_relative_to.ActuatorRelativeTo

/// Sets the `RelativeTo` property of `Torque`.
@external(javascript, "roblox:set", "RelativeTo")
pub fn set_relative_to(
  self: Instance(Constraint(Torque)),
  value value: actuator_relative_to.ActuatorRelativeTo,
) -> Nil

/// Reads the `Torque` property of `Torque`.
@external(javascript, "roblox:get", "Torque")
pub fn torque(self: Instance(Constraint(Torque))) -> Vector3

/// Sets the `Torque` property of `Torque`.
@external(javascript, "roblox:set", "Torque")
pub fn set_torque(
  self: Instance(Constraint(Torque)),
  value value: Vector3,
) -> Nil
