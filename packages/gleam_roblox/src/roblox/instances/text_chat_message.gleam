import gleam/option.{type Option}
import roblox/enums/text_chat_message_status
import roblox/types.{
  type BubbleChatMessageProperties, type ChatWindowMessageProperties,
  type ClassToken, type DateTime, type Instance, type TextChannel,
  type TextChatMessage, type TextChatMessageProperties, type TextSource,
}

/// Class token for narrowing values to `TextChatMessage`.
pub fn class() -> ClassToken(Instance(TextChatMessage)) {
  types.class_token("TextChatMessage")
}

/// Reads the `BubbleChatMessageProperties` property of `TextChatMessage`.
@external(javascript, "roblox:get_option", "BubbleChatMessageProperties")
pub fn bubble_chat_message_properties(
  self: Instance(TextChatMessage),
) -> Option(Instance(TextChatMessageProperties(BubbleChatMessageProperties)))

/// Sets the `BubbleChatMessageProperties` property of `TextChatMessage`.
@external(javascript, "roblox:set_option", "BubbleChatMessageProperties")
pub fn set_bubble_chat_message_properties(
  self: Instance(TextChatMessage),
  value value: Option(
    Instance(TextChatMessageProperties(BubbleChatMessageProperties)),
  ),
) -> Nil

/// Reads the `ChatWindowMessageProperties` property of `TextChatMessage`.
@external(javascript, "roblox:get_option", "ChatWindowMessageProperties")
pub fn chat_window_message_properties(
  self: Instance(TextChatMessage),
) -> Option(Instance(TextChatMessageProperties(ChatWindowMessageProperties)))

/// Sets the `ChatWindowMessageProperties` property of `TextChatMessage`.
@external(javascript, "roblox:set_option", "ChatWindowMessageProperties")
pub fn set_chat_window_message_properties(
  self: Instance(TextChatMessage),
  value value: Option(
    Instance(TextChatMessageProperties(ChatWindowMessageProperties)),
  ),
) -> Nil

/// Reads the `MessageId` property of `TextChatMessage`.
@external(javascript, "roblox:get", "MessageId")
pub fn message_id(self: Instance(TextChatMessage)) -> String

/// Sets the `MessageId` property of `TextChatMessage`.
@external(javascript, "roblox:set", "MessageId")
pub fn set_message_id(
  self: Instance(TextChatMessage),
  value value: String,
) -> Nil

/// Reads the `Metadata` property of `TextChatMessage`.
@external(javascript, "roblox:get", "Metadata")
pub fn metadata(self: Instance(TextChatMessage)) -> String

/// Sets the `Metadata` property of `TextChatMessage`.
@external(javascript, "roblox:set", "Metadata")
pub fn set_metadata(self: Instance(TextChatMessage), value value: String) -> Nil

/// Reads the `PrefixText` property of `TextChatMessage`.
@external(javascript, "roblox:get", "PrefixText")
pub fn prefix_text(self: Instance(TextChatMessage)) -> String

/// Sets the `PrefixText` property of `TextChatMessage`.
@external(javascript, "roblox:set", "PrefixText")
pub fn set_prefix_text(
  self: Instance(TextChatMessage),
  value value: String,
) -> Nil

/// Reads the `Status` property of `TextChatMessage`.
@external(javascript, "roblox:get", "Status")
pub fn status(
  self: Instance(TextChatMessage),
) -> text_chat_message_status.TextChatMessageStatus

/// Sets the `Status` property of `TextChatMessage`.
@external(javascript, "roblox:set", "Status")
pub fn set_status(
  self: Instance(TextChatMessage),
  value value: text_chat_message_status.TextChatMessageStatus,
) -> Nil

/// Reads the `Text` property of `TextChatMessage`.
@external(javascript, "roblox:get", "Text")
pub fn text(self: Instance(TextChatMessage)) -> String

/// Sets the `Text` property of `TextChatMessage`.
@external(javascript, "roblox:set", "Text")
pub fn set_text(self: Instance(TextChatMessage), value value: String) -> Nil

/// Reads the `TextChannel` property of `TextChatMessage`.
@external(javascript, "roblox:get_option", "TextChannel")
pub fn text_channel(
  self: Instance(TextChatMessage),
) -> Option(Instance(TextChannel))

/// Sets the `TextChannel` property of `TextChatMessage`.
@external(javascript, "roblox:set_option", "TextChannel")
pub fn set_text_channel(
  self: Instance(TextChatMessage),
  value value: Option(Instance(TextChannel)),
) -> Nil

/// Reads the `TextSource` property of `TextChatMessage`.
@external(javascript, "roblox:get_option", "TextSource")
pub fn text_source(
  self: Instance(TextChatMessage),
) -> Option(Instance(TextSource))

/// Sets the `TextSource` property of `TextChatMessage`.
@external(javascript, "roblox:set_option", "TextSource")
pub fn set_text_source(
  self: Instance(TextChatMessage),
  value value: Option(Instance(TextSource)),
) -> Nil

/// Reads the `Timestamp` property of `TextChatMessage`.
@external(javascript, "roblox:get", "Timestamp")
pub fn timestamp(self: Instance(TextChatMessage)) -> DateTime

/// Sets the `Timestamp` property of `TextChatMessage`.
@external(javascript, "roblox:set", "Timestamp")
pub fn set_timestamp(
  self: Instance(TextChatMessage),
  value value: DateTime,
) -> Nil

/// Reads the `Translation` property of `TextChatMessage`.
@external(javascript, "roblox:get", "Translation")
pub fn translation(self: Instance(TextChatMessage)) -> String

/// Sets the `Translation` property of `TextChatMessage`.
@external(javascript, "roblox:set", "Translation")
pub fn set_translation(
  self: Instance(TextChatMessage),
  value value: String,
) -> Nil
