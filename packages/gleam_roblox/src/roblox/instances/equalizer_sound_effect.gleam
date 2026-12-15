import roblox/types.{
  type ClassToken, type EqualizerSoundEffect, type Instance, type SoundEffect,
}

/// Class token for narrowing values to `EqualizerSoundEffect`.
pub fn class() -> ClassToken(Instance(SoundEffect(EqualizerSoundEffect))) {
  types.class_token("EqualizerSoundEffect")
}

/// Creates a new `EqualizerSoundEffect` instance.
@external(javascript, "roblox:new", "EqualizerSoundEffect")
pub fn new() -> Instance(SoundEffect(EqualizerSoundEffect))

/// Reads the `HighGain` property of `EqualizerSoundEffect`.
@external(javascript, "roblox:get", "HighGain")
pub fn high_gain(self: Instance(SoundEffect(EqualizerSoundEffect))) -> Float

/// Sets the `HighGain` property of `EqualizerSoundEffect`.
@external(javascript, "roblox:set", "HighGain")
pub fn set_high_gain(
  self: Instance(SoundEffect(EqualizerSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `LowGain` property of `EqualizerSoundEffect`.
@external(javascript, "roblox:get", "LowGain")
pub fn low_gain(self: Instance(SoundEffect(EqualizerSoundEffect))) -> Float

/// Sets the `LowGain` property of `EqualizerSoundEffect`.
@external(javascript, "roblox:set", "LowGain")
pub fn set_low_gain(
  self: Instance(SoundEffect(EqualizerSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `MidGain` property of `EqualizerSoundEffect`.
@external(javascript, "roblox:get", "MidGain")
pub fn mid_gain(self: Instance(SoundEffect(EqualizerSoundEffect))) -> Float

/// Sets the `MidGain` property of `EqualizerSoundEffect`.
@external(javascript, "roblox:set", "MidGain")
pub fn set_mid_gain(
  self: Instance(SoundEffect(EqualizerSoundEffect)),
  value value: Float,
) -> Nil
