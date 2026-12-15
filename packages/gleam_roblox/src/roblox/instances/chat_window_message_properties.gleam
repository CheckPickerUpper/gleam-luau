import gleam/option.{type Option}
import roblox/types.{
  type ChatWindowMessageProperties, type ClassToken, type Color3, type Font,
  type Instance, type TextChatMessageProperties,
}

/// Class token for narrowing values to `ChatWindowMessageProperties`.
pub fn class() -> ClassToken(
  Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
) {
  types.class_token("ChatWindowMessageProperties")
}

/// Reads the `FontFace` property of `ChatWindowMessageProperties`.
@external(javascript, "roblox:get", "FontFace")
pub fn font_face(
  self: Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
) -> Font

/// Sets the `FontFace` property of `ChatWindowMessageProperties`.
@external(javascript, "roblox:set", "FontFace")
pub fn set_font_face(
  self: Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
  value value: Font,
) -> Nil

/// Reads the `PrefixTextProperties` property of `ChatWindowMessageProperties`.
@external(javascript, "roblox:get_option", "PrefixTextProperties")
pub fn prefix_text_properties(
  self: Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
) -> Option(Instance(TextChatMessageProperties(ChatWindowMessageProperties)))

/// Sets the `PrefixTextProperties` property of `ChatWindowMessageProperties`.
@external(javascript, "roblox:set_option", "PrefixTextProperties")
pub fn set_prefix_text_properties(
  self: Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
  value value: Option(
    Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
  ),
) -> Nil

/// Reads the `TextColor3` property of `ChatWindowMessageProperties`.
@external(javascript, "roblox:get", "TextColor3")
pub fn text_color3(
  self: Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
) -> Color3

/// Sets the `TextColor3` property of `ChatWindowMessageProperties`.
@external(javascript, "roblox:set", "TextColor3")
pub fn set_text_color3(
  self: Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
  value value: Color3,
) -> Nil

/// Reads the `TextSize` property of `ChatWindowMessageProperties`.
@external(javascript, "roblox:get", "TextSize")
pub fn text_size(
  self: Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
) -> Int

/// Sets the `TextSize` property of `ChatWindowMessageProperties`.
@external(javascript, "roblox:set", "TextSize")
pub fn set_text_size(
  self: Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
  value value: Int,
) -> Nil

/// Reads the `TextStrokeColor3` property of `ChatWindowMessageProperties`.
@external(javascript, "roblox:get", "TextStrokeColor3")
pub fn text_stroke_color3(
  self: Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
) -> Color3

/// Sets the `TextStrokeColor3` property of `ChatWindowMessageProperties`.
@external(javascript, "roblox:set", "TextStrokeColor3")
pub fn set_text_stroke_color3(
  self: Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
  value value: Color3,
) -> Nil

/// Reads the `TextStrokeTransparency` property of `ChatWindowMessageProperties`.
@external(javascript, "roblox:get", "TextStrokeTransparency")
pub fn text_stroke_transparency(
  self: Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
) -> Float

/// Sets the `TextStrokeTransparency` property of `ChatWindowMessageProperties`.
@external(javascript, "roblox:set", "TextStrokeTransparency")
pub fn set_text_stroke_transparency(
  self: Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
  value value: Float,
) -> Nil
