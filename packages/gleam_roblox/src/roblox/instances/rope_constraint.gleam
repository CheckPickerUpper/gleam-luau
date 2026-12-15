import roblox/types.{
  type ClassToken, type Constraint, type Instance, type RopeConstraint,
}

/// Class token for narrowing values to `RopeConstraint`.
pub fn class() -> ClassToken(Instance(Constraint(RopeConstraint))) {
  types.class_token("RopeConstraint")
}

/// Creates a new `RopeConstraint` instance.
@external(javascript, "roblox:new", "RopeConstraint")
pub fn new() -> Instance(Constraint(RopeConstraint))

/// Reads the `CurrentDistance` property of `RopeConstraint`.
@external(javascript, "roblox:get", "CurrentDistance")
pub fn current_distance(self: Instance(Constraint(RopeConstraint))) -> Float

/// Reads the `Length` property of `RopeConstraint`.
@external(javascript, "roblox:get", "Length")
pub fn length(self: Instance(Constraint(RopeConstraint))) -> Float

/// Sets the `Length` property of `RopeConstraint`.
@external(javascript, "roblox:set", "Length")
pub fn set_length(
  self: Instance(Constraint(RopeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Restitution` property of `RopeConstraint`.
@external(javascript, "roblox:get", "Restitution")
pub fn restitution(self: Instance(Constraint(RopeConstraint))) -> Float

/// Sets the `Restitution` property of `RopeConstraint`.
@external(javascript, "roblox:set", "Restitution")
pub fn set_restitution(
  self: Instance(Constraint(RopeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Thickness` property of `RopeConstraint`.
@external(javascript, "roblox:get", "Thickness")
pub fn thickness(self: Instance(Constraint(RopeConstraint))) -> Float

/// Sets the `Thickness` property of `RopeConstraint`.
@external(javascript, "roblox:set", "Thickness")
pub fn set_thickness(
  self: Instance(Constraint(RopeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `WinchEnabled` property of `RopeConstraint`.
@external(javascript, "roblox:get", "WinchEnabled")
pub fn winch_enabled(self: Instance(Constraint(RopeConstraint))) -> Bool

/// Sets the `WinchEnabled` property of `RopeConstraint`.
@external(javascript, "roblox:set", "WinchEnabled")
pub fn set_winch_enabled(
  self: Instance(Constraint(RopeConstraint)),
  value value: Bool,
) -> Nil

/// Reads the `WinchForce` property of `RopeConstraint`.
@external(javascript, "roblox:get", "WinchForce")
pub fn winch_force(self: Instance(Constraint(RopeConstraint))) -> Float

/// Sets the `WinchForce` property of `RopeConstraint`.
@external(javascript, "roblox:set", "WinchForce")
pub fn set_winch_force(
  self: Instance(Constraint(RopeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `WinchResponsiveness` property of `RopeConstraint`.
@external(javascript, "roblox:get", "WinchResponsiveness")
pub fn winch_responsiveness(self: Instance(Constraint(RopeConstraint))) -> Float

/// Sets the `WinchResponsiveness` property of `RopeConstraint`.
@external(javascript, "roblox:set", "WinchResponsiveness")
pub fn set_winch_responsiveness(
  self: Instance(Constraint(RopeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `WinchSpeed` property of `RopeConstraint`.
@external(javascript, "roblox:get", "WinchSpeed")
pub fn winch_speed(self: Instance(Constraint(RopeConstraint))) -> Float

/// Sets the `WinchSpeed` property of `RopeConstraint`.
@external(javascript, "roblox:set", "WinchSpeed")
pub fn set_winch_speed(
  self: Instance(Constraint(RopeConstraint)),
  value value: Float,
) -> Nil

/// Reads the `WinchTarget` property of `RopeConstraint`.
@external(javascript, "roblox:get", "WinchTarget")
pub fn winch_target(self: Instance(Constraint(RopeConstraint))) -> Float

/// Sets the `WinchTarget` property of `RopeConstraint`.
@external(javascript, "roblox:set", "WinchTarget")
pub fn set_winch_target(
  self: Instance(Constraint(RopeConstraint)),
  value value: Float,
) -> Nil
