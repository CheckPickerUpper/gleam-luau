import roblox/enums/audio_channel_layout
import roblox/types.{
  type Array, type AudioChannelMixer, type ClassToken, type Connection,
  type Instance, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioChannelMixer`.
pub fn class() -> ClassToken(Instance(AudioChannelMixer)) {
  types.class_token("AudioChannelMixer")
}

/// Creates a new `AudioChannelMixer` instance.
@external(javascript, "roblox:new", "AudioChannelMixer")
pub fn new() -> Instance(AudioChannelMixer)

/// Reads the `Layout` property of `AudioChannelMixer`.
@external(javascript, "roblox:get", "Layout")
pub fn layout(
  self: Instance(AudioChannelMixer),
) -> audio_channel_layout.AudioChannelLayout

/// Sets the `Layout` property of `AudioChannelMixer`.
@external(javascript, "roblox:set", "Layout")
pub fn set_layout(
  self: Instance(AudioChannelMixer),
  value value: audio_channel_layout.AudioChannelLayout,
) -> Nil

/// Calls `AudioChannelMixer:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioChannelMixer),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioChannelMixer:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioChannelMixer)) -> Array(Variant)

/// Calls `AudioChannelMixer:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioChannelMixer)) -> Array(Variant)

/// Connects to the `AudioChannelMixer.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioChannelMixer),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioChannelMixer.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioChannelMixer),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioChannelMixer.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioChannelMixer),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
