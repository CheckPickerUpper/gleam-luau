import gleam/option.{type Option}
import roblox/enums/texture_mode
import roblox/types.{
  type Attachment, type ClassToken, type ColorSequence, type Content,
  type ContentId, type Instance, type NumberSequence, type Trail, type Unknown,
}

/// Class token for narrowing values to `Trail`.
pub fn class() -> ClassToken(Instance(Trail)) {
  types.class_token("Trail")
}

/// Creates a new `Trail` instance.
@external(javascript, "roblox:new", "Trail")
pub fn new() -> Instance(Trail)

/// Reads the `Attachment0` property of `Trail`.
@external(javascript, "roblox:get_option", "Attachment0")
pub fn attachment0(
  self: Instance(Trail),
) -> Option(Instance(Attachment(Unknown)))

/// Sets the `Attachment0` property of `Trail`.
@external(javascript, "roblox:set_option", "Attachment0")
pub fn set_attachment0(
  self: Instance(Trail),
  value value: Option(Instance(Attachment(sub_1))),
) -> Nil

/// Reads the `Attachment1` property of `Trail`.
@external(javascript, "roblox:get_option", "Attachment1")
pub fn attachment1(
  self: Instance(Trail),
) -> Option(Instance(Attachment(Unknown)))

/// Sets the `Attachment1` property of `Trail`.
@external(javascript, "roblox:set_option", "Attachment1")
pub fn set_attachment1(
  self: Instance(Trail),
  value value: Option(Instance(Attachment(sub_1))),
) -> Nil

/// Reads the `Brightness` property of `Trail`.
@external(javascript, "roblox:get", "Brightness")
pub fn brightness(self: Instance(Trail)) -> Float

/// Sets the `Brightness` property of `Trail`.
@external(javascript, "roblox:set", "Brightness")
pub fn set_brightness(self: Instance(Trail), value value: Float) -> Nil

/// Reads the `Color` property of `Trail`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(Trail)) -> ColorSequence

/// Sets the `Color` property of `Trail`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(self: Instance(Trail), value value: ColorSequence) -> Nil

/// Reads the `Enabled` property of `Trail`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(Trail)) -> Bool

/// Sets the `Enabled` property of `Trail`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(Trail), value value: Bool) -> Nil

/// Reads the `FaceCamera` property of `Trail`.
@external(javascript, "roblox:get", "FaceCamera")
pub fn face_camera(self: Instance(Trail)) -> Bool

/// Sets the `FaceCamera` property of `Trail`.
@external(javascript, "roblox:set", "FaceCamera")
pub fn set_face_camera(self: Instance(Trail), value value: Bool) -> Nil

/// Reads the `Lifetime` property of `Trail`.
@external(javascript, "roblox:get", "Lifetime")
pub fn lifetime(self: Instance(Trail)) -> Float

/// Sets the `Lifetime` property of `Trail`.
@external(javascript, "roblox:set", "Lifetime")
pub fn set_lifetime(self: Instance(Trail), value value: Float) -> Nil

/// Reads the `LightEmission` property of `Trail`.
@external(javascript, "roblox:get", "LightEmission")
pub fn light_emission(self: Instance(Trail)) -> Float

/// Sets the `LightEmission` property of `Trail`.
@external(javascript, "roblox:set", "LightEmission")
pub fn set_light_emission(self: Instance(Trail), value value: Float) -> Nil

/// Reads the `LightInfluence` property of `Trail`.
@external(javascript, "roblox:get", "LightInfluence")
pub fn light_influence(self: Instance(Trail)) -> Float

/// Sets the `LightInfluence` property of `Trail`.
@external(javascript, "roblox:set", "LightInfluence")
pub fn set_light_influence(self: Instance(Trail), value value: Float) -> Nil

/// Reads the `MaxLength` property of `Trail`.
@external(javascript, "roblox:get", "MaxLength")
pub fn max_length(self: Instance(Trail)) -> Float

/// Sets the `MaxLength` property of `Trail`.
@external(javascript, "roblox:set", "MaxLength")
pub fn set_max_length(self: Instance(Trail), value value: Float) -> Nil

/// Reads the `MinLength` property of `Trail`.
@external(javascript, "roblox:get", "MinLength")
pub fn min_length(self: Instance(Trail)) -> Float

/// Sets the `MinLength` property of `Trail`.
@external(javascript, "roblox:set", "MinLength")
pub fn set_min_length(self: Instance(Trail), value value: Float) -> Nil

/// Reads the `Texture` property of `Trail`.
@external(javascript, "roblox:get", "Texture")
pub fn texture(self: Instance(Trail)) -> ContentId

/// Sets the `Texture` property of `Trail`.
@external(javascript, "roblox:set", "Texture")
pub fn set_texture(self: Instance(Trail), value value: ContentId) -> Nil

/// Reads the `TextureContent` property of `Trail`.
@external(javascript, "roblox:get", "TextureContent")
pub fn texture_content(self: Instance(Trail)) -> Content

/// Sets the `TextureContent` property of `Trail`.
@external(javascript, "roblox:set", "TextureContent")
pub fn set_texture_content(self: Instance(Trail), value value: Content) -> Nil

/// Reads the `TextureLength` property of `Trail`.
@external(javascript, "roblox:get", "TextureLength")
pub fn texture_length(self: Instance(Trail)) -> Float

/// Sets the `TextureLength` property of `Trail`.
@external(javascript, "roblox:set", "TextureLength")
pub fn set_texture_length(self: Instance(Trail), value value: Float) -> Nil

/// Reads the `TextureMode` property of `Trail`.
@external(javascript, "roblox:get", "TextureMode")
pub fn texture_mode(self: Instance(Trail)) -> texture_mode.TextureMode

/// Sets the `TextureMode` property of `Trail`.
@external(javascript, "roblox:set", "TextureMode")
pub fn set_texture_mode(
  self: Instance(Trail),
  value value: texture_mode.TextureMode,
) -> Nil

/// Reads the `Transparency` property of `Trail`.
@external(javascript, "roblox:get", "Transparency")
pub fn transparency(self: Instance(Trail)) -> NumberSequence

/// Sets the `Transparency` property of `Trail`.
@external(javascript, "roblox:set", "Transparency")
pub fn set_transparency(
  self: Instance(Trail),
  value value: NumberSequence,
) -> Nil

/// Reads the `WidthScale` property of `Trail`.
@external(javascript, "roblox:get", "WidthScale")
pub fn width_scale(self: Instance(Trail)) -> NumberSequence

/// Sets the `WidthScale` property of `Trail`.
@external(javascript, "roblox:set", "WidthScale")
pub fn set_width_scale(
  self: Instance(Trail),
  value value: NumberSequence,
) -> Nil

/// Calls `Trail:Clear`.
@external(javascript, "roblox:method", "Clear")
pub fn clear(self: Instance(Trail)) -> Nil
