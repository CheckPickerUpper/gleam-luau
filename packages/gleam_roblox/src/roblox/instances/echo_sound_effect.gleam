import roblox/types.{
  type ClassToken, type EchoSoundEffect, type Instance, type SoundEffect,
}

/// Class token for narrowing values to `EchoSoundEffect`.
pub fn class() -> ClassToken(Instance(SoundEffect(EchoSoundEffect))) {
  types.class_token("EchoSoundEffect")
}

/// Creates a new `EchoSoundEffect` instance.
@external(javascript, "roblox:new", "EchoSoundEffect")
pub fn new() -> Instance(SoundEffect(EchoSoundEffect))

/// Reads the `Delay` property of `EchoSoundEffect`.
@external(javascript, "roblox:get", "Delay")
pub fn delay(self: Instance(SoundEffect(EchoSoundEffect))) -> Float

/// Sets the `Delay` property of `EchoSoundEffect`.
@external(javascript, "roblox:set", "Delay")
pub fn set_delay(
  self: Instance(SoundEffect(EchoSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `DryLevel` property of `EchoSoundEffect`.
@external(javascript, "roblox:get", "DryLevel")
pub fn dry_level(self: Instance(SoundEffect(EchoSoundEffect))) -> Float

/// Sets the `DryLevel` property of `EchoSoundEffect`.
@external(javascript, "roblox:set", "DryLevel")
pub fn set_dry_level(
  self: Instance(SoundEffect(EchoSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `Feedback` property of `EchoSoundEffect`.
@external(javascript, "roblox:get", "Feedback")
pub fn feedback(self: Instance(SoundEffect(EchoSoundEffect))) -> Float

/// Sets the `Feedback` property of `EchoSoundEffect`.
@external(javascript, "roblox:set", "Feedback")
pub fn set_feedback(
  self: Instance(SoundEffect(EchoSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `WetLevel` property of `EchoSoundEffect`.
@external(javascript, "roblox:get", "WetLevel")
pub fn wet_level(self: Instance(SoundEffect(EchoSoundEffect))) -> Float

/// Sets the `WetLevel` property of `EchoSoundEffect`.
@external(javascript, "roblox:set", "WetLevel")
pub fn set_wet_level(
  self: Instance(SoundEffect(EchoSoundEffect)),
  value value: Float,
) -> Nil
