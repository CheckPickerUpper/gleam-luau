import roblox/types.{
  type Animation, type ClassToken, type Content, type ContentId, type Instance,
}

/// Class token for narrowing values to `Animation`.
pub fn class() -> ClassToken(Instance(Animation)) {
  types.class_token("Animation")
}

/// Creates a new `Animation` instance.
@external(javascript, "roblox:new", "Animation")
pub fn new() -> Instance(Animation)

/// Reads the `AnimationContent` property of `Animation`.
@external(javascript, "roblox:get", "AnimationContent")
pub fn animation_content(self: Instance(Animation)) -> Content

/// Sets the `AnimationContent` property of `Animation`.
@external(javascript, "roblox:set", "AnimationContent")
pub fn set_animation_content(
  self: Instance(Animation),
  value value: Content,
) -> Nil

/// Reads the `AnimationId` property of `Animation`.
@external(javascript, "roblox:get", "AnimationId")
pub fn animation_id(self: Instance(Animation)) -> ContentId

/// Sets the `AnimationId` property of `Animation`.
@external(javascript, "roblox:set", "AnimationId")
pub fn set_animation_id(
  self: Instance(Animation),
  value value: ContentId,
) -> Nil
