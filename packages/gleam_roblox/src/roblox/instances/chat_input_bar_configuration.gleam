import gleam/option.{type Option}
import roblox/enums/key_code
import roblox/types.{
  type ChatInputBarConfiguration, type ClassToken, type Color3, type Font,
  type GuiBase2d, type GuiObject, type Instance, type TextBox, type TextChannel,
  type Vector2,
}

/// Class token for narrowing values to `ChatInputBarConfiguration`.
pub fn class() -> ClassToken(Instance(ChatInputBarConfiguration)) {
  types.class_token("ChatInputBarConfiguration")
}

/// Reads the `AbsolutePosition` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "AbsolutePosition")
pub fn absolute_position(self: Instance(ChatInputBarConfiguration)) -> Vector2

/// Reads the `AbsoluteSize` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "AbsoluteSize")
pub fn absolute_size(self: Instance(ChatInputBarConfiguration)) -> Vector2

/// Reads the `AutocompleteEnabled` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "AutocompleteEnabled")
pub fn autocomplete_enabled(self: Instance(ChatInputBarConfiguration)) -> Bool

/// Sets the `AutocompleteEnabled` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:set", "AutocompleteEnabled")
pub fn set_autocomplete_enabled(
  self: Instance(ChatInputBarConfiguration),
  value value: Bool,
) -> Nil

/// Reads the `BackgroundColor3` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "BackgroundColor3")
pub fn background_color3(self: Instance(ChatInputBarConfiguration)) -> Color3

/// Sets the `BackgroundColor3` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:set", "BackgroundColor3")
pub fn set_background_color3(
  self: Instance(ChatInputBarConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `BackgroundTransparency` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "BackgroundTransparency")
pub fn background_transparency(
  self: Instance(ChatInputBarConfiguration),
) -> Float

/// Sets the `BackgroundTransparency` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:set", "BackgroundTransparency")
pub fn set_background_transparency(
  self: Instance(ChatInputBarConfiguration),
  value value: Float,
) -> Nil

/// Reads the `Enabled` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(ChatInputBarConfiguration)) -> Bool

/// Sets the `Enabled` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(ChatInputBarConfiguration),
  value value: Bool,
) -> Nil

/// Reads the `FontFace` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "FontFace")
pub fn font_face(self: Instance(ChatInputBarConfiguration)) -> Font

/// Sets the `FontFace` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:set", "FontFace")
pub fn set_font_face(
  self: Instance(ChatInputBarConfiguration),
  value value: Font,
) -> Nil

/// Reads the `IsFocused` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "IsFocused")
pub fn is_focused(self: Instance(ChatInputBarConfiguration)) -> Bool

/// Reads the `KeyboardKeyCode` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "KeyboardKeyCode")
pub fn keyboard_key_code(
  self: Instance(ChatInputBarConfiguration),
) -> key_code.KeyCode

/// Sets the `KeyboardKeyCode` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:set", "KeyboardKeyCode")
pub fn set_keyboard_key_code(
  self: Instance(ChatInputBarConfiguration),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `PlaceholderColor3` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "PlaceholderColor3")
pub fn placeholder_color3(self: Instance(ChatInputBarConfiguration)) -> Color3

/// Sets the `PlaceholderColor3` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:set", "PlaceholderColor3")
pub fn set_placeholder_color3(
  self: Instance(ChatInputBarConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `TargetTextChannel` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get_option", "TargetTextChannel")
pub fn target_text_channel(
  self: Instance(ChatInputBarConfiguration),
) -> Option(Instance(TextChannel))

/// Sets the `TargetTextChannel` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:set_option", "TargetTextChannel")
pub fn set_target_text_channel(
  self: Instance(ChatInputBarConfiguration),
  value value: Option(Instance(TextChannel)),
) -> Nil

/// Reads the `TextBox` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get_option", "TextBox")
pub fn text_box(
  self: Instance(ChatInputBarConfiguration),
) -> Option(Instance(GuiBase2d(GuiObject(TextBox))))

/// Sets the `TextBox` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:set_option", "TextBox")
pub fn set_text_box(
  self: Instance(ChatInputBarConfiguration),
  value value: Option(Instance(GuiBase2d(GuiObject(TextBox)))),
) -> Nil

/// Reads the `TextColor3` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "TextColor3")
pub fn text_color3(self: Instance(ChatInputBarConfiguration)) -> Color3

/// Sets the `TextColor3` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:set", "TextColor3")
pub fn set_text_color3(
  self: Instance(ChatInputBarConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `TextSize` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "TextSize")
pub fn text_size(self: Instance(ChatInputBarConfiguration)) -> Int

/// Sets the `TextSize` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:set", "TextSize")
pub fn set_text_size(
  self: Instance(ChatInputBarConfiguration),
  value value: Int,
) -> Nil

/// Reads the `TextStrokeColor3` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "TextStrokeColor3")
pub fn text_stroke_color3(self: Instance(ChatInputBarConfiguration)) -> Color3

/// Sets the `TextStrokeColor3` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:set", "TextStrokeColor3")
pub fn set_text_stroke_color3(
  self: Instance(ChatInputBarConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `TextStrokeTransparency` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:get", "TextStrokeTransparency")
pub fn text_stroke_transparency(
  self: Instance(ChatInputBarConfiguration),
) -> Float

/// Sets the `TextStrokeTransparency` property of `ChatInputBarConfiguration`.
@external(javascript, "roblox:set", "TextStrokeTransparency")
pub fn set_text_stroke_transparency(
  self: Instance(ChatInputBarConfiguration),
  value value: Float,
) -> Nil
