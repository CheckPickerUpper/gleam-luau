import roblox/types.{
  type ClassToken, type Color3, type Content, type ContentId, type Instance,
  type ShirtGraphic,
}

/// Class token for narrowing values to `ShirtGraphic`.
pub fn class() -> ClassToken(Instance(ShirtGraphic)) {
  types.class_token("ShirtGraphic")
}

/// Creates a new `ShirtGraphic` instance.
@external(javascript, "roblox:new", "ShirtGraphic")
pub fn new() -> Instance(ShirtGraphic)

/// Reads the `Color3` property of `ShirtGraphic`.
@external(javascript, "roblox:get", "Color3")
pub fn color3(self: Instance(ShirtGraphic)) -> Color3

/// Sets the `Color3` property of `ShirtGraphic`.
@external(javascript, "roblox:set", "Color3")
pub fn set_color3(self: Instance(ShirtGraphic), value value: Color3) -> Nil

/// Reads the `Graphic` property of `ShirtGraphic`.
@external(javascript, "roblox:get", "Graphic")
pub fn graphic(self: Instance(ShirtGraphic)) -> ContentId

/// Sets the `Graphic` property of `ShirtGraphic`.
@external(javascript, "roblox:set", "Graphic")
pub fn set_graphic(self: Instance(ShirtGraphic), value value: ContentId) -> Nil

/// Reads the `TextureContent` property of `ShirtGraphic`.
@external(javascript, "roblox:get", "TextureContent")
pub fn texture_content(self: Instance(ShirtGraphic)) -> Content

/// Sets the `TextureContent` property of `ShirtGraphic`.
@external(javascript, "roblox:set", "TextureContent")
pub fn set_texture_content(
  self: Instance(ShirtGraphic),
  value value: Content,
) -> Nil
