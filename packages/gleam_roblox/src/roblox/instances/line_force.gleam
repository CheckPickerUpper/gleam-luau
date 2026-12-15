import roblox/types.{
  type ClassToken, type Constraint, type Instance, type LineForce,
}

/// Class token for narrowing values to `LineForce`.
pub fn class() -> ClassToken(Instance(Constraint(LineForce))) {
  types.class_token("LineForce")
}

/// Creates a new `LineForce` instance.
@external(javascript, "roblox:new", "LineForce")
pub fn new() -> Instance(Constraint(LineForce))

/// Reads the `ApplyAtCenterOfMass` property of `LineForce`.
@external(javascript, "roblox:get", "ApplyAtCenterOfMass")
pub fn apply_at_center_of_mass(self: Instance(Constraint(LineForce))) -> Bool

/// Sets the `ApplyAtCenterOfMass` property of `LineForce`.
@external(javascript, "roblox:set", "ApplyAtCenterOfMass")
pub fn set_apply_at_center_of_mass(
  self: Instance(Constraint(LineForce)),
  value value: Bool,
) -> Nil

/// Reads the `InverseSquareLaw` property of `LineForce`.
@external(javascript, "roblox:get", "InverseSquareLaw")
pub fn inverse_square_law(self: Instance(Constraint(LineForce))) -> Bool

/// Sets the `InverseSquareLaw` property of `LineForce`.
@external(javascript, "roblox:set", "InverseSquareLaw")
pub fn set_inverse_square_law(
  self: Instance(Constraint(LineForce)),
  value value: Bool,
) -> Nil

/// Reads the `Magnitude` property of `LineForce`.
@external(javascript, "roblox:get", "Magnitude")
pub fn magnitude(self: Instance(Constraint(LineForce))) -> Float

/// Sets the `Magnitude` property of `LineForce`.
@external(javascript, "roblox:set", "Magnitude")
pub fn set_magnitude(
  self: Instance(Constraint(LineForce)),
  value value: Float,
) -> Nil

/// Reads the `MaxForce` property of `LineForce`.
@external(javascript, "roblox:get", "MaxForce")
pub fn max_force(self: Instance(Constraint(LineForce))) -> Float

/// Sets the `MaxForce` property of `LineForce`.
@external(javascript, "roblox:set", "MaxForce")
pub fn set_max_force(
  self: Instance(Constraint(LineForce)),
  value value: Float,
) -> Nil

/// Reads the `ReactionForceEnabled` property of `LineForce`.
@external(javascript, "roblox:get", "ReactionForceEnabled")
pub fn reaction_force_enabled(self: Instance(Constraint(LineForce))) -> Bool

/// Sets the `ReactionForceEnabled` property of `LineForce`.
@external(javascript, "roblox:set", "ReactionForceEnabled")
pub fn set_reaction_force_enabled(
  self: Instance(Constraint(LineForce)),
  value value: Bool,
) -> Nil
