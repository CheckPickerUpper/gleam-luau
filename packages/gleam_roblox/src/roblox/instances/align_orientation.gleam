import roblox/enums/align_type
import roblox/enums/orientation_alignment_mode
import roblox/types.{
  type AlignOrientation, type CFrame, type ClassToken, type Constraint,
  type Instance, type Vector3,
}

/// Class token for narrowing values to `AlignOrientation`.
pub fn class() -> ClassToken(Instance(Constraint(AlignOrientation))) {
  types.class_token("AlignOrientation")
}

/// Creates a new `AlignOrientation` instance.
@external(javascript, "roblox:new", "AlignOrientation")
pub fn new() -> Instance(Constraint(AlignOrientation))

/// Reads the `AlignType` property of `AlignOrientation`.
@external(javascript, "roblox:get", "AlignType")
pub fn align_type(
  self: Instance(Constraint(AlignOrientation)),
) -> align_type.AlignType

/// Sets the `AlignType` property of `AlignOrientation`.
@external(javascript, "roblox:set", "AlignType")
pub fn set_align_type(
  self: Instance(Constraint(AlignOrientation)),
  value value: align_type.AlignType,
) -> Nil

/// Reads the `CFrame` property of `AlignOrientation`.
@external(javascript, "roblox:get", "CFrame")
pub fn cframe(self: Instance(Constraint(AlignOrientation))) -> CFrame

/// Sets the `CFrame` property of `AlignOrientation`.
@external(javascript, "roblox:set", "CFrame")
pub fn set_cframe(
  self: Instance(Constraint(AlignOrientation)),
  value value: CFrame,
) -> Nil

/// Reads the `LookAtPosition` property of `AlignOrientation`.
@external(javascript, "roblox:get", "LookAtPosition")
pub fn look_at_position(self: Instance(Constraint(AlignOrientation))) -> Vector3

/// Sets the `LookAtPosition` property of `AlignOrientation`.
@external(javascript, "roblox:set", "LookAtPosition")
pub fn set_look_at_position(
  self: Instance(Constraint(AlignOrientation)),
  value value: Vector3,
) -> Nil

/// Reads the `MaxAngularVelocity` property of `AlignOrientation`.
@external(javascript, "roblox:get", "MaxAngularVelocity")
pub fn max_angular_velocity(
  self: Instance(Constraint(AlignOrientation)),
) -> Float

/// Sets the `MaxAngularVelocity` property of `AlignOrientation`.
@external(javascript, "roblox:set", "MaxAngularVelocity")
pub fn set_max_angular_velocity(
  self: Instance(Constraint(AlignOrientation)),
  value value: Float,
) -> Nil

/// Reads the `MaxTorque` property of `AlignOrientation`.
@external(javascript, "roblox:get", "MaxTorque")
pub fn max_torque(self: Instance(Constraint(AlignOrientation))) -> Float

/// Sets the `MaxTorque` property of `AlignOrientation`.
@external(javascript, "roblox:set", "MaxTorque")
pub fn set_max_torque(
  self: Instance(Constraint(AlignOrientation)),
  value value: Float,
) -> Nil

/// Reads the `Mode` property of `AlignOrientation`.
@external(javascript, "roblox:get", "Mode")
pub fn mode(
  self: Instance(Constraint(AlignOrientation)),
) -> orientation_alignment_mode.OrientationAlignmentMode

/// Sets the `Mode` property of `AlignOrientation`.
@external(javascript, "roblox:set", "Mode")
pub fn set_mode(
  self: Instance(Constraint(AlignOrientation)),
  value value: orientation_alignment_mode.OrientationAlignmentMode,
) -> Nil

/// Reads the `PrimaryAxis` property of `AlignOrientation`.
@external(javascript, "roblox:get", "PrimaryAxis")
pub fn primary_axis(self: Instance(Constraint(AlignOrientation))) -> Vector3

/// Sets the `PrimaryAxis` property of `AlignOrientation`.
@external(javascript, "roblox:set", "PrimaryAxis")
pub fn set_primary_axis(
  self: Instance(Constraint(AlignOrientation)),
  value value: Vector3,
) -> Nil

/// Reads the `PrimaryAxisOnly` property of `AlignOrientation`.
@external(javascript, "roblox:get", "PrimaryAxisOnly")
pub fn primary_axis_only(self: Instance(Constraint(AlignOrientation))) -> Bool

/// Sets the `PrimaryAxisOnly` property of `AlignOrientation`.
@external(javascript, "roblox:set", "PrimaryAxisOnly")
pub fn set_primary_axis_only(
  self: Instance(Constraint(AlignOrientation)),
  value value: Bool,
) -> Nil

/// Reads the `ReactionTorqueEnabled` property of `AlignOrientation`.
@external(javascript, "roblox:get", "ReactionTorqueEnabled")
pub fn reaction_torque_enabled(
  self: Instance(Constraint(AlignOrientation)),
) -> Bool

/// Sets the `ReactionTorqueEnabled` property of `AlignOrientation`.
@external(javascript, "roblox:set", "ReactionTorqueEnabled")
pub fn set_reaction_torque_enabled(
  self: Instance(Constraint(AlignOrientation)),
  value value: Bool,
) -> Nil

/// Reads the `Responsiveness` property of `AlignOrientation`.
@external(javascript, "roblox:get", "Responsiveness")
pub fn responsiveness(self: Instance(Constraint(AlignOrientation))) -> Float

/// Sets the `Responsiveness` property of `AlignOrientation`.
@external(javascript, "roblox:set", "Responsiveness")
pub fn set_responsiveness(
  self: Instance(Constraint(AlignOrientation)),
  value value: Float,
) -> Nil

/// Reads the `RigidityEnabled` property of `AlignOrientation`.
@external(javascript, "roblox:get", "RigidityEnabled")
pub fn rigidity_enabled(self: Instance(Constraint(AlignOrientation))) -> Bool

/// Sets the `RigidityEnabled` property of `AlignOrientation`.
@external(javascript, "roblox:set", "RigidityEnabled")
pub fn set_rigidity_enabled(
  self: Instance(Constraint(AlignOrientation)),
  value value: Bool,
) -> Nil

/// Reads the `SecondaryAxis` property of `AlignOrientation`.
@external(javascript, "roblox:get", "SecondaryAxis")
pub fn secondary_axis(self: Instance(Constraint(AlignOrientation))) -> Vector3

/// Sets the `SecondaryAxis` property of `AlignOrientation`.
@external(javascript, "roblox:set", "SecondaryAxis")
pub fn set_secondary_axis(
  self: Instance(Constraint(AlignOrientation)),
  value value: Vector3,
) -> Nil
