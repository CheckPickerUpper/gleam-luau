import roblox/types.{
  type ClassToken, type Constraint, type Instance, type UniversalConstraint,
}

/// Class token for narrowing values to `UniversalConstraint`.
pub fn class() -> ClassToken(Instance(Constraint(UniversalConstraint))) {
  types.class_token("UniversalConstraint")
}

/// Creates a new `UniversalConstraint` instance.
@external(javascript, "roblox:new", "UniversalConstraint")
pub fn new() -> Instance(Constraint(UniversalConstraint))

/// Reads the `LimitsEnabled` property of `UniversalConstraint`.
@external(javascript, "roblox:get", "LimitsEnabled")
pub fn limits_enabled(self: Instance(Constraint(UniversalConstraint))) -> Bool

/// Sets the `LimitsEnabled` property of `UniversalConstraint`.
@external(javascript, "roblox:set", "LimitsEnabled")
pub fn set_limits_enabled(
  self: Instance(Constraint(UniversalConstraint)),
  value value: Bool,
) -> Nil

/// Reads the `MaxAngle` property of `UniversalConstraint`.
@external(javascript, "roblox:get", "MaxAngle")
pub fn max_angle(self: Instance(Constraint(UniversalConstraint))) -> Float

/// Sets the `MaxAngle` property of `UniversalConstraint`.
@external(javascript, "roblox:set", "MaxAngle")
pub fn set_max_angle(
  self: Instance(Constraint(UniversalConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Radius` property of `UniversalConstraint`.
@external(javascript, "roblox:get", "Radius")
pub fn radius(self: Instance(Constraint(UniversalConstraint))) -> Float

/// Sets the `Radius` property of `UniversalConstraint`.
@external(javascript, "roblox:set", "Radius")
pub fn set_radius(
  self: Instance(Constraint(UniversalConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Restitution` property of `UniversalConstraint`.
@external(javascript, "roblox:get", "Restitution")
pub fn restitution(self: Instance(Constraint(UniversalConstraint))) -> Float

/// Sets the `Restitution` property of `UniversalConstraint`.
@external(javascript, "roblox:set", "Restitution")
pub fn set_restitution(
  self: Instance(Constraint(UniversalConstraint)),
  value value: Float,
) -> Nil
