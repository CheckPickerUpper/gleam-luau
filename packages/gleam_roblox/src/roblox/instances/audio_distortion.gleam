import roblox/types.{
  type Array, type AudioDistortion, type ClassToken, type Connection,
  type Instance, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioDistortion`.
pub fn class() -> ClassToken(Instance(AudioDistortion)) {
  types.class_token("AudioDistortion")
}

/// Creates a new `AudioDistortion` instance.
@external(javascript, "roblox:new", "AudioDistortion")
pub fn new() -> Instance(AudioDistortion)

/// Reads the `Bypass` property of `AudioDistortion`.
@external(javascript, "roblox:get", "Bypass")
pub fn bypass(self: Instance(AudioDistortion)) -> Bool

/// Sets the `Bypass` property of `AudioDistortion`.
@external(javascript, "roblox:set", "Bypass")
pub fn set_bypass(self: Instance(AudioDistortion), value value: Bool) -> Nil

/// Reads the `Level` property of `AudioDistortion`.
@external(javascript, "roblox:get", "Level")
pub fn level(self: Instance(AudioDistortion)) -> Float

/// Sets the `Level` property of `AudioDistortion`.
@external(javascript, "roblox:set", "Level")
pub fn set_level(self: Instance(AudioDistortion), value value: Float) -> Nil

/// Calls `AudioDistortion:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioDistortion),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioDistortion:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioDistortion)) -> Array(Variant)

/// Calls `AudioDistortion:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioDistortion)) -> Array(Variant)

/// Connects to the `AudioDistortion.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioDistortion),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioDistortion.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioDistortion),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioDistortion.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioDistortion),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
