import roblox/types.{
  type Array, type AudioCompressor, type ClassToken, type Connection,
  type Instance, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioCompressor`.
pub fn class() -> ClassToken(Instance(AudioCompressor)) {
  types.class_token("AudioCompressor")
}

/// Creates a new `AudioCompressor` instance.
@external(javascript, "roblox:new", "AudioCompressor")
pub fn new() -> Instance(AudioCompressor)

/// Reads the `Attack` property of `AudioCompressor`.
@external(javascript, "roblox:get", "Attack")
pub fn attack(self: Instance(AudioCompressor)) -> Float

/// Sets the `Attack` property of `AudioCompressor`.
@external(javascript, "roblox:set", "Attack")
pub fn set_attack(self: Instance(AudioCompressor), value value: Float) -> Nil

/// Reads the `Bypass` property of `AudioCompressor`.
@external(javascript, "roblox:get", "Bypass")
pub fn bypass(self: Instance(AudioCompressor)) -> Bool

/// Sets the `Bypass` property of `AudioCompressor`.
@external(javascript, "roblox:set", "Bypass")
pub fn set_bypass(self: Instance(AudioCompressor), value value: Bool) -> Nil

/// Reads the `MakeupGain` property of `AudioCompressor`.
@external(javascript, "roblox:get", "MakeupGain")
pub fn makeup_gain(self: Instance(AudioCompressor)) -> Float

/// Sets the `MakeupGain` property of `AudioCompressor`.
@external(javascript, "roblox:set", "MakeupGain")
pub fn set_makeup_gain(
  self: Instance(AudioCompressor),
  value value: Float,
) -> Nil

/// Reads the `Ratio` property of `AudioCompressor`.
@external(javascript, "roblox:get", "Ratio")
pub fn ratio(self: Instance(AudioCompressor)) -> Float

/// Sets the `Ratio` property of `AudioCompressor`.
@external(javascript, "roblox:set", "Ratio")
pub fn set_ratio(self: Instance(AudioCompressor), value value: Float) -> Nil

/// Reads the `Release` property of `AudioCompressor`.
@external(javascript, "roblox:get", "Release")
pub fn release(self: Instance(AudioCompressor)) -> Float

/// Sets the `Release` property of `AudioCompressor`.
@external(javascript, "roblox:set", "Release")
pub fn set_release(self: Instance(AudioCompressor), value value: Float) -> Nil

/// Reads the `Threshold` property of `AudioCompressor`.
@external(javascript, "roblox:get", "Threshold")
pub fn threshold(self: Instance(AudioCompressor)) -> Float

/// Sets the `Threshold` property of `AudioCompressor`.
@external(javascript, "roblox:set", "Threshold")
pub fn set_threshold(self: Instance(AudioCompressor), value value: Float) -> Nil

/// Calls `AudioCompressor:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioCompressor),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioCompressor:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioCompressor)) -> Array(Variant)

/// Calls `AudioCompressor:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioCompressor)) -> Array(Variant)

/// Connects to the `AudioCompressor.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioCompressor),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioCompressor.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioCompressor),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioCompressor.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioCompressor),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
