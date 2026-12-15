import roblox/enums/alpha_mode
import roblox/enums/resampler_mode
import roblox/types.{
  type ClassToken, type Color3, type Content, type Instance,
  type SurfaceAppearance,
}

/// Class token for narrowing values to `SurfaceAppearance`.
pub fn class() -> ClassToken(Instance(SurfaceAppearance)) {
  types.class_token("SurfaceAppearance")
}

/// Creates a new `SurfaceAppearance` instance.
@external(javascript, "roblox:new", "SurfaceAppearance")
pub fn new() -> Instance(SurfaceAppearance)

/// Reads the `AlphaMode` property of `SurfaceAppearance`.
@external(javascript, "roblox:get", "AlphaMode")
pub fn alpha_mode(self: Instance(SurfaceAppearance)) -> alpha_mode.AlphaMode

/// Sets the `AlphaMode` property of `SurfaceAppearance`.
@external(javascript, "roblox:set", "AlphaMode")
pub fn set_alpha_mode(
  self: Instance(SurfaceAppearance),
  value value: alpha_mode.AlphaMode,
) -> Nil

/// Reads the `Color` property of `SurfaceAppearance`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(SurfaceAppearance)) -> Color3

/// Sets the `Color` property of `SurfaceAppearance`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(self: Instance(SurfaceAppearance), value value: Color3) -> Nil

/// Reads the `ColorMapContent` property of `SurfaceAppearance`.
@external(javascript, "roblox:get", "ColorMapContent")
pub fn color_map_content(self: Instance(SurfaceAppearance)) -> Content

/// Reads the `EmissiveMaskContent` property of `SurfaceAppearance`.
@external(javascript, "roblox:get", "EmissiveMaskContent")
pub fn emissive_mask_content(self: Instance(SurfaceAppearance)) -> Content

/// Reads the `EmissiveStrength` property of `SurfaceAppearance`.
@external(javascript, "roblox:get", "EmissiveStrength")
pub fn emissive_strength(self: Instance(SurfaceAppearance)) -> Float

/// Sets the `EmissiveStrength` property of `SurfaceAppearance`.
@external(javascript, "roblox:set", "EmissiveStrength")
pub fn set_emissive_strength(
  self: Instance(SurfaceAppearance),
  value value: Float,
) -> Nil

/// Reads the `EmissiveTint` property of `SurfaceAppearance`.
@external(javascript, "roblox:get", "EmissiveTint")
pub fn emissive_tint(self: Instance(SurfaceAppearance)) -> Color3

/// Sets the `EmissiveTint` property of `SurfaceAppearance`.
@external(javascript, "roblox:set", "EmissiveTint")
pub fn set_emissive_tint(
  self: Instance(SurfaceAppearance),
  value value: Color3,
) -> Nil

/// Reads the `MetalnessMapContent` property of `SurfaceAppearance`.
@external(javascript, "roblox:get", "MetalnessMapContent")
pub fn metalness_map_content(self: Instance(SurfaceAppearance)) -> Content

/// Reads the `NormalMapContent` property of `SurfaceAppearance`.
@external(javascript, "roblox:get", "NormalMapContent")
pub fn normal_map_content(self: Instance(SurfaceAppearance)) -> Content

/// Reads the `ResampleMode` property of `SurfaceAppearance`.
@external(javascript, "roblox:get", "ResampleMode")
pub fn resample_mode(
  self: Instance(SurfaceAppearance),
) -> resampler_mode.ResamplerMode

/// Sets the `ResampleMode` property of `SurfaceAppearance`.
@external(javascript, "roblox:set", "ResampleMode")
pub fn set_resample_mode(
  self: Instance(SurfaceAppearance),
  value value: resampler_mode.ResamplerMode,
) -> Nil

/// Reads the `RoughnessMapContent` property of `SurfaceAppearance`.
@external(javascript, "roblox:get", "RoughnessMapContent")
pub fn roughness_map_content(self: Instance(SurfaceAppearance)) -> Content

/// Reads the `SurfaceSlot` property of `SurfaceAppearance`.
@external(javascript, "roblox:get", "SurfaceSlot")
pub fn surface_slot(self: Instance(SurfaceAppearance)) -> Int

/// Sets the `SurfaceSlot` property of `SurfaceAppearance`.
@external(javascript, "roblox:set", "SurfaceSlot")
pub fn set_surface_slot(
  self: Instance(SurfaceAppearance),
  value value: Int,
) -> Nil
