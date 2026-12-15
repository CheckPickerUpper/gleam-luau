import roblox/types.{
  type BackpackItem, type ClassToken, type Content, type ContentId,
  type Instance, type Model, type PVInstance, type Unknown,
}

/// Class token for narrowing values to `BackpackItem`.
pub fn class() -> ClassToken(Instance(PVInstance(Model(BackpackItem(Unknown))))) {
  types.class_token("BackpackItem")
}

/// Reads the `TextureContent` property of `BackpackItem`.
@external(javascript, "roblox:get", "TextureContent")
pub fn texture_content(
  self: Instance(PVInstance(Model(BackpackItem(sub)))),
) -> Content

/// Sets the `TextureContent` property of `BackpackItem`.
@external(javascript, "roblox:set", "TextureContent")
pub fn set_texture_content(
  self: Instance(PVInstance(Model(BackpackItem(sub)))),
  value value: Content,
) -> Nil

/// Reads the `TextureId` property of `BackpackItem`.
@external(javascript, "roblox:get", "TextureId")
pub fn texture_id(
  self: Instance(PVInstance(Model(BackpackItem(sub)))),
) -> ContentId

/// Sets the `TextureId` property of `BackpackItem`.
@external(javascript, "roblox:set", "TextureId")
pub fn set_texture_id(
  self: Instance(PVInstance(Model(BackpackItem(sub)))),
  value value: ContentId,
) -> Nil
