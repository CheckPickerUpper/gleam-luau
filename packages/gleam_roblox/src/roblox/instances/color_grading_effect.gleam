import roblox/enums/tonemapper_preset
import roblox/types.{
  type ClassToken, type ColorGradingEffect, type Instance, type PostEffect,
}

/// Class token for narrowing values to `ColorGradingEffect`.
pub fn class() -> ClassToken(Instance(PostEffect(ColorGradingEffect))) {
  types.class_token("ColorGradingEffect")
}

/// Creates a new `ColorGradingEffect` instance.
@external(javascript, "roblox:new", "ColorGradingEffect")
pub fn new() -> Instance(PostEffect(ColorGradingEffect))

/// Reads the `TonemapperPreset` property of `ColorGradingEffect`.
@external(javascript, "roblox:get", "TonemapperPreset")
pub fn tonemapper_preset(
  self: Instance(PostEffect(ColorGradingEffect)),
) -> tonemapper_preset.TonemapperPreset

/// Sets the `TonemapperPreset` property of `ColorGradingEffect`.
@external(javascript, "roblox:set", "TonemapperPreset")
pub fn set_tonemapper_preset(
  self: Instance(PostEffect(ColorGradingEffect)),
  value value: tonemapper_preset.TonemapperPreset,
) -> Nil
