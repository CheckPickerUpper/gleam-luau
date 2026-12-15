import roblox/types.{
  type BloomEffect, type ClassToken, type Instance, type PostEffect,
}

/// Class token for narrowing values to `BloomEffect`.
pub fn class() -> ClassToken(Instance(PostEffect(BloomEffect))) {
  types.class_token("BloomEffect")
}

/// Creates a new `BloomEffect` instance.
@external(javascript, "roblox:new", "BloomEffect")
pub fn new() -> Instance(PostEffect(BloomEffect))

/// Reads the `Intensity` property of `BloomEffect`.
@external(javascript, "roblox:get", "Intensity")
pub fn intensity(self: Instance(PostEffect(BloomEffect))) -> Float

/// Sets the `Intensity` property of `BloomEffect`.
@external(javascript, "roblox:set", "Intensity")
pub fn set_intensity(
  self: Instance(PostEffect(BloomEffect)),
  value value: Float,
) -> Nil

/// Reads the `Size` property of `BloomEffect`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Instance(PostEffect(BloomEffect))) -> Float

/// Sets the `Size` property of `BloomEffect`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(
  self: Instance(PostEffect(BloomEffect)),
  value value: Float,
) -> Nil

/// Reads the `Threshold` property of `BloomEffect`.
@external(javascript, "roblox:get", "Threshold")
pub fn threshold(self: Instance(PostEffect(BloomEffect))) -> Float

/// Sets the `Threshold` property of `BloomEffect`.
@external(javascript, "roblox:set", "Threshold")
pub fn set_threshold(
  self: Instance(PostEffect(BloomEffect)),
  value value: Float,
) -> Nil
