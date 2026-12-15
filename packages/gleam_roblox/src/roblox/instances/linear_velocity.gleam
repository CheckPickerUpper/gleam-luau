import roblox/enums/actuator_relative_to
import roblox/enums/force_limit_mode
import roblox/enums/velocity_constraint_mode
import roblox/types.{
  type ClassToken, type Constraint, type Instance, type LinearVelocity,
  type Vector2, type Vector3,
}

/// Class token for narrowing values to `LinearVelocity`.
pub fn class() -> ClassToken(Instance(Constraint(LinearVelocity))) {
  types.class_token("LinearVelocity")
}

/// Creates a new `LinearVelocity` instance.
@external(javascript, "roblox:new", "LinearVelocity")
pub fn new() -> Instance(Constraint(LinearVelocity))

/// Reads the `ForceLimitMode` property of `LinearVelocity`.
@external(javascript, "roblox:get", "ForceLimitMode")
pub fn force_limit_mode(
  self: Instance(Constraint(LinearVelocity)),
) -> force_limit_mode.ForceLimitMode

/// Sets the `ForceLimitMode` property of `LinearVelocity`.
@external(javascript, "roblox:set", "ForceLimitMode")
pub fn set_force_limit_mode(
  self: Instance(Constraint(LinearVelocity)),
  value value: force_limit_mode.ForceLimitMode,
) -> Nil

/// Reads the `ForceLimitsEnabled` property of `LinearVelocity`.
@external(javascript, "roblox:get", "ForceLimitsEnabled")
pub fn force_limits_enabled(self: Instance(Constraint(LinearVelocity))) -> Bool

/// Sets the `ForceLimitsEnabled` property of `LinearVelocity`.
@external(javascript, "roblox:set", "ForceLimitsEnabled")
pub fn set_force_limits_enabled(
  self: Instance(Constraint(LinearVelocity)),
  value value: Bool,
) -> Nil

/// Reads the `LineDirection` property of `LinearVelocity`.
@external(javascript, "roblox:get", "LineDirection")
pub fn line_direction(self: Instance(Constraint(LinearVelocity))) -> Vector3

/// Sets the `LineDirection` property of `LinearVelocity`.
@external(javascript, "roblox:set", "LineDirection")
pub fn set_line_direction(
  self: Instance(Constraint(LinearVelocity)),
  value value: Vector3,
) -> Nil

/// Reads the `LineVelocity` property of `LinearVelocity`.
@external(javascript, "roblox:get", "LineVelocity")
pub fn line_velocity(self: Instance(Constraint(LinearVelocity))) -> Float

/// Sets the `LineVelocity` property of `LinearVelocity`.
@external(javascript, "roblox:set", "LineVelocity")
pub fn set_line_velocity(
  self: Instance(Constraint(LinearVelocity)),
  value value: Float,
) -> Nil

/// Reads the `MaxAxesForce` property of `LinearVelocity`.
@external(javascript, "roblox:get", "MaxAxesForce")
pub fn max_axes_force(self: Instance(Constraint(LinearVelocity))) -> Vector3

/// Sets the `MaxAxesForce` property of `LinearVelocity`.
@external(javascript, "roblox:set", "MaxAxesForce")
pub fn set_max_axes_force(
  self: Instance(Constraint(LinearVelocity)),
  value value: Vector3,
) -> Nil

/// Reads the `MaxForce` property of `LinearVelocity`.
@external(javascript, "roblox:get", "MaxForce")
pub fn max_force(self: Instance(Constraint(LinearVelocity))) -> Float

/// Sets the `MaxForce` property of `LinearVelocity`.
@external(javascript, "roblox:set", "MaxForce")
pub fn set_max_force(
  self: Instance(Constraint(LinearVelocity)),
  value value: Float,
) -> Nil

/// Reads the `MaxPlanarAxesForce` property of `LinearVelocity`.
@external(javascript, "roblox:get", "MaxPlanarAxesForce")
pub fn max_planar_axes_force(
  self: Instance(Constraint(LinearVelocity)),
) -> Vector2

/// Sets the `MaxPlanarAxesForce` property of `LinearVelocity`.
@external(javascript, "roblox:set", "MaxPlanarAxesForce")
pub fn set_max_planar_axes_force(
  self: Instance(Constraint(LinearVelocity)),
  value value: Vector2,
) -> Nil

/// Reads the `PlaneVelocity` property of `LinearVelocity`.
@external(javascript, "roblox:get", "PlaneVelocity")
pub fn plane_velocity(self: Instance(Constraint(LinearVelocity))) -> Vector2

/// Sets the `PlaneVelocity` property of `LinearVelocity`.
@external(javascript, "roblox:set", "PlaneVelocity")
pub fn set_plane_velocity(
  self: Instance(Constraint(LinearVelocity)),
  value value: Vector2,
) -> Nil

/// Reads the `PrimaryTangentAxis` property of `LinearVelocity`.
@external(javascript, "roblox:get", "PrimaryTangentAxis")
pub fn primary_tangent_axis(
  self: Instance(Constraint(LinearVelocity)),
) -> Vector3

/// Sets the `PrimaryTangentAxis` property of `LinearVelocity`.
@external(javascript, "roblox:set", "PrimaryTangentAxis")
pub fn set_primary_tangent_axis(
  self: Instance(Constraint(LinearVelocity)),
  value value: Vector3,
) -> Nil

/// Reads the `ReactionForceEnabled` property of `LinearVelocity`.
@external(javascript, "roblox:get", "ReactionForceEnabled")
pub fn reaction_force_enabled(
  self: Instance(Constraint(LinearVelocity)),
) -> Bool

/// Sets the `ReactionForceEnabled` property of `LinearVelocity`.
@external(javascript, "roblox:set", "ReactionForceEnabled")
pub fn set_reaction_force_enabled(
  self: Instance(Constraint(LinearVelocity)),
  value value: Bool,
) -> Nil

/// Reads the `RelativeTo` property of `LinearVelocity`.
@external(javascript, "roblox:get", "RelativeTo")
pub fn relative_to(
  self: Instance(Constraint(LinearVelocity)),
) -> actuator_relative_to.ActuatorRelativeTo

/// Sets the `RelativeTo` property of `LinearVelocity`.
@external(javascript, "roblox:set", "RelativeTo")
pub fn set_relative_to(
  self: Instance(Constraint(LinearVelocity)),
  value value: actuator_relative_to.ActuatorRelativeTo,
) -> Nil

/// Reads the `SecondaryTangentAxis` property of `LinearVelocity`.
@external(javascript, "roblox:get", "SecondaryTangentAxis")
pub fn secondary_tangent_axis(
  self: Instance(Constraint(LinearVelocity)),
) -> Vector3

/// Sets the `SecondaryTangentAxis` property of `LinearVelocity`.
@external(javascript, "roblox:set", "SecondaryTangentAxis")
pub fn set_secondary_tangent_axis(
  self: Instance(Constraint(LinearVelocity)),
  value value: Vector3,
) -> Nil

/// Reads the `VectorVelocity` property of `LinearVelocity`.
@external(javascript, "roblox:get", "VectorVelocity")
pub fn vector_velocity(self: Instance(Constraint(LinearVelocity))) -> Vector3

/// Sets the `VectorVelocity` property of `LinearVelocity`.
@external(javascript, "roblox:set", "VectorVelocity")
pub fn set_vector_velocity(
  self: Instance(Constraint(LinearVelocity)),
  value value: Vector3,
) -> Nil

/// Reads the `VelocityConstraintMode` property of `LinearVelocity`.
@external(javascript, "roblox:get", "VelocityConstraintMode")
pub fn velocity_constraint_mode(
  self: Instance(Constraint(LinearVelocity)),
) -> velocity_constraint_mode.VelocityConstraintMode

/// Sets the `VelocityConstraintMode` property of `LinearVelocity`.
@external(javascript, "roblox:set", "VelocityConstraintMode")
pub fn set_velocity_constraint_mode(
  self: Instance(Constraint(LinearVelocity)),
  value value: velocity_constraint_mode.VelocityConstraintMode,
) -> Nil
