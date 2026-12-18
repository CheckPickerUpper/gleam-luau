import roblox/enums/dialog_behavior_type
import roblox/enums/dialog_purpose
import roblox/enums/dialog_tone
import roblox/types.{
  type Array, type ClassToken, type Connection, type Dialog, type Instance,
  type Unknown, type Vector3, type Yield,
}

/// Class token for narrowing values to `Dialog`.
pub fn class() -> ClassToken(Instance(Dialog)) {
  types.class_token("Dialog")
}

/// Creates a new `Dialog` instance.
@external(javascript, "roblox:new", "Dialog")
pub fn new() -> Instance(Dialog)

/// Reads the `BehaviorType` property of `Dialog`.
@external(javascript, "roblox:get", "BehaviorType")
pub fn behavior_type(
  self: Instance(Dialog),
) -> dialog_behavior_type.DialogBehaviorType

/// Sets the `BehaviorType` property of `Dialog`.
@external(javascript, "roblox:set", "BehaviorType")
pub fn set_behavior_type(
  self: Instance(Dialog),
  value value: dialog_behavior_type.DialogBehaviorType,
) -> Nil

/// Reads the `ConversationDistance` property of `Dialog`.
@external(javascript, "roblox:get", "ConversationDistance")
pub fn conversation_distance(self: Instance(Dialog)) -> Float

/// Sets the `ConversationDistance` property of `Dialog`.
@external(javascript, "roblox:set", "ConversationDistance")
pub fn set_conversation_distance(
  self: Instance(Dialog),
  value value: Float,
) -> Nil

/// Reads the `GoodbyeChoiceActive` property of `Dialog`.
@external(javascript, "roblox:get", "GoodbyeChoiceActive")
pub fn goodbye_choice_active(self: Instance(Dialog)) -> Bool

/// Sets the `GoodbyeChoiceActive` property of `Dialog`.
@external(javascript, "roblox:set", "GoodbyeChoiceActive")
pub fn set_goodbye_choice_active(
  self: Instance(Dialog),
  value value: Bool,
) -> Nil

/// Reads the `GoodbyeDialog` property of `Dialog`.
@external(javascript, "roblox:get", "GoodbyeDialog")
pub fn goodbye_dialog(self: Instance(Dialog)) -> String

/// Sets the `GoodbyeDialog` property of `Dialog`.
@external(javascript, "roblox:set", "GoodbyeDialog")
pub fn set_goodbye_dialog(self: Instance(Dialog), value value: String) -> Nil

/// Reads the `InUse` property of `Dialog`.
@external(javascript, "roblox:get", "InUse")
pub fn in_use(self: Instance(Dialog)) -> Bool

/// Sets the `InUse` property of `Dialog`.
@external(javascript, "roblox:set", "InUse")
pub fn set_in_use(self: Instance(Dialog), value value: Bool) -> Nil

/// Reads the `InitialPrompt` property of `Dialog`.
@external(javascript, "roblox:get", "InitialPrompt")
pub fn initial_prompt(self: Instance(Dialog)) -> String

/// Sets the `InitialPrompt` property of `Dialog`.
@external(javascript, "roblox:set", "InitialPrompt")
pub fn set_initial_prompt(self: Instance(Dialog), value value: String) -> Nil

/// Reads the `Purpose` property of `Dialog`.
@external(javascript, "roblox:get", "Purpose")
pub fn purpose(self: Instance(Dialog)) -> dialog_purpose.DialogPurpose

/// Sets the `Purpose` property of `Dialog`.
@external(javascript, "roblox:set", "Purpose")
pub fn set_purpose(
  self: Instance(Dialog),
  value value: dialog_purpose.DialogPurpose,
) -> Nil

/// Reads the `Tone` property of `Dialog`.
@external(javascript, "roblox:get", "Tone")
pub fn tone(self: Instance(Dialog)) -> dialog_tone.DialogTone

/// Sets the `Tone` property of `Dialog`.
@external(javascript, "roblox:set", "Tone")
pub fn set_tone(
  self: Instance(Dialog),
  value value: dialog_tone.DialogTone,
) -> Nil

/// Reads the `TriggerDistance` property of `Dialog`.
@external(javascript, "roblox:get", "TriggerDistance")
pub fn trigger_distance(self: Instance(Dialog)) -> Float

/// Sets the `TriggerDistance` property of `Dialog`.
@external(javascript, "roblox:set", "TriggerDistance")
pub fn set_trigger_distance(self: Instance(Dialog), value value: Float) -> Nil

/// Reads the `TriggerOffset` property of `Dialog`.
@external(javascript, "roblox:get", "TriggerOffset")
pub fn trigger_offset(self: Instance(Dialog)) -> Vector3

/// Sets the `TriggerOffset` property of `Dialog`.
@external(javascript, "roblox:set", "TriggerOffset")
pub fn set_trigger_offset(self: Instance(Dialog), value value: Vector3) -> Nil

/// Calls `Dialog:GetCurrentPlayers`.
@external(javascript, "roblox:method_array", "GetCurrentPlayers")
pub fn get_current_players(self: Instance(Dialog)) -> Array(Instance(Unknown))

/// Connects to the `Dialog.DialogChoiceSelected` event.
@external(javascript, "roblox:event_connect", "DialogChoiceSelected")
pub fn on_dialog_choice_selected(
  self: Instance(Dialog),
  notify: fn(Instance(Unknown), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `Dialog.DialogChoiceSelected` event.
@external(javascript, "roblox:event_once", "DialogChoiceSelected")
pub fn once_dialog_choice_selected(
  self: Instance(Dialog),
  notify: fn(Instance(Unknown), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `Dialog.DialogChoiceSelected` fires.
@external(javascript, "roblox:event_wait_tuple", "DialogChoiceSelected")
pub fn wait_dialog_choice_selected(
  self: Instance(Dialog),
  yield: Yield,
) -> #(Instance(Unknown), Instance(Unknown))
