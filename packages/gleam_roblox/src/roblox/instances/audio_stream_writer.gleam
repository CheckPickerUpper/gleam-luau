import roblox/enums/audio_channel_layout
import roblox/enums/audio_sample_format
import roblox/enums/audio_window_size
import roblox/types.{
  type Array, type AudioStreamWriter, type ClassToken, type Connection,
  type Instance, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioStreamWriter`.
pub fn class() -> ClassToken(Instance(AudioStreamWriter)) {
  types.class_token("AudioStreamWriter")
}

/// Creates a new `AudioStreamWriter` instance.
@external(javascript, "roblox:new", "AudioStreamWriter")
pub fn new() -> Instance(AudioStreamWriter)

/// Reads the `Layout` property of `AudioStreamWriter`.
@external(javascript, "roblox:get", "Layout")
pub fn layout(
  self: Instance(AudioStreamWriter),
) -> audio_channel_layout.AudioChannelLayout

/// Sets the `Layout` property of `AudioStreamWriter`.
@external(javascript, "roblox:set", "Layout")
pub fn set_layout(
  self: Instance(AudioStreamWriter),
  value value: audio_channel_layout.AudioChannelLayout,
) -> Nil

/// Reads the `SampleFormat` property of `AudioStreamWriter`.
@external(javascript, "roblox:get", "SampleFormat")
pub fn sample_format(
  self: Instance(AudioStreamWriter),
) -> audio_sample_format.AudioSampleFormat

/// Reads the `SampleRate` property of `AudioStreamWriter`.
@external(javascript, "roblox:get", "SampleRate")
pub fn sample_rate(self: Instance(AudioStreamWriter)) -> Int

/// Reads the `WindowSize` property of `AudioStreamWriter`.
@external(javascript, "roblox:get", "WindowSize")
pub fn window_size(
  self: Instance(AudioStreamWriter),
) -> audio_window_size.AudioWindowSize

/// Sets the `WindowSize` property of `AudioStreamWriter`.
@external(javascript, "roblox:set", "WindowSize")
pub fn set_window_size(
  self: Instance(AudioStreamWriter),
  value value: audio_window_size.AudioWindowSize,
) -> Nil

/// Calls `AudioStreamWriter:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioStreamWriter),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioStreamWriter:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioStreamWriter)) -> Array(Variant)

/// Calls `AudioStreamWriter:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioStreamWriter)) -> Array(Variant)

/// Calls `AudioStreamWriter:Space`.
@external(javascript, "roblox:method", "Space")
pub fn space(self: Instance(AudioStreamWriter)) -> Int

/// Calls `AudioStreamWriter:Write`.
@external(javascript, "roblox:method", "Write")
pub fn write(
  self: Instance(AudioStreamWriter),
  audio_buffer audio_buffer: Array(Variant),
) -> Int

/// Connects to the `AudioStreamWriter.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioStreamWriter),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioStreamWriter.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioStreamWriter),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioStreamWriter.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioStreamWriter),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
