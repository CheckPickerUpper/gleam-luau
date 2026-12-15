import roblox/types.{
  type ClassToken, type Color3, type ColorCorrectionEffect, type Content,
  type Instance, type PostEffect,
}

/// Class token for narrowing values to `ColorCorrectionEffect`.
pub fn class() -> ClassToken(Instance(PostEffect(ColorCorrectionEffect))) {
  types.class_token("ColorCorrectionEffect")
}

/// Creates a new `ColorCorrectionEffect` instance.
@external(javascript, "roblox:new", "ColorCorrectionEffect")
pub fn new() -> Instance(PostEffect(ColorCorrectionEffect))

/// Reads the `Brightness` property of `ColorCorrectionEffect`.
@external(javascript, "roblox:get", "Brightness")
pub fn brightness(self: Instance(PostEffect(ColorCorrectionEffect))) -> Float

/// Sets the `Brightness` property of `ColorCorrectionEffect`.
@external(javascript, "roblox:set", "Brightness")
pub fn set_brightness(
  self: Instance(PostEffect(ColorCorrectionEffect)),
  value value: Float,
) -> Nil

/// Reads the `ColorLutContent` property of `ColorCorrectionEffect`.
@external(javascript, "roblox:get", "ColorLutContent")
pub fn color_lut_content(
  self: Instance(PostEffect(ColorCorrectionEffect)),
) -> Content

/// Sets the `ColorLutContent` property of `ColorCorrectionEffect`.
@external(javascript, "roblox:set", "ColorLutContent")
pub fn set_color_lut_content(
  self: Instance(PostEffect(ColorCorrectionEffect)),
  value value: Content,
) -> Nil

/// Reads the `ColorLutIntensity` property of `ColorCorrectionEffect`.
@external(javascript, "roblox:get", "ColorLutIntensity")
pub fn color_lut_intensity(
  self: Instance(PostEffect(ColorCorrectionEffect)),
) -> Float

/// Sets the `ColorLutIntensity` property of `ColorCorrectionEffect`.
@external(javascript, "roblox:set", "ColorLutIntensity")
pub fn set_color_lut_intensity(
  self: Instance(PostEffect(ColorCorrectionEffect)),
  value value: Float,
) -> Nil

/// Reads the `Contrast` property of `ColorCorrectionEffect`.
@external(javascript, "roblox:get", "Contrast")
pub fn contrast(self: Instance(PostEffect(ColorCorrectionEffect))) -> Float

/// Sets the `Contrast` property of `ColorCorrectionEffect`.
@external(javascript, "roblox:set", "Contrast")
pub fn set_contrast(
  self: Instance(PostEffect(ColorCorrectionEffect)),
  value value: Float,
) -> Nil

/// Reads the `Saturation` property of `ColorCorrectionEffect`.
@external(javascript, "roblox:get", "Saturation")
pub fn saturation(self: Instance(PostEffect(ColorCorrectionEffect))) -> Float

/// Sets the `Saturation` property of `ColorCorrectionEffect`.
@external(javascript, "roblox:set", "Saturation")
pub fn set_saturation(
  self: Instance(PostEffect(ColorCorrectionEffect)),
  value value: Float,
) -> Nil

/// Reads the `TintColor` property of `ColorCorrectionEffect`.
@external(javascript, "roblox:get", "TintColor")
pub fn tint_color(self: Instance(PostEffect(ColorCorrectionEffect))) -> Color3

/// Sets the `TintColor` property of `ColorCorrectionEffect`.
@external(javascript, "roblox:set", "TintColor")
pub fn set_tint_color(
  self: Instance(PostEffect(ColorCorrectionEffect)),
  value value: Color3,
) -> Nil
