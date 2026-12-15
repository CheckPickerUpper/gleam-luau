import roblox/enums/actuator_relative_to
import roblox/types.{
  type ClassToken, type Constraint, type Instance, type Vector3,
  type VectorForce,
}

/// Class token for narrowing values to `VectorForce`.
pub fn class() -> ClassToken(Instance(Constraint(VectorForce))) {
  types.class_token("VectorForce")
}

/// Creates a new `VectorForce` instance.
@external(javascript, "roblox:new", "VectorForce")
pub fn new() -> Instance(Constraint(VectorForce))

/// Reads the `ApplyAtCenterOfMass` property of `VectorForce`.
@external(javascript, "roblox:get", "ApplyAtCenterOfMass")
pub fn apply_at_center_of_mass(self: Instance(Constraint(VectorForce))) -> Bool

/// Sets the `ApplyAtCenterOfMass` property of `VectorForce`.
@external(javascript, "roblox:set", "ApplyAtCenterOfMass")
pub fn set_apply_at_center_of_mass(
  self: Instance(Constraint(VectorForce)),
  value value: Bool,
) -> Nil

/// Reads the `Force` property of `VectorForce`.
@external(javascript, "roblox:get", "Force")
pub fn force(self: Instance(Constraint(VectorForce))) -> Vector3

/// Sets the `Force` property of `VectorForce`.
@external(javascript, "roblox:set", "Force")
pub fn set_force(
  self: Instance(Constraint(VectorForce)),
  value value: Vector3,
) -> Nil

/// Reads the `RelativeTo` property of `VectorForce`.
@external(javascript, "roblox:get", "RelativeTo")
pub fn relative_to(
  self: Instance(Constraint(VectorForce)),
) -> actuator_relative_to.ActuatorRelativeTo

/// Sets the `RelativeTo` property of `VectorForce`.
@external(javascript, "roblox:set", "RelativeTo")
pub fn set_relative_to(
  self: Instance(Constraint(VectorForce)),
  value value: actuator_relative_to.ActuatorRelativeTo,
) -> Nil
