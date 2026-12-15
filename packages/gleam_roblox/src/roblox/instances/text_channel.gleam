import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Connection, type Instance, type Player, type TextChannel,
  type TextChatMessage, type TextSource, type User, type Variant, type Yield,
}

/// Class token for narrowing values to `TextChannel`.
pub fn class() -> ClassToken(Instance(TextChannel)) {
  types.class_token("TextChannel")
}

/// Creates a new `TextChannel` instance.
@external(javascript, "roblox:new", "TextChannel")
pub fn new() -> Instance(TextChannel)

/// Reads the `AddPlayersOnJoin` property of `TextChannel`.
@external(javascript, "roblox:get", "AddPlayersOnJoin")
pub fn add_players_on_join(self: Instance(TextChannel)) -> Bool

/// Sets the `AddPlayersOnJoin` property of `TextChannel`.
@external(javascript, "roblox:set", "AddPlayersOnJoin")
pub fn set_add_players_on_join(
  self: Instance(TextChannel),
  value value: Bool,
) -> Nil

/// Reads the `DirectChatRequester` property of `TextChannel`.
@external(javascript, "roblox:get_option", "DirectChatRequester")
pub fn direct_chat_requester(
  self: Instance(TextChannel),
) -> Option(Instance(Player))

/// Calls `TextChannel:DisplaySystemMessage`.
@external(javascript, "roblox:method_option", "DisplaySystemMessage")
pub fn display_system_message(
  self: Instance(TextChannel),
  system_message system_message: String,
  metadata metadata: String,
) -> Option(Instance(TextChatMessage))

/// Calls `TextChannel:SetDirectChatRequester`.
@external(javascript, "roblox:method", "SetDirectChatRequester")
pub fn set_direct_chat_requester(
  self: Instance(TextChannel),
  requester requester: Instance(Player),
) -> Nil

/// Calls `TextChannel:AddUserAsync`.
@external(javascript, "roblox:yield_method", "AddUserAsync")
pub fn add_user_async(
  self: Instance(TextChannel),
  user_id user_id: User,
  yield yield: Yield,
) -> Variant

/// Calls `TextChannel:SendAsync`.
@external(javascript, "roblox:yield_method_option", "SendAsync")
pub fn send_async(
  self: Instance(TextChannel),
  message message: String,
  metadata metadata: String,
  yield yield: Yield,
) -> Option(Instance(TextChatMessage))

/// Connects to the `TextChannel.MessageReceived` event.
@external(javascript, "roblox:event_connect", "MessageReceived")
pub fn on_message_received(
  self: Instance(TextChannel),
  notify: fn(Instance(TextChatMessage)) -> Nil,
) -> Connection

/// Connects once to the `TextChannel.MessageReceived` event.
@external(javascript, "roblox:event_once", "MessageReceived")
pub fn once_message_received(
  self: Instance(TextChannel),
  notify: fn(Instance(TextChatMessage)) -> Nil,
) -> Connection

/// Yields until `TextChannel.MessageReceived` fires.
@external(javascript, "roblox:event_wait", "MessageReceived")
pub fn wait_message_received(
  self: Instance(TextChannel),
  yield: Yield,
) -> Instance(TextChatMessage)

/// Assigns the `TextChannel.OnIncomingMessage` callback.
@external(javascript, "roblox:callback_set", "OnIncomingMessage")
pub fn set_on_incoming_message(
  self: Instance(TextChannel),
  callback: fn(Instance(TextChatMessage)) -> Variant,
) -> Nil

/// Assigns the `TextChannel.ShouldDeliverCallback` callback.
@external(javascript, "roblox:callback_set", "ShouldDeliverCallback")
pub fn set_should_deliver_callback(
  self: Instance(TextChannel),
  callback: fn(Instance(TextChatMessage), Instance(TextSource)) -> Variant,
) -> Nil
