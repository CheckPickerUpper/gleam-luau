import roblox/types.{
  type ClassToken, type FlangeSoundEffect, type Instance, type SoundEffect,
}

/// Class token for narrowing values to `FlangeSoundEffect`.
pub fn class() -> ClassToken(Instance(SoundEffect(FlangeSoundEffect))) {
  types.class_token("FlangeSoundEffect")
}

/// Creates a new `FlangeSoundEffect` instance.
@external(javascript, "roblox:new", "FlangeSoundEffect")
pub fn new() -> Instance(SoundEffect(FlangeSoundEffect))

/// Reads the `Depth` property of `FlangeSoundEffect`.
@external(javascript, "roblox:get", "Depth")
pub fn depth(self: Instance(SoundEffect(FlangeSoundEffect))) -> Float

/// Sets the `Depth` property of `FlangeSoundEffect`.
@external(javascript, "roblox:set", "Depth")
pub fn set_depth(
  self: Instance(SoundEffect(FlangeSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `Mix` property of `FlangeSoundEffect`.
@external(javascript, "roblox:get", "Mix")
pub fn mix(self: Instance(SoundEffect(FlangeSoundEffect))) -> Float

/// Sets the `Mix` property of `FlangeSoundEffect`.
@external(javascript, "roblox:set", "Mix")
pub fn set_mix(
  self: Instance(SoundEffect(FlangeSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `Rate` property of `FlangeSoundEffect`.
@external(javascript, "roblox:get", "Rate")
pub fn rate(self: Instance(SoundEffect(FlangeSoundEffect))) -> Float

/// Sets the `Rate` property of `FlangeSoundEffect`.
@external(javascript, "roblox:set", "Rate")
pub fn set_rate(
  self: Instance(SoundEffect(FlangeSoundEffect)),
  value value: Float,
) -> Nil
