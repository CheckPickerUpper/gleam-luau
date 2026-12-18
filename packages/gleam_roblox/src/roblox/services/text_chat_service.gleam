import roblox/enums/chat_version
import roblox/types.{
  type Array, type ClassToken, type Connection, type Instance,
  type TextChatMessage, type TextChatService, type Unknown, type User,
  type Variant, type Yield,
}

/// Class token for narrowing values to `TextChatService`.
pub fn class() -> ClassToken(Instance(TextChatService)) {
  types.class_token("TextChatService")
}

/// Returns the `TextChatService` singleton service.
@external(javascript, "roblox:service", "TextChatService")
pub fn service() -> Instance(TextChatService)

/// Reads the `ChatTranslationEnabled` property of `TextChatService`.
@external(javascript, "roblox:get", "ChatTranslationEnabled")
pub fn chat_translation_enabled(self: Instance(TextChatService)) -> Bool

/// Sets the `ChatTranslationEnabled` property of `TextChatService`.
@external(javascript, "roblox:set", "ChatTranslationEnabled")
pub fn set_chat_translation_enabled(
  self: Instance(TextChatService),
  value value: Bool,
) -> Nil

/// Reads the `ChatVersion` property of `TextChatService`.
@external(javascript, "roblox:get", "ChatVersion")
pub fn chat_version(self: Instance(TextChatService)) -> chat_version.ChatVersion

/// Reads the `CreateDefaultCommands` property of `TextChatService`.
@external(javascript, "roblox:get", "CreateDefaultCommands")
pub fn create_default_commands(self: Instance(TextChatService)) -> Bool

/// Sets the `CreateDefaultCommands` property of `TextChatService`.
@external(javascript, "roblox:set", "CreateDefaultCommands")
pub fn set_create_default_commands(
  self: Instance(TextChatService),
  value value: Bool,
) -> Nil

/// Reads the `CreateDefaultTextChannels` property of `TextChatService`.
@external(javascript, "roblox:get", "CreateDefaultTextChannels")
pub fn create_default_text_channels(self: Instance(TextChatService)) -> Bool

/// Sets the `CreateDefaultTextChannels` property of `TextChatService`.
@external(javascript, "roblox:set", "CreateDefaultTextChannels")
pub fn set_create_default_text_channels(
  self: Instance(TextChatService),
  value value: Bool,
) -> Nil

/// Calls `TextChatService:DisplayBubble`.
@external(javascript, "roblox:method", "DisplayBubble")
pub fn display_bubble(
  self: Instance(TextChatService),
  part_or_character part_or_character: Instance(sub_1),
  message message: String,
) -> Nil

/// Calls `TextChatService:CanUserChatAsync`.
@external(javascript, "roblox:yield_method", "CanUserChatAsync")
pub fn can_user_chat_async(
  self: Instance(TextChatService),
  user_id user_id: User,
  yield yield: Yield,
) -> Bool

/// Calls `TextChatService:CanUsersChatAsync`.
@external(javascript, "roblox:yield_method", "CanUsersChatAsync")
pub fn can_users_chat_async(
  self: Instance(TextChatService),
  user_id_from user_id_from: User,
  user_id_to user_id_to: User,
  yield yield: Yield,
) -> Bool

/// Calls `TextChatService:CanUsersDirectChatAsync`.
@external(javascript, "roblox:yield_method_array", "CanUsersDirectChatAsync")
pub fn can_users_direct_chat_async(
  self: Instance(TextChatService),
  requester_user_id requester_user_id: User,
  user_ids user_ids: Array(Variant),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `TextChatService:GetChatGroupsAsync`.
@external(javascript, "roblox:yield_method_array", "GetChatGroupsAsync")
pub fn get_chat_groups_async(
  self: Instance(TextChatService),
  players players: Array(Instance(sub_1)),
  yield yield: Yield,
) -> Array(Variant)

/// Connects to the `TextChatService.BubbleDisplayed` event.
@external(javascript, "roblox:event_connect", "BubbleDisplayed")
pub fn on_bubble_displayed(
  self: Instance(TextChatService),
  notify: fn(Instance(Unknown), Instance(TextChatMessage)) -> Nil,
) -> Connection

/// Connects once to the `TextChatService.BubbleDisplayed` event.
@external(javascript, "roblox:event_once", "BubbleDisplayed")
pub fn once_bubble_displayed(
  self: Instance(TextChatService),
  notify: fn(Instance(Unknown), Instance(TextChatMessage)) -> Nil,
) -> Connection

/// Yields until `TextChatService.BubbleDisplayed` fires.
@external(javascript, "roblox:event_wait_tuple", "BubbleDisplayed")
pub fn wait_bubble_displayed(
  self: Instance(TextChatService),
  yield: Yield,
) -> #(Instance(Unknown), Instance(TextChatMessage))

/// Connects to the `TextChatService.MessageReceived` event.
@external(javascript, "roblox:event_connect", "MessageReceived")
pub fn on_message_received(
  self: Instance(TextChatService),
  notify: fn(Instance(TextChatMessage)) -> Nil,
) -> Connection

/// Connects once to the `TextChatService.MessageReceived` event.
@external(javascript, "roblox:event_once", "MessageReceived")
pub fn once_message_received(
  self: Instance(TextChatService),
  notify: fn(Instance(TextChatMessage)) -> Nil,
) -> Connection

/// Yields until `TextChatService.MessageReceived` fires.
@external(javascript, "roblox:event_wait", "MessageReceived")
pub fn wait_message_received(
  self: Instance(TextChatService),
  yield: Yield,
) -> Instance(TextChatMessage)

/// Connects to the `TextChatService.SendingMessage` event.
@external(javascript, "roblox:event_connect", "SendingMessage")
pub fn on_sending_message(
  self: Instance(TextChatService),
  notify: fn(Instance(TextChatMessage)) -> Nil,
) -> Connection

/// Connects once to the `TextChatService.SendingMessage` event.
@external(javascript, "roblox:event_once", "SendingMessage")
pub fn once_sending_message(
  self: Instance(TextChatService),
  notify: fn(Instance(TextChatMessage)) -> Nil,
) -> Connection

/// Yields until `TextChatService.SendingMessage` fires.
@external(javascript, "roblox:event_wait", "SendingMessage")
pub fn wait_sending_message(
  self: Instance(TextChatService),
  yield: Yield,
) -> Instance(TextChatMessage)

/// Assigns the `TextChatService.OnBubbleAdded` callback.
@external(javascript, "roblox:callback_set", "OnBubbleAdded")
pub fn set_on_bubble_added(
  self: Instance(TextChatService),
  callback: fn(Instance(TextChatMessage), Instance(Unknown)) -> Variant,
) -> Nil

/// Assigns the `TextChatService.OnChatWindowAdded` callback.
@external(javascript, "roblox:callback_set", "OnChatWindowAdded")
pub fn set_on_chat_window_added(
  self: Instance(TextChatService),
  callback: fn(Instance(TextChatMessage)) -> Variant,
) -> Nil

/// Assigns the `TextChatService.OnIncomingMessage` callback.
@external(javascript, "roblox:callback_set", "OnIncomingMessage")
pub fn set_on_incoming_message(
  self: Instance(TextChatService),
  callback: fn(Instance(TextChatMessage)) -> Variant,
) -> Nil
