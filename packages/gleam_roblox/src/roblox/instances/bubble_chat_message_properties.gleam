import roblox/types.{
  type BubbleChatMessageProperties, type ClassToken, type Color3, type Font,
  type Instance, type TextChatMessageProperties,
}

/// Class token for narrowing values to `BubbleChatMessageProperties`.
pub fn class() -> ClassToken(
  Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
) {
  types.class_token("BubbleChatMessageProperties")
}

/// Creates a new `BubbleChatMessageProperties` instance.
@external(javascript, "roblox:new", "BubbleChatMessageProperties")
pub fn new() -> Instance(TextChatMessageProperties(BubbleChatMessageProperties))

/// Reads the `BackgroundColor3` property of `BubbleChatMessageProperties`.
@external(javascript, "roblox:get", "BackgroundColor3")
pub fn background_color3(
  self: Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
) -> Color3

/// Sets the `BackgroundColor3` property of `BubbleChatMessageProperties`.
@external(javascript, "roblox:set", "BackgroundColor3")
pub fn set_background_color3(
  self: Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
  value value: Color3,
) -> Nil

/// Reads the `BackgroundTransparency` property of `BubbleChatMessageProperties`.
@external(javascript, "roblox:get", "BackgroundTransparency")
pub fn background_transparency(
  self: Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
) -> Float

/// Sets the `BackgroundTransparency` property of `BubbleChatMessageProperties`.
@external(javascript, "roblox:set", "BackgroundTransparency")
pub fn set_background_transparency(
  self: Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
  value value: Float,
) -> Nil

/// Reads the `FontFace` property of `BubbleChatMessageProperties`.
@external(javascript, "roblox:get", "FontFace")
pub fn font_face(
  self: Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
) -> Font

/// Sets the `FontFace` property of `BubbleChatMessageProperties`.
@external(javascript, "roblox:set", "FontFace")
pub fn set_font_face(
  self: Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
  value value: Font,
) -> Nil

/// Reads the `TailVisible` property of `BubbleChatMessageProperties`.
@external(javascript, "roblox:get", "TailVisible")
pub fn tail_visible(
  self: Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
) -> Bool

/// Sets the `TailVisible` property of `BubbleChatMessageProperties`.
@external(javascript, "roblox:set", "TailVisible")
pub fn set_tail_visible(
  self: Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
  value value: Bool,
) -> Nil

/// Reads the `TextColor3` property of `BubbleChatMessageProperties`.
@external(javascript, "roblox:get", "TextColor3")
pub fn text_color3(
  self: Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
) -> Color3

/// Sets the `TextColor3` property of `BubbleChatMessageProperties`.
@external(javascript, "roblox:set", "TextColor3")
pub fn set_text_color3(
  self: Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
  value value: Color3,
) -> Nil

/// Reads the `TextSize` property of `BubbleChatMessageProperties`.
@external(javascript, "roblox:get", "TextSize")
pub fn text_size(
  self: Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
) -> Int

/// Sets the `TextSize` property of `BubbleChatMessageProperties`.
@external(javascript, "roblox:set", "TextSize")
pub fn set_text_size(
  self: Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
  value value: Int,
) -> Nil
