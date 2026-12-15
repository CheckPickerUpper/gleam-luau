import roblox/enums/text_chat_command_match_mode
import roblox/types.{
  type ClassToken, type Connection, type Instance, type TextChatCommand,
  type TextSource, type Yield,
}

/// Class token for narrowing values to `TextChatCommand`.
pub fn class() -> ClassToken(Instance(TextChatCommand)) {
  types.class_token("TextChatCommand")
}

/// Creates a new `TextChatCommand` instance.
@external(javascript, "roblox:new", "TextChatCommand")
pub fn new() -> Instance(TextChatCommand)

/// Reads the `AutocompleteVisible` property of `TextChatCommand`.
@external(javascript, "roblox:get", "AutocompleteVisible")
pub fn autocomplete_visible(self: Instance(TextChatCommand)) -> Bool

/// Sets the `AutocompleteVisible` property of `TextChatCommand`.
@external(javascript, "roblox:set", "AutocompleteVisible")
pub fn set_autocomplete_visible(
  self: Instance(TextChatCommand),
  value value: Bool,
) -> Nil

/// Reads the `DeliverMessage` property of `TextChatCommand`.
@external(javascript, "roblox:get", "DeliverMessage")
pub fn deliver_message(self: Instance(TextChatCommand)) -> Bool

/// Sets the `DeliverMessage` property of `TextChatCommand`.
@external(javascript, "roblox:set", "DeliverMessage")
pub fn set_deliver_message(
  self: Instance(TextChatCommand),
  value value: Bool,
) -> Nil

/// Reads the `Enabled` property of `TextChatCommand`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(TextChatCommand)) -> Bool

/// Sets the `Enabled` property of `TextChatCommand`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(TextChatCommand), value value: Bool) -> Nil

/// Reads the `MatchMode` property of `TextChatCommand`.
@external(javascript, "roblox:get", "MatchMode")
pub fn match_mode(
  self: Instance(TextChatCommand),
) -> text_chat_command_match_mode.TextChatCommandMatchMode

/// Sets the `MatchMode` property of `TextChatCommand`.
@external(javascript, "roblox:set", "MatchMode")
pub fn set_match_mode(
  self: Instance(TextChatCommand),
  value value: text_chat_command_match_mode.TextChatCommandMatchMode,
) -> Nil

/// Reads the `PrimaryAlias` property of `TextChatCommand`.
@external(javascript, "roblox:get", "PrimaryAlias")
pub fn primary_alias(self: Instance(TextChatCommand)) -> String

/// Sets the `PrimaryAlias` property of `TextChatCommand`.
@external(javascript, "roblox:set", "PrimaryAlias")
pub fn set_primary_alias(
  self: Instance(TextChatCommand),
  value value: String,
) -> Nil

/// Reads the `SecondaryAlias` property of `TextChatCommand`.
@external(javascript, "roblox:get", "SecondaryAlias")
pub fn secondary_alias(self: Instance(TextChatCommand)) -> String

/// Sets the `SecondaryAlias` property of `TextChatCommand`.
@external(javascript, "roblox:set", "SecondaryAlias")
pub fn set_secondary_alias(
  self: Instance(TextChatCommand),
  value value: String,
) -> Nil

/// Connects to the `TextChatCommand.Triggered` event.
@external(javascript, "roblox:event_connect", "Triggered")
pub fn on_triggered(
  self: Instance(TextChatCommand),
  notify: fn(Instance(TextSource), String) -> Nil,
) -> Connection

/// Connects once to the `TextChatCommand.Triggered` event.
@external(javascript, "roblox:event_once", "Triggered")
pub fn once_triggered(
  self: Instance(TextChatCommand),
  notify: fn(Instance(TextSource), String) -> Nil,
) -> Connection

/// Yields until `TextChatCommand.Triggered` fires.
@external(javascript, "roblox:event_wait_tuple", "Triggered")
pub fn wait_triggered(
  self: Instance(TextChatCommand),
  yield: Yield,
) -> #(Instance(TextSource), String)
