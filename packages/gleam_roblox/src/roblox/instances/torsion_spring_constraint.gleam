import roblox/types.{
  type ClassToken, type Constraint, type Instance, type TorsionSpringConstraint,
}

/// Class token for narrowing values to `TorsionSpringConstraint`.
pub fn class() -> ClassToken(Instance(Constraint(TorsionSpringConstraint))) {
  types.class_token("TorsionSpringConstraint")
}

/// Creates a new `TorsionSpringConstraint` instance.
@external(javascript, "roblox:new", "TorsionSpringConstraint")
pub fn new() -> Instance(Constraint(TorsionSpringConstraint))

/// Reads the `Coils` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:get", "Coils")
pub fn coils(self: Instance(Constraint(TorsionSpringConstraint))) -> Float

/// Sets the `Coils` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:set", "Coils")
pub fn set_coils(
  self: Instance(Constraint(TorsionSpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `CurrentAngle` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:get", "CurrentAngle")
pub fn current_angle(
  self: Instance(Constraint(TorsionSpringConstraint)),
) -> Float

/// Reads the `Damping` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:get", "Damping")
pub fn damping(self: Instance(Constraint(TorsionSpringConstraint))) -> Float

/// Sets the `Damping` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:set", "Damping")
pub fn set_damping(
  self: Instance(Constraint(TorsionSpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `LimitsEnabled` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:get", "LimitsEnabled")
pub fn limits_enabled(
  self: Instance(Constraint(TorsionSpringConstraint)),
) -> Bool

/// Sets the `LimitsEnabled` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:set", "LimitsEnabled")
pub fn set_limits_enabled(
  self: Instance(Constraint(TorsionSpringConstraint)),
  value value: Bool,
) -> Nil

/// Reads the `MaxAngle` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:get", "MaxAngle")
pub fn max_angle(self: Instance(Constraint(TorsionSpringConstraint))) -> Float

/// Sets the `MaxAngle` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:set", "MaxAngle")
pub fn set_max_angle(
  self: Instance(Constraint(TorsionSpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `MaxTorque` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:get", "MaxTorque")
pub fn max_torque(self: Instance(Constraint(TorsionSpringConstraint))) -> Float

/// Sets the `MaxTorque` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:set", "MaxTorque")
pub fn set_max_torque(
  self: Instance(Constraint(TorsionSpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Radius` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:get", "Radius")
pub fn radius(self: Instance(Constraint(TorsionSpringConstraint))) -> Float

/// Sets the `Radius` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:set", "Radius")
pub fn set_radius(
  self: Instance(Constraint(TorsionSpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Restitution` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:get", "Restitution")
pub fn restitution(self: Instance(Constraint(TorsionSpringConstraint))) -> Float

/// Sets the `Restitution` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:set", "Restitution")
pub fn set_restitution(
  self: Instance(Constraint(TorsionSpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Stiffness` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:get", "Stiffness")
pub fn stiffness(self: Instance(Constraint(TorsionSpringConstraint))) -> Float

/// Sets the `Stiffness` property of `TorsionSpringConstraint`.
@external(javascript, "roblox:set", "Stiffness")
pub fn set_stiffness(
  self: Instance(Constraint(TorsionSpringConstraint)),
  value value: Float,
) -> Nil
