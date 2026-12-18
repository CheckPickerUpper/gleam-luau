import roblox/enums/audio_window_size
import roblox/types.{
  type Array, type AudioPitchShifter, type ClassToken, type Connection,
  type Instance, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioPitchShifter`.
pub fn class() -> ClassToken(Instance(AudioPitchShifter)) {
  types.class_token("AudioPitchShifter")
}

/// Creates a new `AudioPitchShifter` instance.
@external(javascript, "roblox:new", "AudioPitchShifter")
pub fn new() -> Instance(AudioPitchShifter)

/// Reads the `Bypass` property of `AudioPitchShifter`.
@external(javascript, "roblox:get", "Bypass")
pub fn bypass(self: Instance(AudioPitchShifter)) -> Bool

/// Sets the `Bypass` property of `AudioPitchShifter`.
@external(javascript, "roblox:set", "Bypass")
pub fn set_bypass(self: Instance(AudioPitchShifter), value value: Bool) -> Nil

/// Reads the `Pitch` property of `AudioPitchShifter`.
@external(javascript, "roblox:get", "Pitch")
pub fn pitch(self: Instance(AudioPitchShifter)) -> Float

/// Sets the `Pitch` property of `AudioPitchShifter`.
@external(javascript, "roblox:set", "Pitch")
pub fn set_pitch(self: Instance(AudioPitchShifter), value value: Float) -> Nil

/// Reads the `WindowSize` property of `AudioPitchShifter`.
@external(javascript, "roblox:get", "WindowSize")
pub fn window_size(
  self: Instance(AudioPitchShifter),
) -> audio_window_size.AudioWindowSize

/// Sets the `WindowSize` property of `AudioPitchShifter`.
@external(javascript, "roblox:set", "WindowSize")
pub fn set_window_size(
  self: Instance(AudioPitchShifter),
  value value: audio_window_size.AudioWindowSize,
) -> Nil

/// Calls `AudioPitchShifter:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioPitchShifter),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioPitchShifter:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioPitchShifter)) -> Array(Variant)

/// Calls `AudioPitchShifter:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioPitchShifter)) -> Array(Variant)

/// Connects to the `AudioPitchShifter.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioPitchShifter),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioPitchShifter.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioPitchShifter),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioPitchShifter.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioPitchShifter),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
