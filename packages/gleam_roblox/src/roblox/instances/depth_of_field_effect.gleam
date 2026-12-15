import roblox/types.{
  type ClassToken, type DepthOfFieldEffect, type Instance, type PostEffect,
}

/// Class token for narrowing values to `DepthOfFieldEffect`.
pub fn class() -> ClassToken(Instance(PostEffect(DepthOfFieldEffect))) {
  types.class_token("DepthOfFieldEffect")
}

/// Creates a new `DepthOfFieldEffect` instance.
@external(javascript, "roblox:new", "DepthOfFieldEffect")
pub fn new() -> Instance(PostEffect(DepthOfFieldEffect))

/// Reads the `FarIntensity` property of `DepthOfFieldEffect`.
@external(javascript, "roblox:get", "FarIntensity")
pub fn far_intensity(self: Instance(PostEffect(DepthOfFieldEffect))) -> Float

/// Sets the `FarIntensity` property of `DepthOfFieldEffect`.
@external(javascript, "roblox:set", "FarIntensity")
pub fn set_far_intensity(
  self: Instance(PostEffect(DepthOfFieldEffect)),
  value value: Float,
) -> Nil

/// Reads the `FocusDistance` property of `DepthOfFieldEffect`.
@external(javascript, "roblox:get", "FocusDistance")
pub fn focus_distance(self: Instance(PostEffect(DepthOfFieldEffect))) -> Float

/// Sets the `FocusDistance` property of `DepthOfFieldEffect`.
@external(javascript, "roblox:set", "FocusDistance")
pub fn set_focus_distance(
  self: Instance(PostEffect(DepthOfFieldEffect)),
  value value: Float,
) -> Nil

/// Reads the `InFocusRadius` property of `DepthOfFieldEffect`.
@external(javascript, "roblox:get", "InFocusRadius")
pub fn in_focus_radius(self: Instance(PostEffect(DepthOfFieldEffect))) -> Float

/// Sets the `InFocusRadius` property of `DepthOfFieldEffect`.
@external(javascript, "roblox:set", "InFocusRadius")
pub fn set_in_focus_radius(
  self: Instance(PostEffect(DepthOfFieldEffect)),
  value value: Float,
) -> Nil

/// Reads the `NearIntensity` property of `DepthOfFieldEffect`.
@external(javascript, "roblox:get", "NearIntensity")
pub fn near_intensity(self: Instance(PostEffect(DepthOfFieldEffect))) -> Float

/// Sets the `NearIntensity` property of `DepthOfFieldEffect`.
@external(javascript, "roblox:set", "NearIntensity")
pub fn set_near_intensity(
  self: Instance(PostEffect(DepthOfFieldEffect)),
  value value: Float,
) -> Nil
