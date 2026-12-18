import roblox/enums/roll_off_mode
import roblox/types.{
  type Array, type ClassToken, type Connection, type Content, type ContentId,
  type GuiBase2d, type GuiObject, type Instance, type Variant, type Vector2,
  type VideoFrame, type Yield,
}

/// Class token for narrowing values to `VideoFrame`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(VideoFrame)))) {
  types.class_token("VideoFrame")
}

/// Creates a new `VideoFrame` instance.
@external(javascript, "roblox:new", "VideoFrame")
pub fn new() -> Instance(GuiBase2d(GuiObject(VideoFrame)))

/// Reads the `IsLoaded` property of `VideoFrame`.
@external(javascript, "roblox:get", "IsLoaded")
pub fn is_loaded(self: Instance(GuiBase2d(GuiObject(VideoFrame)))) -> Bool

/// Reads the `Looped` property of `VideoFrame`.
@external(javascript, "roblox:get", "Looped")
pub fn looped(self: Instance(GuiBase2d(GuiObject(VideoFrame)))) -> Bool

/// Sets the `Looped` property of `VideoFrame`.
@external(javascript, "roblox:set", "Looped")
pub fn set_looped(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  value value: Bool,
) -> Nil

/// Reads the `Playing` property of `VideoFrame`.
@external(javascript, "roblox:get", "Playing")
pub fn playing(self: Instance(GuiBase2d(GuiObject(VideoFrame)))) -> Bool

/// Sets the `Playing` property of `VideoFrame`.
@external(javascript, "roblox:set", "Playing")
pub fn set_playing(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  value value: Bool,
) -> Nil

/// Reads the `Resolution` property of `VideoFrame`.
@external(javascript, "roblox:get", "Resolution")
pub fn resolution(self: Instance(GuiBase2d(GuiObject(VideoFrame)))) -> Vector2

/// Reads the `RollOffMaxDistance` property of `VideoFrame`.
@external(javascript, "roblox:get", "RollOffMaxDistance")
pub fn roll_off_max_distance(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
) -> Float

/// Sets the `RollOffMaxDistance` property of `VideoFrame`.
@external(javascript, "roblox:set", "RollOffMaxDistance")
pub fn set_roll_off_max_distance(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  value value: Float,
) -> Nil

/// Reads the `RollOffMinDistance` property of `VideoFrame`.
@external(javascript, "roblox:get", "RollOffMinDistance")
pub fn roll_off_min_distance(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
) -> Float

/// Sets the `RollOffMinDistance` property of `VideoFrame`.
@external(javascript, "roblox:set", "RollOffMinDistance")
pub fn set_roll_off_min_distance(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  value value: Float,
) -> Nil

/// Reads the `RollOffMode` property of `VideoFrame`.
@external(javascript, "roblox:get", "RollOffMode")
pub fn roll_off_mode(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
) -> roll_off_mode.RollOffMode

/// Sets the `RollOffMode` property of `VideoFrame`.
@external(javascript, "roblox:set", "RollOffMode")
pub fn set_roll_off_mode(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  value value: roll_off_mode.RollOffMode,
) -> Nil

/// Reads the `TimeLength` property of `VideoFrame`.
@external(javascript, "roblox:get", "TimeLength")
pub fn time_length(self: Instance(GuiBase2d(GuiObject(VideoFrame)))) -> Float

/// Reads the `TimePosition` property of `VideoFrame`.
@external(javascript, "roblox:get", "TimePosition")
pub fn time_position(self: Instance(GuiBase2d(GuiObject(VideoFrame)))) -> Float

/// Sets the `TimePosition` property of `VideoFrame`.
@external(javascript, "roblox:set", "TimePosition")
pub fn set_time_position(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  value value: Float,
) -> Nil

/// Reads the `Video` property of `VideoFrame`.
@external(javascript, "roblox:get", "Video")
pub fn video(self: Instance(GuiBase2d(GuiObject(VideoFrame)))) -> ContentId

/// Sets the `Video` property of `VideoFrame`.
@external(javascript, "roblox:set", "Video")
pub fn set_video(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  value value: ContentId,
) -> Nil

/// Reads the `VideoContent` property of `VideoFrame`.
@external(javascript, "roblox:get", "VideoContent")
pub fn video_content(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
) -> Content

/// Sets the `VideoContent` property of `VideoFrame`.
@external(javascript, "roblox:set", "VideoContent")
pub fn set_video_content(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  value value: Content,
) -> Nil

/// Reads the `Volume` property of `VideoFrame`.
@external(javascript, "roblox:get", "Volume")
pub fn volume(self: Instance(GuiBase2d(GuiObject(VideoFrame)))) -> Float

/// Sets the `Volume` property of `VideoFrame`.
@external(javascript, "roblox:set", "Volume")
pub fn set_volume(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  value value: Float,
) -> Nil

/// Calls `VideoFrame:Pause`.
@external(javascript, "roblox:method", "Pause")
pub fn pause(self: Instance(GuiBase2d(GuiObject(VideoFrame)))) -> Nil

/// Calls `VideoFrame:Play`.
@external(javascript, "roblox:method", "Play")
pub fn play(self: Instance(GuiBase2d(GuiObject(VideoFrame)))) -> Nil

/// Connects to the `VideoFrame.DidLoop` event.
@external(javascript, "roblox:event_connect", "DidLoop")
pub fn on_did_loop(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `VideoFrame.DidLoop` event.
@external(javascript, "roblox:event_once", "DidLoop")
pub fn once_did_loop(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `VideoFrame.DidLoop` fires.
@external(javascript, "roblox:event_wait", "DidLoop")
pub fn wait_did_loop(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  yield: Yield,
) -> String

/// Connects to the `VideoFrame.Ended` event.
@external(javascript, "roblox:event_connect", "Ended")
pub fn on_ended(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `VideoFrame.Ended` event.
@external(javascript, "roblox:event_once", "Ended")
pub fn once_ended(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `VideoFrame.Ended` fires.
@external(javascript, "roblox:event_wait", "Ended")
pub fn wait_ended(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  yield: Yield,
) -> String

/// Connects to the `VideoFrame.Loaded` event.
@external(javascript, "roblox:event_connect", "Loaded")
pub fn on_loaded(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `VideoFrame.Loaded` event.
@external(javascript, "roblox:event_once", "Loaded")
pub fn once_loaded(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `VideoFrame.Loaded` fires.
@external(javascript, "roblox:event_wait", "Loaded")
pub fn wait_loaded(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  yield: Yield,
) -> String

/// Connects to the `VideoFrame.Paused` event.
@external(javascript, "roblox:event_connect", "Paused")
pub fn on_paused(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `VideoFrame.Paused` event.
@external(javascript, "roblox:event_once", "Paused")
pub fn once_paused(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `VideoFrame.Paused` fires.
@external(javascript, "roblox:event_wait", "Paused")
pub fn wait_paused(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  yield: Yield,
) -> String

/// Connects to the `VideoFrame.Played` event.
@external(javascript, "roblox:event_connect", "Played")
pub fn on_played(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `VideoFrame.Played` event.
@external(javascript, "roblox:event_once", "Played")
pub fn once_played(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `VideoFrame.Played` fires.
@external(javascript, "roblox:event_wait", "Played")
pub fn wait_played(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  yield: Yield,
) -> String

/// Connects to the `VideoFrame.SubtitlesChanged` event.
@external(javascript, "roblox:event_connect", "SubtitlesChanged")
pub fn on_subtitles_changed(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  notify: fn(Array(Variant)) -> Nil,
) -> Connection

/// Connects once to the `VideoFrame.SubtitlesChanged` event.
@external(javascript, "roblox:event_once", "SubtitlesChanged")
pub fn once_subtitles_changed(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  notify: fn(Array(Variant)) -> Nil,
) -> Connection

/// Yields until `VideoFrame.SubtitlesChanged` fires.
@external(javascript, "roblox:event_wait", "SubtitlesChanged")
pub fn wait_subtitles_changed(
  self: Instance(GuiBase2d(GuiObject(VideoFrame))),
  yield: Yield,
) -> Array(Variant)
