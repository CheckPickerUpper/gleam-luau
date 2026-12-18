import roblox/enums/asset_fetch_status
import roblox/types.{
  type Array, type AudioTextToSpeech, type ClassToken, type Connection,
  type Instance, type NumberRange, type Unknown, type Variant, type Wire,
  type Yield,
}

/// Class token for narrowing values to `AudioTextToSpeech`.
pub fn class() -> ClassToken(Instance(AudioTextToSpeech)) {
  types.class_token("AudioTextToSpeech")
}

/// Creates a new `AudioTextToSpeech` instance.
@external(javascript, "roblox:new", "AudioTextToSpeech")
pub fn new() -> Instance(AudioTextToSpeech)

/// Reads the `AutoLocalize` property of `AudioTextToSpeech`.
@external(javascript, "roblox:get", "AutoLocalize")
pub fn auto_localize(self: Instance(AudioTextToSpeech)) -> Bool

/// Sets the `AutoLocalize` property of `AudioTextToSpeech`.
@external(javascript, "roblox:set", "AutoLocalize")
pub fn set_auto_localize(
  self: Instance(AudioTextToSpeech),
  value value: Bool,
) -> Nil

/// Reads the `IsLoaded` property of `AudioTextToSpeech`.
@external(javascript, "roblox:get", "IsLoaded")
pub fn is_loaded(self: Instance(AudioTextToSpeech)) -> Bool

/// Reads the `IsPlaying` property of `AudioTextToSpeech`.
@external(javascript, "roblox:get", "IsPlaying")
pub fn is_playing(self: Instance(AudioTextToSpeech)) -> Bool

/// Reads the `Looping` property of `AudioTextToSpeech`.
@external(javascript, "roblox:get", "Looping")
pub fn looping(self: Instance(AudioTextToSpeech)) -> Bool

/// Sets the `Looping` property of `AudioTextToSpeech`.
@external(javascript, "roblox:set", "Looping")
pub fn set_looping(self: Instance(AudioTextToSpeech), value value: Bool) -> Nil

/// Reads the `Pitch` property of `AudioTextToSpeech`.
@external(javascript, "roblox:get", "Pitch")
pub fn pitch(self: Instance(AudioTextToSpeech)) -> Float

/// Sets the `Pitch` property of `AudioTextToSpeech`.
@external(javascript, "roblox:set", "Pitch")
pub fn set_pitch(self: Instance(AudioTextToSpeech), value value: Float) -> Nil

/// Reads the `PlaybackSpeed` property of `AudioTextToSpeech`.
@external(javascript, "roblox:get", "PlaybackSpeed")
pub fn playback_speed(self: Instance(AudioTextToSpeech)) -> Float

/// Sets the `PlaybackSpeed` property of `AudioTextToSpeech`.
@external(javascript, "roblox:set", "PlaybackSpeed")
pub fn set_playback_speed(
  self: Instance(AudioTextToSpeech),
  value value: Float,
) -> Nil

/// Reads the `Speed` property of `AudioTextToSpeech`.
@external(javascript, "roblox:get", "Speed")
pub fn speed(self: Instance(AudioTextToSpeech)) -> Float

/// Sets the `Speed` property of `AudioTextToSpeech`.
@external(javascript, "roblox:set", "Speed")
pub fn set_speed(self: Instance(AudioTextToSpeech), value value: Float) -> Nil

/// Reads the `Text` property of `AudioTextToSpeech`.
@external(javascript, "roblox:get", "Text")
pub fn text(self: Instance(AudioTextToSpeech)) -> String

/// Sets the `Text` property of `AudioTextToSpeech`.
@external(javascript, "roblox:set", "Text")
pub fn set_text(self: Instance(AudioTextToSpeech), value value: String) -> Nil

/// Reads the `TimeLength` property of `AudioTextToSpeech`.
@external(javascript, "roblox:get", "TimeLength")
pub fn time_length(self: Instance(AudioTextToSpeech)) -> Float

/// Reads the `TimePosition` property of `AudioTextToSpeech`.
@external(javascript, "roblox:get", "TimePosition")
pub fn time_position(self: Instance(AudioTextToSpeech)) -> Float

/// Sets the `TimePosition` property of `AudioTextToSpeech`.
@external(javascript, "roblox:set", "TimePosition")
pub fn set_time_position(
  self: Instance(AudioTextToSpeech),
  value value: Float,
) -> Nil

/// Reads the `VoiceId` property of `AudioTextToSpeech`.
@external(javascript, "roblox:get", "VoiceId")
pub fn voice_id(self: Instance(AudioTextToSpeech)) -> String

/// Sets the `VoiceId` property of `AudioTextToSpeech`.
@external(javascript, "roblox:set", "VoiceId")
pub fn set_voice_id(
  self: Instance(AudioTextToSpeech),
  value value: String,
) -> Nil

/// Reads the `Volume` property of `AudioTextToSpeech`.
@external(javascript, "roblox:get", "Volume")
pub fn volume(self: Instance(AudioTextToSpeech)) -> Float

/// Sets the `Volume` property of `AudioTextToSpeech`.
@external(javascript, "roblox:set", "Volume")
pub fn set_volume(self: Instance(AudioTextToSpeech), value value: Float) -> Nil

/// Calls `AudioTextToSpeech:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioTextToSpeech),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioTextToSpeech:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioTextToSpeech)) -> Array(Variant)

/// Calls `AudioTextToSpeech:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioTextToSpeech)) -> Array(Variant)

/// Calls `AudioTextToSpeech:Pause`.
@external(javascript, "roblox:method", "Pause")
pub fn pause(self: Instance(AudioTextToSpeech)) -> Nil

/// Calls `AudioTextToSpeech:Play`.
@external(javascript, "roblox:method", "Play")
pub fn play(self: Instance(AudioTextToSpeech)) -> Nil

/// Calls `AudioTextToSpeech:Unload`.
@external(javascript, "roblox:method", "Unload")
pub fn unload(self: Instance(AudioTextToSpeech)) -> Nil

/// Calls `AudioTextToSpeech:GetWaveformAsync`.
@external(javascript, "roblox:yield_method_array", "GetWaveformAsync")
pub fn get_waveform_async(
  self: Instance(AudioTextToSpeech),
  time_range time_range: NumberRange,
  samples samples: Int,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `AudioTextToSpeech:LoadAsync`.
@external(javascript, "roblox:yield_method", "LoadAsync")
pub fn load_async(
  self: Instance(AudioTextToSpeech),
  yield yield: Yield,
) -> asset_fetch_status.AssetFetchStatus

/// Connects to the `AudioTextToSpeech.Ended` event.
@external(javascript, "roblox:event_connect", "Ended")
pub fn on_ended(
  self: Instance(AudioTextToSpeech),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `AudioTextToSpeech.Ended` event.
@external(javascript, "roblox:event_once", "Ended")
pub fn once_ended(
  self: Instance(AudioTextToSpeech),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `AudioTextToSpeech.Ended` fires.
@external(javascript, "roblox:event_wait", "Ended")
pub fn wait_ended(self: Instance(AudioTextToSpeech), yield: Yield) -> Nil

/// Connects to the `AudioTextToSpeech.Looped` event.
@external(javascript, "roblox:event_connect", "Looped")
pub fn on_looped(
  self: Instance(AudioTextToSpeech),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `AudioTextToSpeech.Looped` event.
@external(javascript, "roblox:event_once", "Looped")
pub fn once_looped(
  self: Instance(AudioTextToSpeech),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `AudioTextToSpeech.Looped` fires.
@external(javascript, "roblox:event_wait", "Looped")
pub fn wait_looped(self: Instance(AudioTextToSpeech), yield: Yield) -> Nil

/// Connects to the `AudioTextToSpeech.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioTextToSpeech),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioTextToSpeech.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioTextToSpeech),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioTextToSpeech.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioTextToSpeech),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
