import roblox/types.{
  type ClassToken, type Constraint, type Instance, type RodConstraint,
}

/// Class token for narrowing values to `RodConstraint`.
pub fn class() -> ClassToken(Instance(Constraint(RodConstraint))) {
  types.class_token("RodConstraint")
}

/// Creates a new `RodConstraint` instance.
@external(javascript, "roblox:new", "RodConstraint")
pub fn new() -> Instance(Constraint(RodConstraint))

/// Reads the `CurrentDistance` property of `RodConstraint`.
@external(javascript, "roblox:get", "CurrentDistance")
pub fn current_distance(self: Instance(Constraint(RodConstraint))) -> Float

/// Reads the `Length` property of `RodConstraint`.
@external(javascript, "roblox:get", "Length")
pub fn length(self: Instance(Constraint(RodConstraint))) -> Float

/// Sets the `Length` property of `RodConstraint`.
@external(javascript, "roblox:set", "Length")
pub fn set_length(
  self: Instance(Constraint(RodConstraint)),
  value value: Float,
) -> Nil

/// Reads the `LimitAngle0` property of `RodConstraint`.
@external(javascript, "roblox:get", "LimitAngle0")
pub fn limit_angle0(self: Instance(Constraint(RodConstraint))) -> Float

/// Sets the `LimitAngle0` property of `RodConstraint`.
@external(javascript, "roblox:set", "LimitAngle0")
pub fn set_limit_angle0(
  self: Instance(Constraint(RodConstraint)),
  value value: Float,
) -> Nil

/// Reads the `LimitAngle1` property of `RodConstraint`.
@external(javascript, "roblox:get", "LimitAngle1")
pub fn limit_angle1(self: Instance(Constraint(RodConstraint))) -> Float

/// Sets the `LimitAngle1` property of `RodConstraint`.
@external(javascript, "roblox:set", "LimitAngle1")
pub fn set_limit_angle1(
  self: Instance(Constraint(RodConstraint)),
  value value: Float,
) -> Nil

/// Reads the `LimitsEnabled` property of `RodConstraint`.
@external(javascript, "roblox:get", "LimitsEnabled")
pub fn limits_enabled(self: Instance(Constraint(RodConstraint))) -> Bool

/// Sets the `LimitsEnabled` property of `RodConstraint`.
@external(javascript, "roblox:set", "LimitsEnabled")
pub fn set_limits_enabled(
  self: Instance(Constraint(RodConstraint)),
  value value: Bool,
) -> Nil

/// Reads the `Thickness` property of `RodConstraint`.
@external(javascript, "roblox:get", "Thickness")
pub fn thickness(self: Instance(Constraint(RodConstraint))) -> Float

/// Sets the `Thickness` property of `RodConstraint`.
@external(javascript, "roblox:set", "Thickness")
pub fn set_thickness(
  self: Instance(Constraint(RodConstraint)),
  value value: Float,
) -> Nil
