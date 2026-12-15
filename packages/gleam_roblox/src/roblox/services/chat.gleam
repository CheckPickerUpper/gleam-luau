import roblox/enums/chat_callback_type
import roblox/enums/chat_color
import roblox/types.{
  type Chat, type ClassToken, type Connection, type Instance, type LuauFunction,
  type Player, type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `Chat`.
pub fn class() -> ClassToken(Instance(Chat)) {
  types.class_token("Chat")
}

/// Returns the `Chat` singleton service.
@external(javascript, "roblox:service", "Chat")
pub fn service() -> Instance(Chat)

/// Reads the `BubbleChatEnabled` property of `Chat`.
@external(javascript, "roblox:get", "BubbleChatEnabled")
pub fn bubble_chat_enabled(self: Instance(Chat)) -> Bool

/// Sets the `BubbleChatEnabled` property of `Chat`.
@external(javascript, "roblox:set", "BubbleChatEnabled")
pub fn set_bubble_chat_enabled(self: Instance(Chat), value value: Bool) -> Nil

/// Reads the `LoadDefaultChat` property of `Chat`.
@external(javascript, "roblox:get", "LoadDefaultChat")
pub fn load_default_chat(self: Instance(Chat)) -> Bool

/// Sets the `LoadDefaultChat` property of `Chat`.
@external(javascript, "roblox:set", "LoadDefaultChat")
pub fn set_load_default_chat(self: Instance(Chat), value value: Bool) -> Nil

/// Calls `Chat:Chat`.
@external(javascript, "roblox:method", "Chat")
pub fn chat(
  self: Instance(Chat),
  part_or_character part_or_character: Instance(sub_1),
  message message: String,
  color color: chat_color.ChatColor,
) -> Nil

/// Calls `Chat:InvokeChatCallback`.
@external(javascript, "roblox:method", "InvokeChatCallback")
pub fn invoke_chat_callback(
  self: Instance(Chat),
  callback_type callback_type: chat_callback_type.ChatCallbackType,
  callback_arguments callback_arguments: Variant,
) -> Variant

/// Calls `Chat:RegisterChatCallback`.
@external(javascript, "roblox:method", "RegisterChatCallback")
pub fn register_chat_callback(
  self: Instance(Chat),
  callback_type callback_type: chat_callback_type.ChatCallbackType,
  callback_function callback_function: LuauFunction,
) -> Nil

/// Calls `Chat:SetBubbleChatSettings`.
@external(javascript, "roblox:method", "SetBubbleChatSettings")
pub fn set_bubble_chat_settings(
  self: Instance(Chat),
  settings settings: Variant,
) -> Nil

/// Calls `Chat:CanUserChatAsync`.
@external(javascript, "roblox:yield_method", "CanUserChatAsync")
pub fn can_user_chat_async(
  self: Instance(Chat),
  user_id user_id: Int,
  yield yield: Yield,
) -> Bool

/// Calls `Chat:CanUsersChatAsync`.
@external(javascript, "roblox:yield_method", "CanUsersChatAsync")
pub fn can_users_chat_async(
  self: Instance(Chat),
  user_id_from user_id_from: Int,
  user_id_to user_id_to: Int,
  yield yield: Yield,
) -> Bool

/// Calls `Chat:FilterStringAsync`.
@external(javascript, "roblox:yield_method", "FilterStringAsync")
pub fn filter_string_async(
  self: Instance(Chat),
  string_to_filter string_to_filter: String,
  player_from player_from: Instance(Player),
  player_to player_to: Instance(Player),
  yield yield: Yield,
) -> String

/// Calls `Chat:FilterStringForBroadcast`.
@external(javascript, "roblox:yield_method", "FilterStringForBroadcast")
pub fn filter_string_for_broadcast(
  self: Instance(Chat),
  string_to_filter string_to_filter: String,
  player_from player_from: Instance(Player),
  yield yield: Yield,
) -> String

/// Connects to the `Chat.Chatted` event.
@external(javascript, "roblox:event_connect", "Chatted")
pub fn on_chatted(
  self: Instance(Chat),
  notify: fn(Instance(Unknown), String, chat_color.ChatColor) -> Nil,
) -> Connection

/// Connects once to the `Chat.Chatted` event.
@external(javascript, "roblox:event_once", "Chatted")
pub fn once_chatted(
  self: Instance(Chat),
  notify: fn(Instance(Unknown), String, chat_color.ChatColor) -> Nil,
) -> Connection

/// Yields until `Chat.Chatted` fires.
@external(javascript, "roblox:event_wait_tuple", "Chatted")
pub fn wait_chatted(
  self: Instance(Chat),
  yield: Yield,
) -> #(Instance(Unknown), String, chat_color.ChatColor)
