import roblox/enums/audio_channel_layout
import roblox/enums/audio_sample_format
import roblox/enums/audio_window_size
import roblox/types.{
  type Array, type AudioStreamReader, type ClassToken, type Connection,
  type Instance, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioStreamReader`.
pub fn class() -> ClassToken(Instance(AudioStreamReader)) {
  types.class_token("AudioStreamReader")
}

/// Creates a new `AudioStreamReader` instance.
@external(javascript, "roblox:new", "AudioStreamReader")
pub fn new() -> Instance(AudioStreamReader)

/// Reads the `Layout` property of `AudioStreamReader`.
@external(javascript, "roblox:get", "Layout")
pub fn layout(
  self: Instance(AudioStreamReader),
) -> audio_channel_layout.AudioChannelLayout

/// Sets the `Layout` property of `AudioStreamReader`.
@external(javascript, "roblox:set", "Layout")
pub fn set_layout(
  self: Instance(AudioStreamReader),
  value value: audio_channel_layout.AudioChannelLayout,
) -> Nil

/// Reads the `SampleFormat` property of `AudioStreamReader`.
@external(javascript, "roblox:get", "SampleFormat")
pub fn sample_format(
  self: Instance(AudioStreamReader),
) -> audio_sample_format.AudioSampleFormat

/// Reads the `SampleRate` property of `AudioStreamReader`.
@external(javascript, "roblox:get", "SampleRate")
pub fn sample_rate(self: Instance(AudioStreamReader)) -> Int

/// Reads the `WindowSize` property of `AudioStreamReader`.
@external(javascript, "roblox:get", "WindowSize")
pub fn window_size(
  self: Instance(AudioStreamReader),
) -> audio_window_size.AudioWindowSize

/// Sets the `WindowSize` property of `AudioStreamReader`.
@external(javascript, "roblox:set", "WindowSize")
pub fn set_window_size(
  self: Instance(AudioStreamReader),
  value value: audio_window_size.AudioWindowSize,
) -> Nil

/// Calls `AudioStreamReader:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioStreamReader),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioStreamReader:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioStreamReader)) -> Array(Variant)

/// Calls `AudioStreamReader:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioStreamReader)) -> Array(Variant)

/// Calls `AudioStreamReader:Peek`.
@external(javascript, "roblox:method", "Peek")
pub fn peek(self: Instance(AudioStreamReader), into into: Array(Variant)) -> Int

/// Calls `AudioStreamReader:Read`.
@external(javascript, "roblox:method", "Read")
pub fn read(self: Instance(AudioStreamReader), into into: Array(Variant)) -> Int

/// Connects to the `AudioStreamReader.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioStreamReader),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioStreamReader.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioStreamReader),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioStreamReader.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioStreamReader),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
