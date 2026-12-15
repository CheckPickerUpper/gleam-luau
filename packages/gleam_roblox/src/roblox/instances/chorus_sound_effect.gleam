import roblox/types.{
  type ChorusSoundEffect, type ClassToken, type Instance, type SoundEffect,
}

/// Class token for narrowing values to `ChorusSoundEffect`.
pub fn class() -> ClassToken(Instance(SoundEffect(ChorusSoundEffect))) {
  types.class_token("ChorusSoundEffect")
}

/// Creates a new `ChorusSoundEffect` instance.
@external(javascript, "roblox:new", "ChorusSoundEffect")
pub fn new() -> Instance(SoundEffect(ChorusSoundEffect))

/// Reads the `Depth` property of `ChorusSoundEffect`.
@external(javascript, "roblox:get", "Depth")
pub fn depth(self: Instance(SoundEffect(ChorusSoundEffect))) -> Float

/// Sets the `Depth` property of `ChorusSoundEffect`.
@external(javascript, "roblox:set", "Depth")
pub fn set_depth(
  self: Instance(SoundEffect(ChorusSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `Mix` property of `ChorusSoundEffect`.
@external(javascript, "roblox:get", "Mix")
pub fn mix(self: Instance(SoundEffect(ChorusSoundEffect))) -> Float

/// Sets the `Mix` property of `ChorusSoundEffect`.
@external(javascript, "roblox:set", "Mix")
pub fn set_mix(
  self: Instance(SoundEffect(ChorusSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `Rate` property of `ChorusSoundEffect`.
@external(javascript, "roblox:get", "Rate")
pub fn rate(self: Instance(SoundEffect(ChorusSoundEffect))) -> Float

/// Sets the `Rate` property of `ChorusSoundEffect`.
@external(javascript, "roblox:set", "Rate")
pub fn set_rate(
  self: Instance(SoundEffect(ChorusSoundEffect)),
  value value: Float,
) -> Nil
