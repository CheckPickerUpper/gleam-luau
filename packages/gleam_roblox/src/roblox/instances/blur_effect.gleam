import roblox/types.{
  type BlurEffect, type ClassToken, type Instance, type PostEffect,
}

/// Class token for narrowing values to `BlurEffect`.
pub fn class() -> ClassToken(Instance(PostEffect(BlurEffect))) {
  types.class_token("BlurEffect")
}

/// Creates a new `BlurEffect` instance.
@external(javascript, "roblox:new", "BlurEffect")
pub fn new() -> Instance(PostEffect(BlurEffect))

/// Reads the `Size` property of `BlurEffect`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Instance(PostEffect(BlurEffect))) -> Float

/// Sets the `Size` property of `BlurEffect`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(
  self: Instance(PostEffect(BlurEffect)),
  value value: Float,
) -> Nil
