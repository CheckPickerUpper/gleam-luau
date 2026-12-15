import roblox/enums/animation_priority
import roblox/types.{
  type AnimationClip, type ClassToken, type Instance, type Unknown,
}

/// Class token for narrowing values to `AnimationClip`.
pub fn class() -> ClassToken(Instance(AnimationClip(Unknown))) {
  types.class_token("AnimationClip")
}

/// Reads the `Length` property of `AnimationClip`.
@external(javascript, "roblox:get", "Length")
pub fn length(self: Instance(AnimationClip(sub))) -> Float

/// Reads the `Loop` property of `AnimationClip`.
@external(javascript, "roblox:get", "Loop")
pub fn loop(self: Instance(AnimationClip(sub))) -> Bool

/// Sets the `Loop` property of `AnimationClip`.
@external(javascript, "roblox:set", "Loop")
pub fn set_loop(self: Instance(AnimationClip(sub)), value value: Bool) -> Nil

/// Reads the `Priority` property of `AnimationClip`.
@external(javascript, "roblox:get", "Priority")
pub fn priority(
  self: Instance(AnimationClip(sub)),
) -> animation_priority.AnimationPriority

/// Sets the `Priority` property of `AnimationClip`.
@external(javascript, "roblox:set", "Priority")
pub fn set_priority(
  self: Instance(AnimationClip(sub)),
  value value: animation_priority.AnimationPriority,
) -> Nil
