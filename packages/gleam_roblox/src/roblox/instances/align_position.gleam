import roblox/enums/actuator_relative_to
import roblox/enums/force_limit_mode
import roblox/enums/position_alignment_mode
import roblox/types.{
  type AlignPosition, type ClassToken, type Constraint, type Instance,
  type Vector3,
}

/// Class token for narrowing values to `AlignPosition`.
pub fn class() -> ClassToken(Instance(Constraint(AlignPosition))) {
  types.class_token("AlignPosition")
}

/// Creates a new `AlignPosition` instance.
@external(javascript, "roblox:new", "AlignPosition")
pub fn new() -> Instance(Constraint(AlignPosition))

/// Reads the `ApplyAtCenterOfMass` property of `AlignPosition`.
@external(javascript, "roblox:get", "ApplyAtCenterOfMass")
pub fn apply_at_center_of_mass(
  self: Instance(Constraint(AlignPosition)),
) -> Bool

/// Sets the `ApplyAtCenterOfMass` property of `AlignPosition`.
@external(javascript, "roblox:set", "ApplyAtCenterOfMass")
pub fn set_apply_at_center_of_mass(
  self: Instance(Constraint(AlignPosition)),
  value value: Bool,
) -> Nil

/// Reads the `ForceLimitMode` property of `AlignPosition`.
@external(javascript, "roblox:get", "ForceLimitMode")
pub fn force_limit_mode(
  self: Instance(Constraint(AlignPosition)),
) -> force_limit_mode.ForceLimitMode

/// Sets the `ForceLimitMode` property of `AlignPosition`.
@external(javascript, "roblox:set", "ForceLimitMode")
pub fn set_force_limit_mode(
  self: Instance(Constraint(AlignPosition)),
  value value: force_limit_mode.ForceLimitMode,
) -> Nil

/// Reads the `ForceRelativeTo` property of `AlignPosition`.
@external(javascript, "roblox:get", "ForceRelativeTo")
pub fn force_relative_to(
  self: Instance(Constraint(AlignPosition)),
) -> actuator_relative_to.ActuatorRelativeTo

/// Sets the `ForceRelativeTo` property of `AlignPosition`.
@external(javascript, "roblox:set", "ForceRelativeTo")
pub fn set_force_relative_to(
  self: Instance(Constraint(AlignPosition)),
  value value: actuator_relative_to.ActuatorRelativeTo,
) -> Nil

/// Reads the `MaxAxesForce` property of `AlignPosition`.
@external(javascript, "roblox:get", "MaxAxesForce")
pub fn max_axes_force(self: Instance(Constraint(AlignPosition))) -> Vector3

/// Sets the `MaxAxesForce` property of `AlignPosition`.
@external(javascript, "roblox:set", "MaxAxesForce")
pub fn set_max_axes_force(
  self: Instance(Constraint(AlignPosition)),
  value value: Vector3,
) -> Nil

/// Reads the `MaxForce` property of `AlignPosition`.
@external(javascript, "roblox:get", "MaxForce")
pub fn max_force(self: Instance(Constraint(AlignPosition))) -> Float

/// Sets the `MaxForce` property of `AlignPosition`.
@external(javascript, "roblox:set", "MaxForce")
pub fn set_max_force(
  self: Instance(Constraint(AlignPosition)),
  value value: Float,
) -> Nil

/// Reads the `MaxVelocity` property of `AlignPosition`.
@external(javascript, "roblox:get", "MaxVelocity")
pub fn max_velocity(self: Instance(Constraint(AlignPosition))) -> Float

/// Sets the `MaxVelocity` property of `AlignPosition`.
@external(javascript, "roblox:set", "MaxVelocity")
pub fn set_max_velocity(
  self: Instance(Constraint(AlignPosition)),
  value value: Float,
) -> Nil

/// Reads the `Mode` property of `AlignPosition`.
@external(javascript, "roblox:get", "Mode")
pub fn mode(
  self: Instance(Constraint(AlignPosition)),
) -> position_alignment_mode.PositionAlignmentMode

/// Sets the `Mode` property of `AlignPosition`.
@external(javascript, "roblox:set", "Mode")
pub fn set_mode(
  self: Instance(Constraint(AlignPosition)),
  value value: position_alignment_mode.PositionAlignmentMode,
) -> Nil

/// Reads the `Position` property of `AlignPosition`.
@external(javascript, "roblox:get", "Position")
pub fn position(self: Instance(Constraint(AlignPosition))) -> Vector3

/// Sets the `Position` property of `AlignPosition`.
@external(javascript, "roblox:set", "Position")
pub fn set_position(
  self: Instance(Constraint(AlignPosition)),
  value value: Vector3,
) -> Nil

/// Reads the `ReactionForceEnabled` property of `AlignPosition`.
@external(javascript, "roblox:get", "ReactionForceEnabled")
pub fn reaction_force_enabled(self: Instance(Constraint(AlignPosition))) -> Bool

/// Sets the `ReactionForceEnabled` property of `AlignPosition`.
@external(javascript, "roblox:set", "ReactionForceEnabled")
pub fn set_reaction_force_enabled(
  self: Instance(Constraint(AlignPosition)),
  value value: Bool,
) -> Nil

/// Reads the `Responsiveness` property of `AlignPosition`.
@external(javascript, "roblox:get", "Responsiveness")
pub fn responsiveness(self: Instance(Constraint(AlignPosition))) -> Float

/// Sets the `Responsiveness` property of `AlignPosition`.
@external(javascript, "roblox:set", "Responsiveness")
pub fn set_responsiveness(
  self: Instance(Constraint(AlignPosition)),
  value value: Float,
) -> Nil

/// Reads the `RigidityEnabled` property of `AlignPosition`.
@external(javascript, "roblox:get", "RigidityEnabled")
pub fn rigidity_enabled(self: Instance(Constraint(AlignPosition))) -> Bool

/// Sets the `RigidityEnabled` property of `AlignPosition`.
@external(javascript, "roblox:set", "RigidityEnabled")
pub fn set_rigidity_enabled(
  self: Instance(Constraint(AlignPosition)),
  value value: Bool,
) -> Nil
