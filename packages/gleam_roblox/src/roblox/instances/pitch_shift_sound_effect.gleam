import roblox/types.{
  type ClassToken, type Instance, type PitchShiftSoundEffect, type SoundEffect,
}

/// Class token for narrowing values to `PitchShiftSoundEffect`.
pub fn class() -> ClassToken(Instance(SoundEffect(PitchShiftSoundEffect))) {
  types.class_token("PitchShiftSoundEffect")
}

/// Creates a new `PitchShiftSoundEffect` instance.
@external(javascript, "roblox:new", "PitchShiftSoundEffect")
pub fn new() -> Instance(SoundEffect(PitchShiftSoundEffect))

/// Reads the `Octave` property of `PitchShiftSoundEffect`.
@external(javascript, "roblox:get", "Octave")
pub fn octave(self: Instance(SoundEffect(PitchShiftSoundEffect))) -> Float

/// Sets the `Octave` property of `PitchShiftSoundEffect`.
@external(javascript, "roblox:set", "Octave")
pub fn set_octave(
  self: Instance(SoundEffect(PitchShiftSoundEffect)),
  value value: Float,
) -> Nil
