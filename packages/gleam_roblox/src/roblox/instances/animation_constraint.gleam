import roblox/types.{
  type AnimationConstraint, type CFrame, type ClassToken, type Constraint,
  type Instance,
}

/// Class token for narrowing values to `AnimationConstraint`.
pub fn class() -> ClassToken(Instance(Constraint(AnimationConstraint))) {
  types.class_token("AnimationConstraint")
}

/// Creates a new `AnimationConstraint` instance.
@external(javascript, "roblox:new", "AnimationConstraint")
pub fn new() -> Instance(Constraint(AnimationConstraint))

/// Reads the `AngularDamping` property of `AnimationConstraint`.
@external(javascript, "roblox:get", "AngularDamping")
pub fn angular_damping(self: Instance(Constraint(AnimationConstraint))) -> Float

/// Sets the `AngularDamping` property of `AnimationConstraint`.
@external(javascript, "roblox:set", "AngularDamping")
pub fn set_angular_damping(
  self: Instance(Constraint(AnimationConstraint)),
  value value: Float,
) -> Nil

/// Reads the `AngularStrength` property of `AnimationConstraint`.
@external(javascript, "roblox:get", "AngularStrength")
pub fn angular_strength(
  self: Instance(Constraint(AnimationConstraint)),
) -> Float

/// Sets the `AngularStrength` property of `AnimationConstraint`.
@external(javascript, "roblox:set", "AngularStrength")
pub fn set_angular_strength(
  self: Instance(Constraint(AnimationConstraint)),
  value value: Float,
) -> Nil

/// Reads the `IsKinematic` property of `AnimationConstraint`.
@external(javascript, "roblox:get", "IsKinematic")
pub fn is_kinematic(self: Instance(Constraint(AnimationConstraint))) -> Bool

/// Sets the `IsKinematic` property of `AnimationConstraint`.
@external(javascript, "roblox:set", "IsKinematic")
pub fn set_is_kinematic(
  self: Instance(Constraint(AnimationConstraint)),
  value value: Bool,
) -> Nil

/// Reads the `LinearDamping` property of `AnimationConstraint`.
@external(javascript, "roblox:get", "LinearDamping")
pub fn linear_damping(self: Instance(Constraint(AnimationConstraint))) -> Float

/// Sets the `LinearDamping` property of `AnimationConstraint`.
@external(javascript, "roblox:set", "LinearDamping")
pub fn set_linear_damping(
  self: Instance(Constraint(AnimationConstraint)),
  value value: Float,
) -> Nil

/// Reads the `LinearStrength` property of `AnimationConstraint`.
@external(javascript, "roblox:get", "LinearStrength")
pub fn linear_strength(self: Instance(Constraint(AnimationConstraint))) -> Float

/// Sets the `LinearStrength` property of `AnimationConstraint`.
@external(javascript, "roblox:set", "LinearStrength")
pub fn set_linear_strength(
  self: Instance(Constraint(AnimationConstraint)),
  value value: Float,
) -> Nil

/// Reads the `MaxForce` property of `AnimationConstraint`.
@external(javascript, "roblox:get", "MaxForce")
pub fn max_force(self: Instance(Constraint(AnimationConstraint))) -> Float

/// Sets the `MaxForce` property of `AnimationConstraint`.
@external(javascript, "roblox:set", "MaxForce")
pub fn set_max_force(
  self: Instance(Constraint(AnimationConstraint)),
  value value: Float,
) -> Nil

/// Reads the `MaxTorque` property of `AnimationConstraint`.
@external(javascript, "roblox:get", "MaxTorque")
pub fn max_torque(self: Instance(Constraint(AnimationConstraint))) -> Float

/// Sets the `MaxTorque` property of `AnimationConstraint`.
@external(javascript, "roblox:set", "MaxTorque")
pub fn set_max_torque(
  self: Instance(Constraint(AnimationConstraint)),
  value value: Float,
) -> Nil

/// Reads the `Transform` property of `AnimationConstraint`.
@external(javascript, "roblox:get", "Transform")
pub fn transform(self: Instance(Constraint(AnimationConstraint))) -> CFrame

/// Sets the `Transform` property of `AnimationConstraint`.
@external(javascript, "roblox:set", "Transform")
pub fn set_transform(
  self: Instance(Constraint(AnimationConstraint)),
  value value: CFrame,
) -> Nil
