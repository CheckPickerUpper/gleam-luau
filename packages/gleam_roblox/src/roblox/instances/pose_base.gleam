import roblox/enums/pose_easing_direction
import roblox/enums/pose_easing_style
import roblox/types.{type ClassToken, type Instance, type PoseBase, type Unknown}

/// Class token for narrowing values to `PoseBase`.
pub fn class() -> ClassToken(Instance(PoseBase(Unknown))) {
  types.class_token("PoseBase")
}

/// Reads the `EasingDirection` property of `PoseBase`.
@external(javascript, "roblox:get", "EasingDirection")
pub fn easing_direction(
  self: Instance(PoseBase(sub)),
) -> pose_easing_direction.PoseEasingDirection

/// Sets the `EasingDirection` property of `PoseBase`.
@external(javascript, "roblox:set", "EasingDirection")
pub fn set_easing_direction(
  self: Instance(PoseBase(sub)),
  value value: pose_easing_direction.PoseEasingDirection,
) -> Nil

/// Reads the `EasingStyle` property of `PoseBase`.
@external(javascript, "roblox:get", "EasingStyle")
pub fn easing_style(
  self: Instance(PoseBase(sub)),
) -> pose_easing_style.PoseEasingStyle

/// Sets the `EasingStyle` property of `PoseBase`.
@external(javascript, "roblox:set", "EasingStyle")
pub fn set_easing_style(
  self: Instance(PoseBase(sub)),
  value value: pose_easing_style.PoseEasingStyle,
) -> Nil

/// Reads the `Weight` property of `PoseBase`.
@external(javascript, "roblox:get", "Weight")
pub fn weight(self: Instance(PoseBase(sub))) -> Float

/// Sets the `Weight` property of `PoseBase`.
@external(javascript, "roblox:set", "Weight")
pub fn set_weight(self: Instance(PoseBase(sub)), value value: Float) -> Nil
