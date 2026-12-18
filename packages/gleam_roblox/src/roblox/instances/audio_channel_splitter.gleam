import roblox/enums/audio_channel_layout
import roblox/types.{
  type Array, type AudioChannelSplitter, type ClassToken, type Connection,
  type Instance, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioChannelSplitter`.
pub fn class() -> ClassToken(Instance(AudioChannelSplitter)) {
  types.class_token("AudioChannelSplitter")
}

/// Creates a new `AudioChannelSplitter` instance.
@external(javascript, "roblox:new", "AudioChannelSplitter")
pub fn new() -> Instance(AudioChannelSplitter)

/// Reads the `Layout` property of `AudioChannelSplitter`.
@external(javascript, "roblox:get", "Layout")
pub fn layout(
  self: Instance(AudioChannelSplitter),
) -> audio_channel_layout.AudioChannelLayout

/// Sets the `Layout` property of `AudioChannelSplitter`.
@external(javascript, "roblox:set", "Layout")
pub fn set_layout(
  self: Instance(AudioChannelSplitter),
  value value: audio_channel_layout.AudioChannelLayout,
) -> Nil

/// Calls `AudioChannelSplitter:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioChannelSplitter),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioChannelSplitter:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioChannelSplitter)) -> Array(Variant)

/// Calls `AudioChannelSplitter:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioChannelSplitter)) -> Array(Variant)

/// Connects to the `AudioChannelSplitter.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioChannelSplitter),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioChannelSplitter.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioChannelSplitter),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioChannelSplitter.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioChannelSplitter),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
