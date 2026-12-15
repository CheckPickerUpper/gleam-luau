import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type CompressorSoundEffect, type Instance, type SoundEffect,
  type Unknown,
}

/// Class token for narrowing values to `CompressorSoundEffect`.
pub fn class() -> ClassToken(Instance(SoundEffect(CompressorSoundEffect))) {
  types.class_token("CompressorSoundEffect")
}

/// Creates a new `CompressorSoundEffect` instance.
@external(javascript, "roblox:new", "CompressorSoundEffect")
pub fn new() -> Instance(SoundEffect(CompressorSoundEffect))

/// Reads the `Attack` property of `CompressorSoundEffect`.
@external(javascript, "roblox:get", "Attack")
pub fn attack(self: Instance(SoundEffect(CompressorSoundEffect))) -> Float

/// Sets the `Attack` property of `CompressorSoundEffect`.
@external(javascript, "roblox:set", "Attack")
pub fn set_attack(
  self: Instance(SoundEffect(CompressorSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `GainMakeup` property of `CompressorSoundEffect`.
@external(javascript, "roblox:get", "GainMakeup")
pub fn gain_makeup(self: Instance(SoundEffect(CompressorSoundEffect))) -> Float

/// Sets the `GainMakeup` property of `CompressorSoundEffect`.
@external(javascript, "roblox:set", "GainMakeup")
pub fn set_gain_makeup(
  self: Instance(SoundEffect(CompressorSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `Ratio` property of `CompressorSoundEffect`.
@external(javascript, "roblox:get", "Ratio")
pub fn ratio(self: Instance(SoundEffect(CompressorSoundEffect))) -> Float

/// Sets the `Ratio` property of `CompressorSoundEffect`.
@external(javascript, "roblox:set", "Ratio")
pub fn set_ratio(
  self: Instance(SoundEffect(CompressorSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `Release` property of `CompressorSoundEffect`.
@external(javascript, "roblox:get", "Release")
pub fn release(self: Instance(SoundEffect(CompressorSoundEffect))) -> Float

/// Sets the `Release` property of `CompressorSoundEffect`.
@external(javascript, "roblox:set", "Release")
pub fn set_release(
  self: Instance(SoundEffect(CompressorSoundEffect)),
  value value: Float,
) -> Nil

/// Reads the `SideChain` property of `CompressorSoundEffect`.
@external(javascript, "roblox:get_option", "SideChain")
pub fn side_chain(
  self: Instance(SoundEffect(CompressorSoundEffect)),
) -> Option(Instance(Unknown))

/// Sets the `SideChain` property of `CompressorSoundEffect`.
@external(javascript, "roblox:set_option", "SideChain")
pub fn set_side_chain(
  self: Instance(SoundEffect(CompressorSoundEffect)),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Threshold` property of `CompressorSoundEffect`.
@external(javascript, "roblox:get", "Threshold")
pub fn threshold(self: Instance(SoundEffect(CompressorSoundEffect))) -> Float

/// Sets the `Threshold` property of `CompressorSoundEffect`.
@external(javascript, "roblox:set", "Threshold")
pub fn set_threshold(
  self: Instance(SoundEffect(CompressorSoundEffect)),
  value value: Float,
) -> Nil
