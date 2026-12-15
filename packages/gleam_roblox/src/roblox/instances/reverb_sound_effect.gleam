import roblox/types.{
  type ClassToken, type Instance, type ReverbSoundEffect, type SoundEffect,
}

/// Class token for narrowing values to `ReverbSoundEffect`.
pub fn class() -> ClassToken(Instance(SoundEffect(ReverbSoundEffect))) {
  types.class_token("ReverbSoundEffect")
}

/// Creates a new `ReverbSoundEffect` instance.
@external(javascript, "roblox:new", "ReverbSoundEffect")
pub fn new() -> Instance(SoundEffect(ReverbSoundEffect))

/// Reads the `DecayTime` property of `ReverbSoundEffect`.
@external(javascript, "roblox:get", "DecayTime")
pub fn decay_time(self: Instance(SoundEffect(ReverbSoundEffect))) -> Float

/// Sets the `DecayTime` property of `ReverbSoundEffect`.
@external(javascript, "roblox:set", "DecayTime")
pub fn set_decay_time(
  self: Instance(SoundEffect(ReverbSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `Density` property of `ReverbSoundEffect`.
@external(javascript, "roblox:get", "Density")
pub fn density(self: Instance(SoundEffect(ReverbSoundEffect))) -> Float

/// Sets the `Density` property of `ReverbSoundEffect`.
@external(javascript, "roblox:set", "Density")
pub fn set_density(
  self: Instance(SoundEffect(ReverbSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `Diffusion` property of `ReverbSoundEffect`.
@external(javascript, "roblox:get", "Diffusion")
pub fn diffusion(self: Instance(SoundEffect(ReverbSoundEffect))) -> Float

/// Sets the `Diffusion` property of `ReverbSoundEffect`.
@external(javascript, "roblox:set", "Diffusion")
pub fn set_diffusion(
  self: Instance(SoundEffect(ReverbSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `DryLevel` property of `ReverbSoundEffect`.
@external(javascript, "roblox:get", "DryLevel")
pub fn dry_level(self: Instance(SoundEffect(ReverbSoundEffect))) -> Float

/// Sets the `DryLevel` property of `ReverbSoundEffect`.
@external(javascript, "roblox:set", "DryLevel")
pub fn set_dry_level(
  self: Instance(SoundEffect(ReverbSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `WetLevel` property of `ReverbSoundEffect`.
@external(javascript, "roblox:get", "WetLevel")
pub fn wet_level(self: Instance(SoundEffect(ReverbSoundEffect))) -> Float

/// Sets the `WetLevel` property of `ReverbSoundEffect`.
@external(javascript, "roblox:set", "WetLevel")
pub fn set_wet_level(
  self: Instance(SoundEffect(ReverbSoundEffect)),
  value value: Float,
) -> Nil
