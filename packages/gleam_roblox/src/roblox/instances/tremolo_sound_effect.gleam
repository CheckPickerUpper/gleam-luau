import roblox/types.{
  type ClassToken, type Instance, type SoundEffect, type TremoloSoundEffect,
}

/// Class token for narrowing values to `TremoloSoundEffect`.
pub fn class() -> ClassToken(Instance(SoundEffect(TremoloSoundEffect))) {
  types.class_token("TremoloSoundEffect")
}

/// Creates a new `TremoloSoundEffect` instance.
@external(javascript, "roblox:new", "TremoloSoundEffect")
pub fn new() -> Instance(SoundEffect(TremoloSoundEffect))

/// Reads the `Depth` property of `TremoloSoundEffect`.
@external(javascript, "roblox:get", "Depth")
pub fn depth(self: Instance(SoundEffect(TremoloSoundEffect))) -> Float

/// Sets the `Depth` property of `TremoloSoundEffect`.
@external(javascript, "roblox:set", "Depth")
pub fn set_depth(
  self: Instance(SoundEffect(TremoloSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `Duty` property of `TremoloSoundEffect`.
@external(javascript, "roblox:get", "Duty")
pub fn duty(self: Instance(SoundEffect(TremoloSoundEffect))) -> Float

/// Sets the `Duty` property of `TremoloSoundEffect`.
@external(javascript, "roblox:set", "Duty")
pub fn set_duty(
  self: Instance(SoundEffect(TremoloSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `Frequency` property of `TremoloSoundEffect`.
@external(javascript, "roblox:get", "Frequency")
pub fn frequency(self: Instance(SoundEffect(TremoloSoundEffect))) -> Float

/// Sets the `Frequency` property of `TremoloSoundEffect`.
@external(javascript, "roblox:set", "Frequency")
pub fn set_frequency(
  self: Instance(SoundEffect(TremoloSoundEffect)),
  value value: Float,
) -> Nil
