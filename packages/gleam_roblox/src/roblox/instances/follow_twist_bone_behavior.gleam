import gleam/option.{type Option}
import roblox/enums/axis
import roblox/enums/follow_twist_bone_axis_mode
import roblox/types.{
  type ClassToken, type FollowTwistBoneBehavior, type Instance, type Unknown,
}

/// Class token for narrowing values to `FollowTwistBoneBehavior`.
pub fn class() -> ClassToken(Instance(FollowTwistBoneBehavior)) {
  types.class_token("FollowTwistBoneBehavior")
}

/// Creates a new `FollowTwistBoneBehavior` instance.
@external(javascript, "roblox:new", "FollowTwistBoneBehavior")
pub fn new() -> Instance(FollowTwistBoneBehavior)

/// Reads the `Axis` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:get", "Axis")
pub fn axis(self: Instance(FollowTwistBoneBehavior)) -> axis.Axis

/// Sets the `Axis` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:set", "Axis")
pub fn set_axis(
  self: Instance(FollowTwistBoneBehavior),
  value value: axis.Axis,
) -> Nil

/// Reads the `AxisMode` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:get", "AxisMode")
pub fn axis_mode(
  self: Instance(FollowTwistBoneBehavior),
) -> follow_twist_bone_axis_mode.FollowTwistBoneAxisMode

/// Sets the `AxisMode` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:set", "AxisMode")
pub fn set_axis_mode(
  self: Instance(FollowTwistBoneBehavior),
  value value: follow_twist_bone_axis_mode.FollowTwistBoneAxisMode,
) -> Nil

/// Reads the `CounterRotate` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:get", "CounterRotate")
pub fn counter_rotate(self: Instance(FollowTwistBoneBehavior)) -> Bool

/// Sets the `CounterRotate` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:set", "CounterRotate")
pub fn set_counter_rotate(
  self: Instance(FollowTwistBoneBehavior),
  value value: Bool,
) -> Nil

/// Reads the `Driver` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:get_option", "Driver")
pub fn driver(
  self: Instance(FollowTwistBoneBehavior),
) -> Option(Instance(Unknown))

/// Sets the `Driver` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:set_option", "Driver")
pub fn set_driver(
  self: Instance(FollowTwistBoneBehavior),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `EndBone` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:get_option", "EndBone")
pub fn end_bone(
  self: Instance(FollowTwistBoneBehavior),
) -> Option(Instance(Unknown))

/// Sets the `EndBone` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:set_option", "EndBone")
pub fn set_end_bone(
  self: Instance(FollowTwistBoneBehavior),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `StartBone` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:get_option", "StartBone")
pub fn start_bone(
  self: Instance(FollowTwistBoneBehavior),
) -> Option(Instance(Unknown))

/// Sets the `StartBone` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:set_option", "StartBone")
pub fn set_start_bone(
  self: Instance(FollowTwistBoneBehavior),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Weight` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:get", "Weight")
pub fn weight(self: Instance(FollowTwistBoneBehavior)) -> Float

/// Sets the `Weight` property of `FollowTwistBoneBehavior`.
@external(javascript, "roblox:set", "Weight")
pub fn set_weight(
  self: Instance(FollowTwistBoneBehavior),
  value value: Float,
) -> Nil
