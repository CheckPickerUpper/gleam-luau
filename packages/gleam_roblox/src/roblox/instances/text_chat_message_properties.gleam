import roblox/types.{
  type ClassToken, type Exact, type Instance, type TextChatMessageProperties,
  type Unknown,
}

/// Class token for narrowing values to `TextChatMessageProperties`.
pub fn class() -> ClassToken(Instance(TextChatMessageProperties(Unknown))) {
  types.class_token("TextChatMessageProperties")
}

/// Creates a new `TextChatMessageProperties` instance.
@external(javascript, "roblox:new", "TextChatMessageProperties")
pub fn new() -> Instance(TextChatMessageProperties(Exact))

/// Reads the `PrefixText` property of `TextChatMessageProperties`.
@external(javascript, "roblox:get", "PrefixText")
pub fn prefix_text(self: Instance(TextChatMessageProperties(sub))) -> String

/// Sets the `PrefixText` property of `TextChatMessageProperties`.
@external(javascript, "roblox:set", "PrefixText")
pub fn set_prefix_text(
  self: Instance(TextChatMessageProperties(sub)),
  value value: String,
) -> Nil

/// Reads the `Text` property of `TextChatMessageProperties`.
@external(javascript, "roblox:get", "Text")
pub fn text(self: Instance(TextChatMessageProperties(sub))) -> String

/// Sets the `Text` property of `TextChatMessageProperties`.
@external(javascript, "roblox:set", "Text")
pub fn set_text(
  self: Instance(TextChatMessageProperties(sub)),
  value value: String,
) -> Nil

/// Reads the `Translation` property of `TextChatMessageProperties`.
@external(javascript, "roblox:get", "Translation")
pub fn translation(self: Instance(TextChatMessageProperties(sub))) -> String

/// Sets the `Translation` property of `TextChatMessageProperties`.
@external(javascript, "roblox:set", "Translation")
pub fn set_translation(
  self: Instance(TextChatMessageProperties(sub)),
  value value: String,
) -> Nil
