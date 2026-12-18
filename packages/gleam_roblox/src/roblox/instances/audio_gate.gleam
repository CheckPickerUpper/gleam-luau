import roblox/types.{
  type Array, type AudioGate, type ClassToken, type Connection, type Instance,
  type NumberRange, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioGate`.
pub fn class() -> ClassToken(Instance(AudioGate)) {
  types.class_token("AudioGate")
}

/// Creates a new `AudioGate` instance.
@external(javascript, "roblox:new", "AudioGate")
pub fn new() -> Instance(AudioGate)

/// Reads the `Attack` property of `AudioGate`.
@external(javascript, "roblox:get", "Attack")
pub fn attack(self: Instance(AudioGate)) -> Float

/// Sets the `Attack` property of `AudioGate`.
@external(javascript, "roblox:set", "Attack")
pub fn set_attack(self: Instance(AudioGate), value value: Float) -> Nil

/// Reads the `Bypass` property of `AudioGate`.
@external(javascript, "roblox:get", "Bypass")
pub fn bypass(self: Instance(AudioGate)) -> Bool

/// Sets the `Bypass` property of `AudioGate`.
@external(javascript, "roblox:set", "Bypass")
pub fn set_bypass(self: Instance(AudioGate), value value: Bool) -> Nil

/// Reads the `Release` property of `AudioGate`.
@external(javascript, "roblox:get", "Release")
pub fn release(self: Instance(AudioGate)) -> Float

/// Sets the `Release` property of `AudioGate`.
@external(javascript, "roblox:set", "Release")
pub fn set_release(self: Instance(AudioGate), value value: Float) -> Nil

/// Reads the `Threshold` property of `AudioGate`.
@external(javascript, "roblox:get", "Threshold")
pub fn threshold(self: Instance(AudioGate)) -> NumberRange

/// Sets the `Threshold` property of `AudioGate`.
@external(javascript, "roblox:set", "Threshold")
pub fn set_threshold(self: Instance(AudioGate), value value: NumberRange) -> Nil

/// Calls `AudioGate:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioGate),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioGate:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioGate)) -> Array(Variant)

/// Calls `AudioGate:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioGate)) -> Array(Variant)

/// Connects to the `AudioGate.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioGate),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioGate.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioGate),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioGate.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioGate),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
