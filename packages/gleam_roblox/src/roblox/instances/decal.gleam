import roblox/enums/resampler_mode
import roblox/types.{
  type ClassToken, type Color3, type Content, type ContentId, type Decal,
  type Exact, type FaceInstance, type Instance, type Unknown, type Vector2,
}

/// Class token for narrowing values to `Decal`.
pub fn class() -> ClassToken(Instance(FaceInstance(Decal(Unknown)))) {
  types.class_token("Decal")
}

/// Creates a new `Decal` instance.
@external(javascript, "roblox:new", "Decal")
pub fn new() -> Instance(FaceInstance(Decal(Exact)))

/// Reads the `AutoLocalize` property of `Decal`.
@external(javascript, "roblox:get", "AutoLocalize")
pub fn auto_localize(self: Instance(FaceInstance(Decal(sub)))) -> Bool

/// Sets the `AutoLocalize` property of `Decal`.
@external(javascript, "roblox:set", "AutoLocalize")
pub fn set_auto_localize(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Bool,
) -> Nil

/// Reads the `Color3` property of `Decal`.
@external(javascript, "roblox:get", "Color3")
pub fn color3(self: Instance(FaceInstance(Decal(sub)))) -> Color3

/// Sets the `Color3` property of `Decal`.
@external(javascript, "roblox:set", "Color3")
pub fn set_color3(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Color3,
) -> Nil

/// Reads the `ColorMap` property of `Decal`.
@external(javascript, "roblox:get", "ColorMap")
pub fn color_map(self: Instance(FaceInstance(Decal(sub)))) -> ContentId

/// Sets the `ColorMap` property of `Decal`.
@external(javascript, "roblox:set", "ColorMap")
pub fn set_color_map(
  self: Instance(FaceInstance(Decal(sub))),
  value value: ContentId,
) -> Nil

/// Reads the `ColorMapContent` property of `Decal`.
@external(javascript, "roblox:get", "ColorMapContent")
pub fn color_map_content(self: Instance(FaceInstance(Decal(sub)))) -> Content

/// Sets the `ColorMapContent` property of `Decal`.
@external(javascript, "roblox:set", "ColorMapContent")
pub fn set_color_map_content(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Content,
) -> Nil

/// Reads the `EmissiveMaskContent` property of `Decal`.
@external(javascript, "roblox:get", "EmissiveMaskContent")
pub fn emissive_mask_content(
  self: Instance(FaceInstance(Decal(sub))),
) -> Content

/// Sets the `EmissiveMaskContent` property of `Decal`.
@external(javascript, "roblox:set", "EmissiveMaskContent")
pub fn set_emissive_mask_content(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Content,
) -> Nil

/// Reads the `EmissiveStrength` property of `Decal`.
@external(javascript, "roblox:get", "EmissiveStrength")
pub fn emissive_strength(self: Instance(FaceInstance(Decal(sub)))) -> Float

/// Sets the `EmissiveStrength` property of `Decal`.
@external(javascript, "roblox:set", "EmissiveStrength")
pub fn set_emissive_strength(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Float,
) -> Nil

/// Reads the `EmissiveTint` property of `Decal`.
@external(javascript, "roblox:get", "EmissiveTint")
pub fn emissive_tint(self: Instance(FaceInstance(Decal(sub)))) -> Color3

/// Sets the `EmissiveTint` property of `Decal`.
@external(javascript, "roblox:set", "EmissiveTint")
pub fn set_emissive_tint(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Color3,
) -> Nil

/// Reads the `MetalnessMapContent` property of `Decal`.
@external(javascript, "roblox:get", "MetalnessMapContent")
pub fn metalness_map_content(
  self: Instance(FaceInstance(Decal(sub))),
) -> Content

/// Sets the `MetalnessMapContent` property of `Decal`.
@external(javascript, "roblox:set", "MetalnessMapContent")
pub fn set_metalness_map_content(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Content,
) -> Nil

/// Reads the `NormalMapContent` property of `Decal`.
@external(javascript, "roblox:get", "NormalMapContent")
pub fn normal_map_content(self: Instance(FaceInstance(Decal(sub)))) -> Content

/// Sets the `NormalMapContent` property of `Decal`.
@external(javascript, "roblox:set", "NormalMapContent")
pub fn set_normal_map_content(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Content,
) -> Nil

/// Reads the `ResampleMode` property of `Decal`.
@external(javascript, "roblox:get", "ResampleMode")
pub fn resample_mode(
  self: Instance(FaceInstance(Decal(sub))),
) -> resampler_mode.ResamplerMode

/// Sets the `ResampleMode` property of `Decal`.
@external(javascript, "roblox:set", "ResampleMode")
pub fn set_resample_mode(
  self: Instance(FaceInstance(Decal(sub))),
  value value: resampler_mode.ResamplerMode,
) -> Nil

/// Reads the `Rotation` property of `Decal`.
@external(javascript, "roblox:get", "Rotation")
pub fn rotation(self: Instance(FaceInstance(Decal(sub)))) -> Float

/// Sets the `Rotation` property of `Decal`.
@external(javascript, "roblox:set", "Rotation")
pub fn set_rotation(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Float,
) -> Nil

/// Reads the `RoughnessMapContent` property of `Decal`.
@external(javascript, "roblox:get", "RoughnessMapContent")
pub fn roughness_map_content(
  self: Instance(FaceInstance(Decal(sub))),
) -> Content

/// Sets the `RoughnessMapContent` property of `Decal`.
@external(javascript, "roblox:set", "RoughnessMapContent")
pub fn set_roughness_map_content(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Content,
) -> Nil

/// Reads the `Texture` property of `Decal`.
@external(javascript, "roblox:get", "Texture")
pub fn texture(self: Instance(FaceInstance(Decal(sub)))) -> ContentId

/// Sets the `Texture` property of `Decal`.
@external(javascript, "roblox:set", "Texture")
pub fn set_texture(
  self: Instance(FaceInstance(Decal(sub))),
  value value: ContentId,
) -> Nil

/// Reads the `TextureContent` property of `Decal`.
@external(javascript, "roblox:get", "TextureContent")
pub fn texture_content(self: Instance(FaceInstance(Decal(sub)))) -> Content

/// Sets the `TextureContent` property of `Decal`.
@external(javascript, "roblox:set", "TextureContent")
pub fn set_texture_content(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Content,
) -> Nil

/// Reads the `Transparency` property of `Decal`.
@external(javascript, "roblox:get", "Transparency")
pub fn transparency(self: Instance(FaceInstance(Decal(sub)))) -> Float

/// Sets the `Transparency` property of `Decal`.
@external(javascript, "roblox:set", "Transparency")
pub fn set_transparency(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Float,
) -> Nil

/// Reads the `UVOffset` property of `Decal`.
@external(javascript, "roblox:get", "UVOffset")
pub fn uv_offset(self: Instance(FaceInstance(Decal(sub)))) -> Vector2

/// Sets the `UVOffset` property of `Decal`.
@external(javascript, "roblox:set", "UVOffset")
pub fn set_uv_offset(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Vector2,
) -> Nil

/// Reads the `UVScale` property of `Decal`.
@external(javascript, "roblox:get", "UVScale")
pub fn uv_scale(self: Instance(FaceInstance(Decal(sub)))) -> Vector2

/// Sets the `UVScale` property of `Decal`.
@external(javascript, "roblox:set", "UVScale")
pub fn set_uv_scale(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Vector2,
) -> Nil

/// Reads the `ZIndex` property of `Decal`.
@external(javascript, "roblox:get", "ZIndex")
pub fn z_index(self: Instance(FaceInstance(Decal(sub)))) -> Int

/// Sets the `ZIndex` property of `Decal`.
@external(javascript, "roblox:set", "ZIndex")
pub fn set_z_index(
  self: Instance(FaceInstance(Decal(sub))),
  value value: Int,
) -> Nil
