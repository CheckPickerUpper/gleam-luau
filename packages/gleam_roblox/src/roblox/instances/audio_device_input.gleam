import gleam/option.{type Option}
import roblox/enums/access_modifier_type
import roblox/types.{
  type Array, type AudioDeviceInput, type ClassToken, type Connection,
  type Instance, type Player, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioDeviceInput`.
pub fn class() -> ClassToken(Instance(AudioDeviceInput)) {
  types.class_token("AudioDeviceInput")
}

/// Creates a new `AudioDeviceInput` instance.
@external(javascript, "roblox:new", "AudioDeviceInput")
pub fn new() -> Instance(AudioDeviceInput)

/// Reads the `AccessType` property of `AudioDeviceInput`.
@external(javascript, "roblox:get", "AccessType")
pub fn access_type(
  self: Instance(AudioDeviceInput),
) -> access_modifier_type.AccessModifierType

/// Sets the `AccessType` property of `AudioDeviceInput`.
@external(javascript, "roblox:set", "AccessType")
pub fn set_access_type(
  self: Instance(AudioDeviceInput),
  value value: access_modifier_type.AccessModifierType,
) -> Nil

/// Reads the `Active` property of `AudioDeviceInput`.
@external(javascript, "roblox:get", "Active")
pub fn active(self: Instance(AudioDeviceInput)) -> Bool

/// Reads the `Muted` property of `AudioDeviceInput`.
@external(javascript, "roblox:get", "Muted")
pub fn muted(self: Instance(AudioDeviceInput)) -> Bool

/// Sets the `Muted` property of `AudioDeviceInput`.
@external(javascript, "roblox:set", "Muted")
pub fn set_muted(self: Instance(AudioDeviceInput), value value: Bool) -> Nil

/// Reads the `Player` property of `AudioDeviceInput`.
@external(javascript, "roblox:get_option", "Player")
pub fn player(self: Instance(AudioDeviceInput)) -> Option(Instance(Player))

/// Sets the `Player` property of `AudioDeviceInput`.
@external(javascript, "roblox:set_option", "Player")
pub fn set_player(
  self: Instance(AudioDeviceInput),
  value value: Option(Instance(Player)),
) -> Nil

/// Reads the `Volume` property of `AudioDeviceInput`.
@external(javascript, "roblox:get", "Volume")
pub fn volume(self: Instance(AudioDeviceInput)) -> Float

/// Sets the `Volume` property of `AudioDeviceInput`.
@external(javascript, "roblox:set", "Volume")
pub fn set_volume(self: Instance(AudioDeviceInput), value value: Float) -> Nil

/// Calls `AudioDeviceInput:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioDeviceInput),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioDeviceInput:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioDeviceInput)) -> Array(Variant)

/// Calls `AudioDeviceInput:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioDeviceInput)) -> Array(Variant)

/// Calls `AudioDeviceInput:GetUserIdAccessList`.
@external(javascript, "roblox:method_array", "GetUserIdAccessList")
pub fn get_user_id_access_list(
  self: Instance(AudioDeviceInput),
) -> Array(Variant)

/// Calls `AudioDeviceInput:SetUserIdAccessList`.
@external(javascript, "roblox:method", "SetUserIdAccessList")
pub fn set_user_id_access_list(
  self: Instance(AudioDeviceInput),
  user_ids user_ids: Array(Variant),
) -> Nil

/// Connects to the `AudioDeviceInput.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioDeviceInput),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioDeviceInput.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioDeviceInput),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioDeviceInput.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioDeviceInput),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
