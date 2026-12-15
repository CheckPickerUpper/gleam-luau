import roblox/types.{
  type ClassToken, type Font, type GetTextBoundsParams, type Instance,
}

/// Class token for narrowing values to `GetTextBoundsParams`.
pub fn class() -> ClassToken(Instance(GetTextBoundsParams)) {
  types.class_token("GetTextBoundsParams")
}

/// Creates a new `GetTextBoundsParams` instance.
@external(javascript, "roblox:new", "GetTextBoundsParams")
pub fn new() -> Instance(GetTextBoundsParams)

/// Reads the `Font` property of `GetTextBoundsParams`.
@external(javascript, "roblox:get", "Font")
pub fn font(self: Instance(GetTextBoundsParams)) -> Font

/// Sets the `Font` property of `GetTextBoundsParams`.
@external(javascript, "roblox:set", "Font")
pub fn set_font(self: Instance(GetTextBoundsParams), value value: Font) -> Nil

/// Reads the `RichText` property of `GetTextBoundsParams`.
@external(javascript, "roblox:get", "RichText")
pub fn rich_text(self: Instance(GetTextBoundsParams)) -> Bool

/// Sets the `RichText` property of `GetTextBoundsParams`.
@external(javascript, "roblox:set", "RichText")
pub fn set_rich_text(
  self: Instance(GetTextBoundsParams),
  value value: Bool,
) -> Nil

/// Reads the `Size` property of `GetTextBoundsParams`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Instance(GetTextBoundsParams)) -> Float

/// Sets the `Size` property of `GetTextBoundsParams`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(self: Instance(GetTextBoundsParams), value value: Float) -> Nil

/// Reads the `Text` property of `GetTextBoundsParams`.
@external(javascript, "roblox:get", "Text")
pub fn text(self: Instance(GetTextBoundsParams)) -> String

/// Sets the `Text` property of `GetTextBoundsParams`.
@external(javascript, "roblox:set", "Text")
pub fn set_text(self: Instance(GetTextBoundsParams), value value: String) -> Nil

/// Reads the `Width` property of `GetTextBoundsParams`.
@external(javascript, "roblox:get", "Width")
pub fn width(self: Instance(GetTextBoundsParams)) -> Float

/// Sets the `Width` property of `GetTextBoundsParams`.
@external(javascript, "roblox:set", "Width")
pub fn set_width(self: Instance(GetTextBoundsParams), value value: Float) -> Nil
