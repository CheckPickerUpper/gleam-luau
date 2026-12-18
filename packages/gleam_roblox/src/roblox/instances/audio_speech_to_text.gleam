import roblox/types.{
  type Array, type AudioSpeechToText, type ClassToken, type Connection,
  type Instance, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioSpeechToText`.
pub fn class() -> ClassToken(Instance(AudioSpeechToText)) {
  types.class_token("AudioSpeechToText")
}

/// Creates a new `AudioSpeechToText` instance.
@external(javascript, "roblox:new", "AudioSpeechToText")
pub fn new() -> Instance(AudioSpeechToText)

/// Reads the `Enabled` property of `AudioSpeechToText`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(AudioSpeechToText)) -> Bool

/// Sets the `Enabled` property of `AudioSpeechToText`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(AudioSpeechToText), value value: Bool) -> Nil

/// Reads the `Text` property of `AudioSpeechToText`.
@external(javascript, "roblox:get", "Text")
pub fn text(self: Instance(AudioSpeechToText)) -> String

/// Sets the `Text` property of `AudioSpeechToText`.
@external(javascript, "roblox:set", "Text")
pub fn set_text(self: Instance(AudioSpeechToText), value value: String) -> Nil

/// Reads the `VoiceDetected` property of `AudioSpeechToText`.
@external(javascript, "roblox:get", "VoiceDetected")
pub fn voice_detected(self: Instance(AudioSpeechToText)) -> Bool

/// Calls `AudioSpeechToText:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioSpeechToText),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioSpeechToText:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioSpeechToText)) -> Array(Variant)

/// Calls `AudioSpeechToText:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioSpeechToText)) -> Array(Variant)

/// Connects to the `AudioSpeechToText.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioSpeechToText),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioSpeechToText.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioSpeechToText),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioSpeechToText.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioSpeechToText),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
