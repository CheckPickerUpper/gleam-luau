import roblox/types.{
  type Array, type AudioEqualizer, type ClassToken, type Connection,
  type Instance, type NumberRange, type Unknown, type Variant, type Wire,
  type Yield,
}

/// Class token for narrowing values to `AudioEqualizer`.
pub fn class() -> ClassToken(Instance(AudioEqualizer)) {
  types.class_token("AudioEqualizer")
}

/// Creates a new `AudioEqualizer` instance.
@external(javascript, "roblox:new", "AudioEqualizer")
pub fn new() -> Instance(AudioEqualizer)

/// Reads the `Bypass` property of `AudioEqualizer`.
@external(javascript, "roblox:get", "Bypass")
pub fn bypass(self: Instance(AudioEqualizer)) -> Bool

/// Sets the `Bypass` property of `AudioEqualizer`.
@external(javascript, "roblox:set", "Bypass")
pub fn set_bypass(self: Instance(AudioEqualizer), value value: Bool) -> Nil

/// Reads the `HighGain` property of `AudioEqualizer`.
@external(javascript, "roblox:get", "HighGain")
pub fn high_gain(self: Instance(AudioEqualizer)) -> Float

/// Sets the `HighGain` property of `AudioEqualizer`.
@external(javascript, "roblox:set", "HighGain")
pub fn set_high_gain(self: Instance(AudioEqualizer), value value: Float) -> Nil

/// Reads the `LowGain` property of `AudioEqualizer`.
@external(javascript, "roblox:get", "LowGain")
pub fn low_gain(self: Instance(AudioEqualizer)) -> Float

/// Sets the `LowGain` property of `AudioEqualizer`.
@external(javascript, "roblox:set", "LowGain")
pub fn set_low_gain(self: Instance(AudioEqualizer), value value: Float) -> Nil

/// Reads the `MidGain` property of `AudioEqualizer`.
@external(javascript, "roblox:get", "MidGain")
pub fn mid_gain(self: Instance(AudioEqualizer)) -> Float

/// Sets the `MidGain` property of `AudioEqualizer`.
@external(javascript, "roblox:set", "MidGain")
pub fn set_mid_gain(self: Instance(AudioEqualizer), value value: Float) -> Nil

/// Reads the `MidRange` property of `AudioEqualizer`.
@external(javascript, "roblox:get", "MidRange")
pub fn mid_range(self: Instance(AudioEqualizer)) -> NumberRange

/// Sets the `MidRange` property of `AudioEqualizer`.
@external(javascript, "roblox:set", "MidRange")
pub fn set_mid_range(
  self: Instance(AudioEqualizer),
  value value: NumberRange,
) -> Nil

/// Calls `AudioEqualizer:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioEqualizer),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioEqualizer:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioEqualizer)) -> Array(Variant)

/// Calls `AudioEqualizer:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioEqualizer)) -> Array(Variant)

/// Connects to the `AudioEqualizer.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioEqualizer),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioEqualizer.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioEqualizer),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioEqualizer.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioEqualizer),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
