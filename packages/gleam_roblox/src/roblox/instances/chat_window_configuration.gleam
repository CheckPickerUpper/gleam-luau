import gleam/option.{type Option}
import roblox/enums/horizontal_alignment
import roblox/enums/text_channel_display_mode
import roblox/enums/vertical_alignment
import roblox/types.{
  type ChatWindowConfiguration, type ChatWindowMessageProperties,
  type ClassToken, type Color3, type Font, type Instance,
  type TextChatMessageProperties, type Vector2,
}

/// Class token for narrowing values to `ChatWindowConfiguration`.
pub fn class() -> ClassToken(Instance(ChatWindowConfiguration)) {
  types.class_token("ChatWindowConfiguration")
}

/// Reads the `AbsolutePosition` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "AbsolutePosition")
pub fn absolute_position(self: Instance(ChatWindowConfiguration)) -> Vector2

/// Reads the `AbsoluteSize` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "AbsoluteSize")
pub fn absolute_size(self: Instance(ChatWindowConfiguration)) -> Vector2

/// Reads the `BackgroundColor3` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "BackgroundColor3")
pub fn background_color3(self: Instance(ChatWindowConfiguration)) -> Color3

/// Sets the `BackgroundColor3` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:set", "BackgroundColor3")
pub fn set_background_color3(
  self: Instance(ChatWindowConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `BackgroundTransparency` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "BackgroundTransparency")
pub fn background_transparency(self: Instance(ChatWindowConfiguration)) -> Float

/// Sets the `BackgroundTransparency` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:set", "BackgroundTransparency")
pub fn set_background_transparency(
  self: Instance(ChatWindowConfiguration),
  value value: Float,
) -> Nil

/// Reads the `Enabled` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(ChatWindowConfiguration)) -> Bool

/// Sets the `Enabled` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(ChatWindowConfiguration),
  value value: Bool,
) -> Nil

/// Reads the `FontFace` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "FontFace")
pub fn font_face(self: Instance(ChatWindowConfiguration)) -> Font

/// Sets the `FontFace` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:set", "FontFace")
pub fn set_font_face(
  self: Instance(ChatWindowConfiguration),
  value value: Font,
) -> Nil

/// Reads the `HeightScale` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "HeightScale")
pub fn height_scale(self: Instance(ChatWindowConfiguration)) -> Float

/// Sets the `HeightScale` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:set", "HeightScale")
pub fn set_height_scale(
  self: Instance(ChatWindowConfiguration),
  value value: Float,
) -> Nil

/// Reads the `HorizontalAlignment` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "HorizontalAlignment")
pub fn horizontal_alignment(
  self: Instance(ChatWindowConfiguration),
) -> horizontal_alignment.HorizontalAlignment

/// Sets the `HorizontalAlignment` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:set", "HorizontalAlignment")
pub fn set_horizontal_alignment(
  self: Instance(ChatWindowConfiguration),
  value value: horizontal_alignment.HorizontalAlignment,
) -> Nil

/// Reads the `TextChannelDisplayMode` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "TextChannelDisplayMode")
pub fn text_channel_display_mode(
  self: Instance(ChatWindowConfiguration),
) -> text_channel_display_mode.TextChannelDisplayMode

/// Sets the `TextChannelDisplayMode` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:set", "TextChannelDisplayMode")
pub fn set_text_channel_display_mode(
  self: Instance(ChatWindowConfiguration),
  value value: text_channel_display_mode.TextChannelDisplayMode,
) -> Nil

/// Reads the `TextColor3` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "TextColor3")
pub fn text_color3(self: Instance(ChatWindowConfiguration)) -> Color3

/// Sets the `TextColor3` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:set", "TextColor3")
pub fn set_text_color3(
  self: Instance(ChatWindowConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `TextSize` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "TextSize")
pub fn text_size(self: Instance(ChatWindowConfiguration)) -> Int

/// Sets the `TextSize` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:set", "TextSize")
pub fn set_text_size(
  self: Instance(ChatWindowConfiguration),
  value value: Int,
) -> Nil

/// Reads the `TextStrokeColor3` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "TextStrokeColor3")
pub fn text_stroke_color3(self: Instance(ChatWindowConfiguration)) -> Color3

/// Sets the `TextStrokeColor3` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:set", "TextStrokeColor3")
pub fn set_text_stroke_color3(
  self: Instance(ChatWindowConfiguration),
  value value: Color3,
) -> Nil

/// Reads the `TextStrokeTransparency` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "TextStrokeTransparency")
pub fn text_stroke_transparency(
  self: Instance(ChatWindowConfiguration),
) -> Float

/// Sets the `TextStrokeTransparency` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:set", "TextStrokeTransparency")
pub fn set_text_stroke_transparency(
  self: Instance(ChatWindowConfiguration),
  value value: Float,
) -> Nil

/// Reads the `VerticalAlignment` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "VerticalAlignment")
pub fn vertical_alignment(
  self: Instance(ChatWindowConfiguration),
) -> vertical_alignment.VerticalAlignment

/// Sets the `VerticalAlignment` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:set", "VerticalAlignment")
pub fn set_vertical_alignment(
  self: Instance(ChatWindowConfiguration),
  value value: vertical_alignment.VerticalAlignment,
) -> Nil

/// Reads the `WidthScale` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:get", "WidthScale")
pub fn width_scale(self: Instance(ChatWindowConfiguration)) -> Float

/// Sets the `WidthScale` property of `ChatWindowConfiguration`.
@external(javascript, "roblox:set", "WidthScale")
pub fn set_width_scale(
  self: Instance(ChatWindowConfiguration),
  value value: Float,
) -> Nil

/// Calls `ChatWindowConfiguration:DeriveNewMessageProperties`.
@external(javascript, "roblox:method_option", "DeriveNewMessageProperties")
pub fn derive_new_message_properties(
  self: Instance(ChatWindowConfiguration),
) -> Option(Instance(TextChatMessageProperties(ChatWindowMessageProperties)))
