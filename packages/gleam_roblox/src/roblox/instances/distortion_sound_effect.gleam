import roblox/types.{
  type ClassToken, type DistortionSoundEffect, type Instance, type SoundEffect,
}

/// Class token for narrowing values to `DistortionSoundEffect`.
pub fn class() -> ClassToken(Instance(SoundEffect(DistortionSoundEffect))) {
  types.class_token("DistortionSoundEffect")
}

/// Creates a new `DistortionSoundEffect` instance.
@external(javascript, "roblox:new", "DistortionSoundEffect")
pub fn new() -> Instance(SoundEffect(DistortionSoundEffect))

/// Reads the `Level` property of `DistortionSoundEffect`.
@external(javascript, "roblox:get", "Level")
pub fn level(self: Instance(SoundEffect(DistortionSoundEffect))) -> Float

/// Sets the `Level` property of `DistortionSoundEffect`.
@external(javascript, "roblox:set", "Level")
pub fn set_level(
  self: Instance(SoundEffect(DistortionSoundEffect)),
  value value: Float,
) -> Nil
