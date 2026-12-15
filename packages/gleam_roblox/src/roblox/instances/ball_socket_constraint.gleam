import roblox/types.{
  type BallSocketConstraint, type ClassToken, type Constraint, type Instance,
}

/// Class token for narrowing values to `BallSocketConstraint`.
pub fn class() -> ClassToken(Instance(Constraint(BallSocketConstraint))) {
  types.class_token("BallSocketConstraint")
}

/// Creates a new `BallSocketConstraint` instance.
@external(javascript, "roblox:new", "BallSocketConstraint")
pub fn new() -> Instance(Constraint(BallSocketConstraint))

/// Reads the `LimitsEnabled` property of `BallSocketConstraint`.
@external(javascript, "roblox:get", "LimitsEnabled")
pub fn limits_enabled(self: Instance(Constraint(BallSocketConstraint))) -> Bool

/// Sets the `LimitsEnabled` property of `BallSocketConstraint`.
@external(javascript, "roblox:set", "LimitsEnabled")
pub fn set_limits_enabled(
  self: Instance(Constraint(BallSocketConstraint)),
  value value: Bool,
) -> Nil

/// Reads the `MaxFrictionTorque` property of `BallSocketConstraint`.
@external(javascript, "roblox:get", "MaxFrictionTorque")
pub fn max_friction_torque(
  self: Instance(Constraint(BallSocketConstraint)),
) -> Float

/// Sets the `MaxFrictionTorque` property of `BallSocketConstraint`.
@external(javascript, "roblox:set", "MaxFrictionTorque")
pub fn set_max_friction_torque(
  self: Instance(Constraint(BallSocketConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Radius` property of `BallSocketConstraint`.
@external(javascript, "roblox:get", "Radius")
pub fn radius(self: Instance(Constraint(BallSocketConstraint))) -> Float

/// Sets the `Radius` property of `BallSocketConstraint`.
@external(javascript, "roblox:set", "Radius")
pub fn set_radius(
  self: Instance(Constraint(BallSocketConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Restitution` property of `BallSocketConstraint`.
@external(javascript, "roblox:get", "Restitution")
pub fn restitution(self: Instance(Constraint(BallSocketConstraint))) -> Float

/// Sets the `Restitution` property of `BallSocketConstraint`.
@external(javascript, "roblox:set", "Restitution")
pub fn set_restitution(
  self: Instance(Constraint(BallSocketConstraint)),
  value value: Float,
) -> Nil

/// Reads the `TwistLimitsEnabled` property of `BallSocketConstraint`.
@external(javascript, "roblox:get", "TwistLimitsEnabled")
pub fn twist_limits_enabled(
  self: Instance(Constraint(BallSocketConstraint)),
) -> Bool

/// Sets the `TwistLimitsEnabled` property of `BallSocketConstraint`.
@external(javascript, "roblox:set", "TwistLimitsEnabled")
pub fn set_twist_limits_enabled(
  self: Instance(Constraint(BallSocketConstraint)),
  value value: Bool,
) -> Nil

/// Reads the `TwistLowerAngle` property of `BallSocketConstraint`.
@external(javascript, "roblox:get", "TwistLowerAngle")
pub fn twist_lower_angle(
  self: Instance(Constraint(BallSocketConstraint)),
) -> Float

/// Sets the `TwistLowerAngle` property of `BallSocketConstraint`.
@external(javascript, "roblox:set", "TwistLowerAngle")
pub fn set_twist_lower_angle(
  self: Instance(Constraint(BallSocketConstraint)),
  value value: Float,
) -> Nil

/// Reads the `TwistUpperAngle` property of `BallSocketConstraint`.
@external(javascript, "roblox:get", "TwistUpperAngle")
pub fn twist_upper_angle(
  self: Instance(Constraint(BallSocketConstraint)),
) -> Float

/// Sets the `TwistUpperAngle` property of `BallSocketConstraint`.
@external(javascript, "roblox:set", "TwistUpperAngle")
pub fn set_twist_upper_angle(
  self: Instance(Constraint(BallSocketConstraint)),
  value value: Float,
) -> Nil

/// Reads the `UpperAngle` property of `BallSocketConstraint`.
@external(javascript, "roblox:get", "UpperAngle")
pub fn upper_angle(self: Instance(Constraint(BallSocketConstraint))) -> Float

/// Sets the `UpperAngle` property of `BallSocketConstraint`.
@external(javascript, "roblox:set", "UpperAngle")
pub fn set_upper_angle(
  self: Instance(Constraint(BallSocketConstraint)),
  value value: Float,
) -> Nil
