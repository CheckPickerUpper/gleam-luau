import roblox/types.{
  type Array, type AudioChorus, type ClassToken, type Connection, type Instance,
  type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioChorus`.
pub fn class() -> ClassToken(Instance(AudioChorus)) {
  types.class_token("AudioChorus")
}

/// Creates a new `AudioChorus` instance.
@external(javascript, "roblox:new", "AudioChorus")
pub fn new() -> Instance(AudioChorus)

/// Reads the `Bypass` property of `AudioChorus`.
@external(javascript, "roblox:get", "Bypass")
pub fn bypass(self: Instance(AudioChorus)) -> Bool

/// Sets the `Bypass` property of `AudioChorus`.
@external(javascript, "roblox:set", "Bypass")
pub fn set_bypass(self: Instance(AudioChorus), value value: Bool) -> Nil

/// Reads the `Depth` property of `AudioChorus`.
@external(javascript, "roblox:get", "Depth")
pub fn depth(self: Instance(AudioChorus)) -> Float

/// Sets the `Depth` property of `AudioChorus`.
@external(javascript, "roblox:set", "Depth")
pub fn set_depth(self: Instance(AudioChorus), value value: Float) -> Nil

/// Reads the `Mix` property of `AudioChorus`.
@external(javascript, "roblox:get", "Mix")
pub fn mix(self: Instance(AudioChorus)) -> Float

/// Sets the `Mix` property of `AudioChorus`.
@external(javascript, "roblox:set", "Mix")
pub fn set_mix(self: Instance(AudioChorus), value value: Float) -> Nil

/// Reads the `Rate` property of `AudioChorus`.
@external(javascript, "roblox:get", "Rate")
pub fn rate(self: Instance(AudioChorus)) -> Float

/// Sets the `Rate` property of `AudioChorus`.
@external(javascript, "roblox:set", "Rate")
pub fn set_rate(self: Instance(AudioChorus), value value: Float) -> Nil

/// Calls `AudioChorus:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioChorus),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioChorus:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioChorus)) -> Array(Variant)

/// Calls `AudioChorus:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioChorus)) -> Array(Variant)

/// Connects to the `AudioChorus.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioChorus),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioChorus.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioChorus),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioChorus.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioChorus),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
