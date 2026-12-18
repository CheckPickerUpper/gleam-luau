import gleam/option.{type Option}
import roblox/types.{
  type Array, type AudioDeviceOutput, type ClassToken, type Connection,
  type Instance, type Player, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioDeviceOutput`.
pub fn class() -> ClassToken(Instance(AudioDeviceOutput)) {
  types.class_token("AudioDeviceOutput")
}

/// Creates a new `AudioDeviceOutput` instance.
@external(javascript, "roblox:new", "AudioDeviceOutput")
pub fn new() -> Instance(AudioDeviceOutput)

/// Reads the `Player` property of `AudioDeviceOutput`.
@external(javascript, "roblox:get_option", "Player")
pub fn player(self: Instance(AudioDeviceOutput)) -> Option(Instance(Player))

/// Sets the `Player` property of `AudioDeviceOutput`.
@external(javascript, "roblox:set_option", "Player")
pub fn set_player(
  self: Instance(AudioDeviceOutput),
  value value: Option(Instance(Player)),
) -> Nil

/// Calls `AudioDeviceOutput:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioDeviceOutput),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioDeviceOutput:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioDeviceOutput)) -> Array(Variant)

/// Calls `AudioDeviceOutput:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioDeviceOutput)) -> Array(Variant)

/// Connects to the `AudioDeviceOutput.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioDeviceOutput),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioDeviceOutput.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioDeviceOutput),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioDeviceOutput.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioDeviceOutput),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
