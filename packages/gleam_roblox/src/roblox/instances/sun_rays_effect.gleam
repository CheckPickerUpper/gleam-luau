import roblox/types.{
  type ClassToken, type Instance, type PostEffect, type SunRaysEffect,
}

/// Class token for narrowing values to `SunRaysEffect`.
pub fn class() -> ClassToken(Instance(PostEffect(SunRaysEffect))) {
  types.class_token("SunRaysEffect")
}

/// Creates a new `SunRaysEffect` instance.
@external(javascript, "roblox:new", "SunRaysEffect")
pub fn new() -> Instance(PostEffect(SunRaysEffect))

/// Reads the `Intensity` property of `SunRaysEffect`.
@external(javascript, "roblox:get", "Intensity")
pub fn intensity(self: Instance(PostEffect(SunRaysEffect))) -> Float

/// Sets the `Intensity` property of `SunRaysEffect`.
@external(javascript, "roblox:set", "Intensity")
pub fn set_intensity(
  self: Instance(PostEffect(SunRaysEffect)),
  value value: Float,
) -> Nil

/// Reads the `Spread` property of `SunRaysEffect`.
@external(javascript, "roblox:get", "Spread")
pub fn spread(self: Instance(PostEffect(SunRaysEffect))) -> Float

/// Sets the `Spread` property of `SunRaysEffect`.
@external(javascript, "roblox:set", "Spread")
pub fn set_spread(
  self: Instance(PostEffect(SunRaysEffect)),
  value value: Float,
) -> Nil
