import gleam/option.{type Option}
import roblox/enums/roll_off_mode
import roblox/types.{
  type ClassToken, type Connection, type Content, type ContentId, type Instance,
  type NumberRange, type Sound, type SoundGroup, type Yield,
}

/// Class token for narrowing values to `Sound`.
pub fn class() -> ClassToken(Instance(Sound)) {
  types.class_token("Sound")
}

/// Creates a new `Sound` instance.
@external(javascript, "roblox:new", "Sound")
pub fn new() -> Instance(Sound)

/// Reads the `AcousticSimulationEnabled` property of `Sound`.
@external(javascript, "roblox:get", "AcousticSimulationEnabled")
pub fn acoustic_simulation_enabled(self: Instance(Sound)) -> Bool

/// Sets the `AcousticSimulationEnabled` property of `Sound`.
@external(javascript, "roblox:set", "AcousticSimulationEnabled")
pub fn set_acoustic_simulation_enabled(
  self: Instance(Sound),
  value value: Bool,
) -> Nil

/// Reads the `AudioContent` property of `Sound`.
@external(javascript, "roblox:get", "AudioContent")
pub fn audio_content(self: Instance(Sound)) -> Content

/// Sets the `AudioContent` property of `Sound`.
@external(javascript, "roblox:set", "AudioContent")
pub fn set_audio_content(self: Instance(Sound), value value: Content) -> Nil

/// Reads the `IsLoaded` property of `Sound`.
@external(javascript, "roblox:get", "IsLoaded")
pub fn is_loaded(self: Instance(Sound)) -> Bool

/// Reads the `LoopRegion` property of `Sound`.
@external(javascript, "roblox:get", "LoopRegion")
pub fn loop_region(self: Instance(Sound)) -> NumberRange

/// Sets the `LoopRegion` property of `Sound`.
@external(javascript, "roblox:set", "LoopRegion")
pub fn set_loop_region(self: Instance(Sound), value value: NumberRange) -> Nil

/// Reads the `Looped` property of `Sound`.
@external(javascript, "roblox:get", "Looped")
pub fn looped(self: Instance(Sound)) -> Bool

/// Sets the `Looped` property of `Sound`.
@external(javascript, "roblox:set", "Looped")
pub fn set_looped(self: Instance(Sound), value value: Bool) -> Nil

/// Reads the `PlayOnRemove` property of `Sound`.
@external(javascript, "roblox:get", "PlayOnRemove")
pub fn play_on_remove(self: Instance(Sound)) -> Bool

/// Sets the `PlayOnRemove` property of `Sound`.
@external(javascript, "roblox:set", "PlayOnRemove")
pub fn set_play_on_remove(self: Instance(Sound), value value: Bool) -> Nil

/// Reads the `PlaybackLoudness` property of `Sound`.
@external(javascript, "roblox:get", "PlaybackLoudness")
pub fn playback_loudness(self: Instance(Sound)) -> Float

/// Reads the `PlaybackRegion` property of `Sound`.
@external(javascript, "roblox:get", "PlaybackRegion")
pub fn playback_region(self: Instance(Sound)) -> NumberRange

/// Sets the `PlaybackRegion` property of `Sound`.
@external(javascript, "roblox:set", "PlaybackRegion")
pub fn set_playback_region(
  self: Instance(Sound),
  value value: NumberRange,
) -> Nil

/// Reads the `PlaybackRegionsEnabled` property of `Sound`.
@external(javascript, "roblox:get", "PlaybackRegionsEnabled")
pub fn playback_regions_enabled(self: Instance(Sound)) -> Bool

/// Sets the `PlaybackRegionsEnabled` property of `Sound`.
@external(javascript, "roblox:set", "PlaybackRegionsEnabled")
pub fn set_playback_regions_enabled(
  self: Instance(Sound),
  value value: Bool,
) -> Nil

/// Reads the `PlaybackSpeed` property of `Sound`.
@external(javascript, "roblox:get", "PlaybackSpeed")
pub fn playback_speed(self: Instance(Sound)) -> Float

/// Sets the `PlaybackSpeed` property of `Sound`.
@external(javascript, "roblox:set", "PlaybackSpeed")
pub fn set_playback_speed(self: Instance(Sound), value value: Float) -> Nil

/// Reads the `Playing` property of `Sound`.
@external(javascript, "roblox:get", "Playing")
pub fn playing(self: Instance(Sound)) -> Bool

/// Sets the `Playing` property of `Sound`.
@external(javascript, "roblox:set", "Playing")
pub fn set_playing(self: Instance(Sound), value value: Bool) -> Nil

/// Reads the `RollOffMaxDistance` property of `Sound`.
@external(javascript, "roblox:get", "RollOffMaxDistance")
pub fn roll_off_max_distance(self: Instance(Sound)) -> Float

/// Sets the `RollOffMaxDistance` property of `Sound`.
@external(javascript, "roblox:set", "RollOffMaxDistance")
pub fn set_roll_off_max_distance(
  self: Instance(Sound),
  value value: Float,
) -> Nil

/// Reads the `RollOffMinDistance` property of `Sound`.
@external(javascript, "roblox:get", "RollOffMinDistance")
pub fn roll_off_min_distance(self: Instance(Sound)) -> Float

/// Sets the `RollOffMinDistance` property of `Sound`.
@external(javascript, "roblox:set", "RollOffMinDistance")
pub fn set_roll_off_min_distance(
  self: Instance(Sound),
  value value: Float,
) -> Nil

/// Reads the `RollOffMode` property of `Sound`.
@external(javascript, "roblox:get", "RollOffMode")
pub fn roll_off_mode(self: Instance(Sound)) -> roll_off_mode.RollOffMode

/// Sets the `RollOffMode` property of `Sound`.
@external(javascript, "roblox:set", "RollOffMode")
pub fn set_roll_off_mode(
  self: Instance(Sound),
  value value: roll_off_mode.RollOffMode,
) -> Nil

/// Reads the `SoundGroup` property of `Sound`.
@external(javascript, "roblox:get_option", "SoundGroup")
pub fn sound_group(self: Instance(Sound)) -> Option(Instance(SoundGroup))

/// Sets the `SoundGroup` property of `Sound`.
@external(javascript, "roblox:set_option", "SoundGroup")
pub fn set_sound_group(
  self: Instance(Sound),
  value value: Option(Instance(SoundGroup)),
) -> Nil

/// Reads the `SoundId` property of `Sound`.
@external(javascript, "roblox:get", "SoundId")
pub fn sound_id(self: Instance(Sound)) -> ContentId

/// Sets the `SoundId` property of `Sound`.
@external(javascript, "roblox:set", "SoundId")
pub fn set_sound_id(self: Instance(Sound), value value: ContentId) -> Nil

/// Reads the `TimeLength` property of `Sound`.
@external(javascript, "roblox:get", "TimeLength")
pub fn time_length(self: Instance(Sound)) -> Float

/// Reads the `TimePosition` property of `Sound`.
@external(javascript, "roblox:get", "TimePosition")
pub fn time_position(self: Instance(Sound)) -> Float

/// Sets the `TimePosition` property of `Sound`.
@external(javascript, "roblox:set", "TimePosition")
pub fn set_time_position(self: Instance(Sound), value value: Float) -> Nil

/// Reads the `Volume` property of `Sound`.
@external(javascript, "roblox:get", "Volume")
pub fn volume(self: Instance(Sound)) -> Float

/// Sets the `Volume` property of `Sound`.
@external(javascript, "roblox:set", "Volume")
pub fn set_volume(self: Instance(Sound), value value: Float) -> Nil

/// Calls `Sound:Pause`.
@external(javascript, "roblox:method", "Pause")
pub fn pause(self: Instance(Sound)) -> Nil

/// Calls `Sound:Play`.
@external(javascript, "roblox:method", "Play")
pub fn play(self: Instance(Sound)) -> Nil

/// Calls `Sound:Resume`.
@external(javascript, "roblox:method", "Resume")
pub fn resume(self: Instance(Sound)) -> Nil

/// Calls `Sound:Stop`.
@external(javascript, "roblox:method", "Stop")
pub fn stop(self: Instance(Sound)) -> Nil

/// Connects to the `Sound.DidLoop` event.
@external(javascript, "roblox:event_connect", "DidLoop")
pub fn on_did_loop(
  self: Instance(Sound),
  notify: fn(String, Int) -> Nil,
) -> Connection

/// Connects once to the `Sound.DidLoop` event.
@external(javascript, "roblox:event_once", "DidLoop")
pub fn once_did_loop(
  self: Instance(Sound),
  notify: fn(String, Int) -> Nil,
) -> Connection

/// Yields until `Sound.DidLoop` fires.
@external(javascript, "roblox:event_wait_tuple", "DidLoop")
pub fn wait_did_loop(self: Instance(Sound), yield: Yield) -> #(String, Int)

/// Connects to the `Sound.Ended` event.
@external(javascript, "roblox:event_connect", "Ended")
pub fn on_ended(self: Instance(Sound), notify: fn(String) -> Nil) -> Connection

/// Connects once to the `Sound.Ended` event.
@external(javascript, "roblox:event_once", "Ended")
pub fn once_ended(
  self: Instance(Sound),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `Sound.Ended` fires.
@external(javascript, "roblox:event_wait", "Ended")
pub fn wait_ended(self: Instance(Sound), yield: Yield) -> String

/// Connects to the `Sound.Loaded` event.
@external(javascript, "roblox:event_connect", "Loaded")
pub fn on_loaded(self: Instance(Sound), notify: fn(String) -> Nil) -> Connection

/// Connects once to the `Sound.Loaded` event.
@external(javascript, "roblox:event_once", "Loaded")
pub fn once_loaded(
  self: Instance(Sound),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `Sound.Loaded` fires.
@external(javascript, "roblox:event_wait", "Loaded")
pub fn wait_loaded(self: Instance(Sound), yield: Yield) -> String

/// Connects to the `Sound.Paused` event.
@external(javascript, "roblox:event_connect", "Paused")
pub fn on_paused(self: Instance(Sound), notify: fn(String) -> Nil) -> Connection

/// Connects once to the `Sound.Paused` event.
@external(javascript, "roblox:event_once", "Paused")
pub fn once_paused(
  self: Instance(Sound),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `Sound.Paused` fires.
@external(javascript, "roblox:event_wait", "Paused")
pub fn wait_paused(self: Instance(Sound), yield: Yield) -> String

/// Connects to the `Sound.Played` event.
@external(javascript, "roblox:event_connect", "Played")
pub fn on_played(self: Instance(Sound), notify: fn(String) -> Nil) -> Connection

/// Connects once to the `Sound.Played` event.
@external(javascript, "roblox:event_once", "Played")
pub fn once_played(
  self: Instance(Sound),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `Sound.Played` fires.
@external(javascript, "roblox:event_wait", "Played")
pub fn wait_played(self: Instance(Sound), yield: Yield) -> String

/// Connects to the `Sound.Resumed` event.
@external(javascript, "roblox:event_connect", "Resumed")
pub fn on_resumed(
  self: Instance(Sound),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `Sound.Resumed` event.
@external(javascript, "roblox:event_once", "Resumed")
pub fn once_resumed(
  self: Instance(Sound),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `Sound.Resumed` fires.
@external(javascript, "roblox:event_wait", "Resumed")
pub fn wait_resumed(self: Instance(Sound), yield: Yield) -> String

/// Connects to the `Sound.Stopped` event.
@external(javascript, "roblox:event_connect", "Stopped")
pub fn on_stopped(
  self: Instance(Sound),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `Sound.Stopped` event.
@external(javascript, "roblox:event_once", "Stopped")
pub fn once_stopped(
  self: Instance(Sound),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `Sound.Stopped` fires.
@external(javascript, "roblox:event_wait", "Stopped")
pub fn wait_stopped(self: Instance(Sound), yield: Yield) -> String
