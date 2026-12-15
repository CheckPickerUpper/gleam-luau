import gleam/option.{type Option}
import roblox/enums/texture_mode
import roblox/types.{
  type Attachment, type Beam, type ClassToken, type ColorSequence, type Content,
  type ContentId, type Instance, type NumberSequence, type Unknown,
}

/// Class token for narrowing values to `Beam`.
pub fn class() -> ClassToken(Instance(Beam)) {
  types.class_token("Beam")
}

/// Creates a new `Beam` instance.
@external(javascript, "roblox:new", "Beam")
pub fn new() -> Instance(Beam)

/// Reads the `Attachment0` property of `Beam`.
@external(javascript, "roblox:get_option", "Attachment0")
pub fn attachment0(
  self: Instance(Beam),
) -> Option(Instance(Attachment(Unknown)))

/// Sets the `Attachment0` property of `Beam`.
@external(javascript, "roblox:set_option", "Attachment0")
pub fn set_attachment0(
  self: Instance(Beam),
  value value: Option(Instance(Attachment(sub_1))),
) -> Nil

/// Reads the `Attachment1` property of `Beam`.
@external(javascript, "roblox:get_option", "Attachment1")
pub fn attachment1(
  self: Instance(Beam),
) -> Option(Instance(Attachment(Unknown)))

/// Sets the `Attachment1` property of `Beam`.
@external(javascript, "roblox:set_option", "Attachment1")
pub fn set_attachment1(
  self: Instance(Beam),
  value value: Option(Instance(Attachment(sub_1))),
) -> Nil

/// Reads the `Brightness` property of `Beam`.
@external(javascript, "roblox:get", "Brightness")
pub fn brightness(self: Instance(Beam)) -> Float

/// Sets the `Brightness` property of `Beam`.
@external(javascript, "roblox:set", "Brightness")
pub fn set_brightness(self: Instance(Beam), value value: Float) -> Nil

/// Reads the `Color` property of `Beam`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(Beam)) -> ColorSequence

/// Sets the `Color` property of `Beam`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(self: Instance(Beam), value value: ColorSequence) -> Nil

/// Reads the `CurveSize0` property of `Beam`.
@external(javascript, "roblox:get", "CurveSize0")
pub fn curve_size0(self: Instance(Beam)) -> Float

/// Sets the `CurveSize0` property of `Beam`.
@external(javascript, "roblox:set", "CurveSize0")
pub fn set_curve_size0(self: Instance(Beam), value value: Float) -> Nil

/// Reads the `CurveSize1` property of `Beam`.
@external(javascript, "roblox:get", "CurveSize1")
pub fn curve_size1(self: Instance(Beam)) -> Float

/// Sets the `CurveSize1` property of `Beam`.
@external(javascript, "roblox:set", "CurveSize1")
pub fn set_curve_size1(self: Instance(Beam), value value: Float) -> Nil

/// Reads the `Enabled` property of `Beam`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(Beam)) -> Bool

/// Sets the `Enabled` property of `Beam`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(Beam), value value: Bool) -> Nil

/// Reads the `FaceCamera` property of `Beam`.
@external(javascript, "roblox:get", "FaceCamera")
pub fn face_camera(self: Instance(Beam)) -> Bool

/// Sets the `FaceCamera` property of `Beam`.
@external(javascript, "roblox:set", "FaceCamera")
pub fn set_face_camera(self: Instance(Beam), value value: Bool) -> Nil

/// Reads the `LightEmission` property of `Beam`.
@external(javascript, "roblox:get", "LightEmission")
pub fn light_emission(self: Instance(Beam)) -> Float

/// Sets the `LightEmission` property of `Beam`.
@external(javascript, "roblox:set", "LightEmission")
pub fn set_light_emission(self: Instance(Beam), value value: Float) -> Nil

/// Reads the `LightInfluence` property of `Beam`.
@external(javascript, "roblox:get", "LightInfluence")
pub fn light_influence(self: Instance(Beam)) -> Float

/// Sets the `LightInfluence` property of `Beam`.
@external(javascript, "roblox:set", "LightInfluence")
pub fn set_light_influence(self: Instance(Beam), value value: Float) -> Nil

/// Reads the `Segments` property of `Beam`.
@external(javascript, "roblox:get", "Segments")
pub fn segments(self: Instance(Beam)) -> Int

/// Sets the `Segments` property of `Beam`.
@external(javascript, "roblox:set", "Segments")
pub fn set_segments(self: Instance(Beam), value value: Int) -> Nil

/// Reads the `Texture` property of `Beam`.
@external(javascript, "roblox:get", "Texture")
pub fn texture(self: Instance(Beam)) -> ContentId

/// Sets the `Texture` property of `Beam`.
@external(javascript, "roblox:set", "Texture")
pub fn set_texture(self: Instance(Beam), value value: ContentId) -> Nil

/// Reads the `TextureContent` property of `Beam`.
@external(javascript, "roblox:get", "TextureContent")
pub fn texture_content(self: Instance(Beam)) -> Content

/// Sets the `TextureContent` property of `Beam`.
@external(javascript, "roblox:set", "TextureContent")
pub fn set_texture_content(self: Instance(Beam), value value: Content) -> Nil

/// Reads the `TextureLength` property of `Beam`.
@external(javascript, "roblox:get", "TextureLength")
pub fn texture_length(self: Instance(Beam)) -> Float

/// Sets the `TextureLength` property of `Beam`.
@external(javascript, "roblox:set", "TextureLength")
pub fn set_texture_length(self: Instance(Beam), value value: Float) -> Nil

/// Reads the `TextureMode` property of `Beam`.
@external(javascript, "roblox:get", "TextureMode")
pub fn texture_mode(self: Instance(Beam)) -> texture_mode.TextureMode

/// Sets the `TextureMode` property of `Beam`.
@external(javascript, "roblox:set", "TextureMode")
pub fn set_texture_mode(
  self: Instance(Beam),
  value value: texture_mode.TextureMode,
) -> Nil

/// Reads the `TextureSpeed` property of `Beam`.
@external(javascript, "roblox:get", "TextureSpeed")
pub fn texture_speed(self: Instance(Beam)) -> Float

/// Sets the `TextureSpeed` property of `Beam`.
@external(javascript, "roblox:set", "TextureSpeed")
pub fn set_texture_speed(self: Instance(Beam), value value: Float) -> Nil

/// Reads the `Transparency` property of `Beam`.
@external(javascript, "roblox:get", "Transparency")
pub fn transparency(self: Instance(Beam)) -> NumberSequence

/// Sets the `Transparency` property of `Beam`.
@external(javascript, "roblox:set", "Transparency")
pub fn set_transparency(
  self: Instance(Beam),
  value value: NumberSequence,
) -> Nil

/// Reads the `Width0` property of `Beam`.
@external(javascript, "roblox:get", "Width0")
pub fn width0(self: Instance(Beam)) -> Float

/// Sets the `Width0` property of `Beam`.
@external(javascript, "roblox:set", "Width0")
pub fn set_width0(self: Instance(Beam), value value: Float) -> Nil

/// Reads the `Width1` property of `Beam`.
@external(javascript, "roblox:get", "Width1")
pub fn width1(self: Instance(Beam)) -> Float

/// Sets the `Width1` property of `Beam`.
@external(javascript, "roblox:set", "Width1")
pub fn set_width1(self: Instance(Beam), value value: Float) -> Nil

/// Reads the `ZOffset` property of `Beam`.
@external(javascript, "roblox:get", "ZOffset")
pub fn z_offset(self: Instance(Beam)) -> Float

/// Sets the `ZOffset` property of `Beam`.
@external(javascript, "roblox:set", "ZOffset")
pub fn set_z_offset(self: Instance(Beam), value value: Float) -> Nil

/// Calls `Beam:SetTextureOffset`.
@external(javascript, "roblox:method", "SetTextureOffset")
pub fn set_texture_offset(self: Instance(Beam), offset offset: Float) -> Nil
