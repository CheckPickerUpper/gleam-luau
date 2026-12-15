import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Font, type GuiBase2d, type GuiObject, type Instance,
  type TextChannel, type TextChannelWindow,
}

/// Class token for narrowing values to `TextChannelWindow`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(TextChannelWindow)))) {
  types.class_token("TextChannelWindow")
}

/// Creates a new `TextChannelWindow` instance.
@external(javascript, "roblox:new", "TextChannelWindow")
pub fn new() -> Instance(GuiBase2d(GuiObject(TextChannelWindow)))

/// Reads the `FontFace` property of `TextChannelWindow`.
@external(javascript, "roblox:get", "FontFace")
pub fn font_face(
  self: Instance(GuiBase2d(GuiObject(TextChannelWindow))),
) -> Font

/// Sets the `FontFace` property of `TextChannelWindow`.
@external(javascript, "roblox:set", "FontFace")
pub fn set_font_face(
  self: Instance(GuiBase2d(GuiObject(TextChannelWindow))),
  value value: Font,
) -> Nil

/// Reads the `ShowAvatars` property of `TextChannelWindow`.
@external(javascript, "roblox:get", "ShowAvatars")
pub fn show_avatars(
  self: Instance(GuiBase2d(GuiObject(TextChannelWindow))),
) -> Bool

/// Sets the `ShowAvatars` property of `TextChannelWindow`.
@external(javascript, "roblox:set", "ShowAvatars")
pub fn set_show_avatars(
  self: Instance(GuiBase2d(GuiObject(TextChannelWindow))),
  value value: Bool,
) -> Nil

/// Reads the `Target` property of `TextChannelWindow`.
@external(javascript, "roblox:get_option", "Target")
pub fn target(
  self: Instance(GuiBase2d(GuiObject(TextChannelWindow))),
) -> Option(Instance(TextChannel))

/// Sets the `Target` property of `TextChannelWindow`.
@external(javascript, "roblox:set_option", "Target")
pub fn set_target(
  self: Instance(GuiBase2d(GuiObject(TextChannelWindow))),
  value value: Option(Instance(TextChannel)),
) -> Nil

/// Reads the `UseDefaultFont` property of `TextChannelWindow`.
@external(javascript, "roblox:get", "UseDefaultFont")
pub fn use_default_font(
  self: Instance(GuiBase2d(GuiObject(TextChannelWindow))),
) -> Bool

/// Sets the `UseDefaultFont` property of `TextChannelWindow`.
@external(javascript, "roblox:set", "UseDefaultFont")
pub fn set_use_default_font(
  self: Instance(GuiBase2d(GuiObject(TextChannelWindow))),
  value value: Bool,
) -> Nil
