import roblox/types.{
  type ClassToken, type Constraint, type Instance, type SpringConstraint,
}

/// Class token for narrowing values to `SpringConstraint`.
pub fn class() -> ClassToken(Instance(Constraint(SpringConstraint))) {
  types.class_token("SpringConstraint")
}

/// Creates a new `SpringConstraint` instance.
@external(javascript, "roblox:new", "SpringConstraint")
pub fn new() -> Instance(Constraint(SpringConstraint))

/// Reads the `Coils` property of `SpringConstraint`.
@external(javascript, "roblox:get", "Coils")
pub fn coils(self: Instance(Constraint(SpringConstraint))) -> Float

/// Sets the `Coils` property of `SpringConstraint`.
@external(javascript, "roblox:set", "Coils")
pub fn set_coils(
  self: Instance(Constraint(SpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `CurrentLength` property of `SpringConstraint`.
@external(javascript, "roblox:get", "CurrentLength")
pub fn current_length(self: Instance(Constraint(SpringConstraint))) -> Float

/// Reads the `Damping` property of `SpringConstraint`.
@external(javascript, "roblox:get", "Damping")
pub fn damping(self: Instance(Constraint(SpringConstraint))) -> Float

/// Sets the `Damping` property of `SpringConstraint`.
@external(javascript, "roblox:set", "Damping")
pub fn set_damping(
  self: Instance(Constraint(SpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `FreeLength` property of `SpringConstraint`.
@external(javascript, "roblox:get", "FreeLength")
pub fn free_length(self: Instance(Constraint(SpringConstraint))) -> Float

/// Sets the `FreeLength` property of `SpringConstraint`.
@external(javascript, "roblox:set", "FreeLength")
pub fn set_free_length(
  self: Instance(Constraint(SpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `LimitsEnabled` property of `SpringConstraint`.
@external(javascript, "roblox:get", "LimitsEnabled")
pub fn limits_enabled(self: Instance(Constraint(SpringConstraint))) -> Bool

/// Sets the `LimitsEnabled` property of `SpringConstraint`.
@external(javascript, "roblox:set", "LimitsEnabled")
pub fn set_limits_enabled(
  self: Instance(Constraint(SpringConstraint)),
  value value: Bool,
) -> Nil

/// Reads the `MaxForce` property of `SpringConstraint`.
@external(javascript, "roblox:get", "MaxForce")
pub fn max_force(self: Instance(Constraint(SpringConstraint))) -> Float

/// Sets the `MaxForce` property of `SpringConstraint`.
@external(javascript, "roblox:set", "MaxForce")
pub fn set_max_force(
  self: Instance(Constraint(SpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `MaxLength` property of `SpringConstraint`.
@external(javascript, "roblox:get", "MaxLength")
pub fn max_length(self: Instance(Constraint(SpringConstraint))) -> Float

/// Sets the `MaxLength` property of `SpringConstraint`.
@external(javascript, "roblox:set", "MaxLength")
pub fn set_max_length(
  self: Instance(Constraint(SpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `MinLength` property of `SpringConstraint`.
@external(javascript, "roblox:get", "MinLength")
pub fn min_length(self: Instance(Constraint(SpringConstraint))) -> Float

/// Sets the `MinLength` property of `SpringConstraint`.
@external(javascript, "roblox:set", "MinLength")
pub fn set_min_length(
  self: Instance(Constraint(SpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Radius` property of `SpringConstraint`.
@external(javascript, "roblox:get", "Radius")
pub fn radius(self: Instance(Constraint(SpringConstraint))) -> Float

/// Sets the `Radius` property of `SpringConstraint`.
@external(javascript, "roblox:set", "Radius")
pub fn set_radius(
  self: Instance(Constraint(SpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Stiffness` property of `SpringConstraint`.
@external(javascript, "roblox:get", "Stiffness")
pub fn stiffness(self: Instance(Constraint(SpringConstraint))) -> Float

/// Sets the `Stiffness` property of `SpringConstraint`.
@external(javascript, "roblox:set", "Stiffness")
pub fn set_stiffness(
  self: Instance(Constraint(SpringConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Thickness` property of `SpringConstraint`.
@external(javascript, "roblox:get", "Thickness")
pub fn thickness(self: Instance(Constraint(SpringConstraint))) -> Float

/// Sets the `Thickness` property of `SpringConstraint`.
@external(javascript, "roblox:set", "Thickness")
pub fn set_thickness(
  self: Instance(Constraint(SpringConstraint)),
  value value: Float,
) -> Nil
