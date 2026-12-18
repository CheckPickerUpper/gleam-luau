import gleam/option.{type Option}
import roblox/types.{
  type Array, type AudioPlayer, type ClassToken, type Connection, type Content,
  type ContentId, type Instance, type NumberRange, type Unknown, type Variant,
  type Wire, type Yield,
}

/// Class token for narrowing values to `AudioPlayer`.
pub fn class() -> ClassToken(Instance(AudioPlayer)) {
  types.class_token("AudioPlayer")
}

/// Creates a new `AudioPlayer` instance.
@external(javascript, "roblox:new", "AudioPlayer")
pub fn new() -> Instance(AudioPlayer)

/// Reads the `Asset` property of `AudioPlayer`.
@external(javascript, "roblox:get", "Asset")
pub fn asset(self: Instance(AudioPlayer)) -> ContentId

/// Sets the `Asset` property of `AudioPlayer`.
@external(javascript, "roblox:set", "Asset")
pub fn set_asset(self: Instance(AudioPlayer), value value: ContentId) -> Nil

/// Reads the `AudioContent` property of `AudioPlayer`.
@external(javascript, "roblox:get", "AudioContent")
pub fn audio_content(self: Instance(AudioPlayer)) -> Content

/// Sets the `AudioContent` property of `AudioPlayer`.
@external(javascript, "roblox:set", "AudioContent")
pub fn set_audio_content(
  self: Instance(AudioPlayer),
  value value: Content,
) -> Nil

/// Reads the `AutoLoad` property of `AudioPlayer`.
@external(javascript, "roblox:get", "AutoLoad")
pub fn auto_load(self: Instance(AudioPlayer)) -> Bool

/// Sets the `AutoLoad` property of `AudioPlayer`.
@external(javascript, "roblox:set", "AutoLoad")
pub fn set_auto_load(self: Instance(AudioPlayer), value value: Bool) -> Nil

/// Reads the `AutoPlay` property of `AudioPlayer`.
@external(javascript, "roblox:get", "AutoPlay")
pub fn auto_play(self: Instance(AudioPlayer)) -> Bool

/// Sets the `AutoPlay` property of `AudioPlayer`.
@external(javascript, "roblox:set", "AutoPlay")
pub fn set_auto_play(self: Instance(AudioPlayer), value value: Bool) -> Nil

/// Reads the `IsPlaying` property of `AudioPlayer`.
@external(javascript, "roblox:get", "IsPlaying")
pub fn is_playing(self: Instance(AudioPlayer)) -> Bool

/// Reads the `IsReady` property of `AudioPlayer`.
@external(javascript, "roblox:get", "IsReady")
pub fn is_ready(self: Instance(AudioPlayer)) -> Bool

/// Reads the `LoopRegion` property of `AudioPlayer`.
@external(javascript, "roblox:get", "LoopRegion")
pub fn loop_region(self: Instance(AudioPlayer)) -> NumberRange

/// Sets the `LoopRegion` property of `AudioPlayer`.
@external(javascript, "roblox:set", "LoopRegion")
pub fn set_loop_region(
  self: Instance(AudioPlayer),
  value value: NumberRange,
) -> Nil

/// Reads the `Looping` property of `AudioPlayer`.
@external(javascript, "roblox:get", "Looping")
pub fn looping(self: Instance(AudioPlayer)) -> Bool

/// Sets the `Looping` property of `AudioPlayer`.
@external(javascript, "roblox:set", "Looping")
pub fn set_looping(self: Instance(AudioPlayer), value value: Bool) -> Nil

/// Reads the `PlaybackRegion` property of `AudioPlayer`.
@external(javascript, "roblox:get", "PlaybackRegion")
pub fn playback_region(self: Instance(AudioPlayer)) -> NumberRange

/// Sets the `PlaybackRegion` property of `AudioPlayer`.
@external(javascript, "roblox:set", "PlaybackRegion")
pub fn set_playback_region(
  self: Instance(AudioPlayer),
  value value: NumberRange,
) -> Nil

/// Reads the `PlaybackSpeed` property of `AudioPlayer`.
@external(javascript, "roblox:get", "PlaybackSpeed")
pub fn playback_speed(self: Instance(AudioPlayer)) -> Float

/// Sets the `PlaybackSpeed` property of `AudioPlayer`.
@external(javascript, "roblox:set", "PlaybackSpeed")
pub fn set_playback_speed(
  self: Instance(AudioPlayer),
  value value: Float,
) -> Nil

/// Reads the `TimeLength` property of `AudioPlayer`.
@external(javascript, "roblox:get", "TimeLength")
pub fn time_length(self: Instance(AudioPlayer)) -> Float

/// Reads the `TimePosition` property of `AudioPlayer`.
@external(javascript, "roblox:get", "TimePosition")
pub fn time_position(self: Instance(AudioPlayer)) -> Float

/// Sets the `TimePosition` property of `AudioPlayer`.
@external(javascript, "roblox:set", "TimePosition")
pub fn set_time_position(self: Instance(AudioPlayer), value value: Float) -> Nil

/// Reads the `Volume` property of `AudioPlayer`.
@external(javascript, "roblox:get", "Volume")
pub fn volume(self: Instance(AudioPlayer)) -> Float

/// Sets the `Volume` property of `AudioPlayer`.
@external(javascript, "roblox:set", "Volume")
pub fn set_volume(self: Instance(AudioPlayer), value value: Float) -> Nil

/// Calls `AudioPlayer:Cancel`.
@external(javascript, "roblox:method", "Cancel")
pub fn cancel(
  self: Instance(AudioPlayer),
  action_id action_id: Option(Int),
) -> Bool

/// Calls `AudioPlayer:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioPlayer),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioPlayer:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioPlayer)) -> Array(Variant)

/// Calls `AudioPlayer:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioPlayer)) -> Array(Variant)

/// Calls `AudioPlayer:Play`.
@external(javascript, "roblox:method_option", "Play")
pub fn play(
  self: Instance(AudioPlayer),
  at_time at_time: Option(Float),
) -> Option(Int)

/// Calls `AudioPlayer:Stop`.
@external(javascript, "roblox:method_option", "Stop")
pub fn stop(
  self: Instance(AudioPlayer),
  at_time at_time: Option(Float),
) -> Option(Int)

/// Calls `AudioPlayer:GetWaveformAsync`.
@external(javascript, "roblox:yield_method_array", "GetWaveformAsync")
pub fn get_waveform_async(
  self: Instance(AudioPlayer),
  time_range time_range: NumberRange,
  samples samples: Int,
  yield yield: Yield,
) -> Array(Variant)

/// Connects to the `AudioPlayer.Ended` event.
@external(javascript, "roblox:event_connect", "Ended")
pub fn on_ended(self: Instance(AudioPlayer), notify: fn() -> Nil) -> Connection

/// Connects once to the `AudioPlayer.Ended` event.
@external(javascript, "roblox:event_once", "Ended")
pub fn once_ended(
  self: Instance(AudioPlayer),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `AudioPlayer.Ended` fires.
@external(javascript, "roblox:event_wait", "Ended")
pub fn wait_ended(self: Instance(AudioPlayer), yield: Yield) -> Nil

/// Connects to the `AudioPlayer.Looped` event.
@external(javascript, "roblox:event_connect", "Looped")
pub fn on_looped(self: Instance(AudioPlayer), notify: fn() -> Nil) -> Connection

/// Connects once to the `AudioPlayer.Looped` event.
@external(javascript, "roblox:event_once", "Looped")
pub fn once_looped(
  self: Instance(AudioPlayer),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `AudioPlayer.Looped` fires.
@external(javascript, "roblox:event_wait", "Looped")
pub fn wait_looped(self: Instance(AudioPlayer), yield: Yield) -> Nil

/// Connects to the `AudioPlayer.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioPlayer),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioPlayer.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioPlayer),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioPlayer.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioPlayer),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
