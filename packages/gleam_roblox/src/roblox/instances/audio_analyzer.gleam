import roblox/enums/audio_window_size
import roblox/types.{
  type Array, type AudioAnalyzer, type ClassToken, type Connection,
  type Instance, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioAnalyzer`.
pub fn class() -> ClassToken(Instance(AudioAnalyzer)) {
  types.class_token("AudioAnalyzer")
}

/// Creates a new `AudioAnalyzer` instance.
@external(javascript, "roblox:new", "AudioAnalyzer")
pub fn new() -> Instance(AudioAnalyzer)

/// Reads the `PeakLevel` property of `AudioAnalyzer`.
@external(javascript, "roblox:get", "PeakLevel")
pub fn peak_level(self: Instance(AudioAnalyzer)) -> Float

/// Reads the `RmsLevel` property of `AudioAnalyzer`.
@external(javascript, "roblox:get", "RmsLevel")
pub fn rms_level(self: Instance(AudioAnalyzer)) -> Float

/// Reads the `SpectrumEnabled` property of `AudioAnalyzer`.
@external(javascript, "roblox:get", "SpectrumEnabled")
pub fn spectrum_enabled(self: Instance(AudioAnalyzer)) -> Bool

/// Sets the `SpectrumEnabled` property of `AudioAnalyzer`.
@external(javascript, "roblox:set", "SpectrumEnabled")
pub fn set_spectrum_enabled(
  self: Instance(AudioAnalyzer),
  value value: Bool,
) -> Nil

/// Reads the `WindowSize` property of `AudioAnalyzer`.
@external(javascript, "roblox:get", "WindowSize")
pub fn window_size(
  self: Instance(AudioAnalyzer),
) -> audio_window_size.AudioWindowSize

/// Sets the `WindowSize` property of `AudioAnalyzer`.
@external(javascript, "roblox:set", "WindowSize")
pub fn set_window_size(
  self: Instance(AudioAnalyzer),
  value value: audio_window_size.AudioWindowSize,
) -> Nil

/// Calls `AudioAnalyzer:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioAnalyzer),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioAnalyzer:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioAnalyzer)) -> Array(Variant)

/// Calls `AudioAnalyzer:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioAnalyzer)) -> Array(Variant)

/// Calls `AudioAnalyzer:GetSpectrum`.
@external(javascript, "roblox:method_array", "GetSpectrum")
pub fn get_spectrum(self: Instance(AudioAnalyzer)) -> Array(Variant)

/// Connects to the `AudioAnalyzer.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioAnalyzer),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioAnalyzer.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioAnalyzer),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioAnalyzer.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioAnalyzer),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
