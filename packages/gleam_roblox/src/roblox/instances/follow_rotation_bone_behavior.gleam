import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type FollowRotationBoneBehavior, type Instance, type Unknown,
}

/// Class token for narrowing values to `FollowRotationBoneBehavior`.
pub fn class() -> ClassToken(Instance(FollowRotationBoneBehavior)) {
  types.class_token("FollowRotationBoneBehavior")
}

/// Creates a new `FollowRotationBoneBehavior` instance.
@external(javascript, "roblox:new", "FollowRotationBoneBehavior")
pub fn new() -> Instance(FollowRotationBoneBehavior)

/// Reads the `CounterRotate` property of `FollowRotationBoneBehavior`.
@external(javascript, "roblox:get", "CounterRotate")
pub fn counter_rotate(self: Instance(FollowRotationBoneBehavior)) -> Bool

/// Sets the `CounterRotate` property of `FollowRotationBoneBehavior`.
@external(javascript, "roblox:set", "CounterRotate")
pub fn set_counter_rotate(
  self: Instance(FollowRotationBoneBehavior),
  value value: Bool,
) -> Nil

/// Reads the `Driver` property of `FollowRotationBoneBehavior`.
@external(javascript, "roblox:get_option", "Driver")
pub fn driver(
  self: Instance(FollowRotationBoneBehavior),
) -> Option(Instance(Unknown))

/// Sets the `Driver` property of `FollowRotationBoneBehavior`.
@external(javascript, "roblox:set_option", "Driver")
pub fn set_driver(
  self: Instance(FollowRotationBoneBehavior),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Weight` property of `FollowRotationBoneBehavior`.
@external(javascript, "roblox:get", "Weight")
pub fn weight(self: Instance(FollowRotationBoneBehavior)) -> Float

/// Sets the `Weight` property of `FollowRotationBoneBehavior`.
@external(javascript, "roblox:set", "Weight")
pub fn set_weight(
  self: Instance(FollowRotationBoneBehavior),
  value value: Float,
) -> Nil
