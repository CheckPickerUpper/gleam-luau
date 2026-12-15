import roblox/enums/playback_state
import roblox/types.{
  type ClassToken, type Connection, type Instance, type TweenBase, type Unknown,
  type Yield,
}

/// Class token for narrowing values to `TweenBase`.
pub fn class() -> ClassToken(Instance(TweenBase(Unknown))) {
  types.class_token("TweenBase")
}

/// Reads the `PlaybackState` property of `TweenBase`.
@external(javascript, "roblox:get", "PlaybackState")
pub fn playback_state(
  self: Instance(TweenBase(sub)),
) -> playback_state.PlaybackState

/// Calls `TweenBase:Cancel`.
@external(javascript, "roblox:method", "Cancel")
pub fn cancel(self: Instance(TweenBase(sub))) -> Nil

/// Calls `TweenBase:Pause`.
@external(javascript, "roblox:method", "Pause")
pub fn pause(self: Instance(TweenBase(sub))) -> Nil

/// Calls `TweenBase:Play`.
@external(javascript, "roblox:method", "Play")
pub fn play(self: Instance(TweenBase(sub))) -> Nil

/// Connects to the `TweenBase.Completed` event.
@external(javascript, "roblox:event_connect", "Completed")
pub fn on_completed(
  self: Instance(TweenBase(sub)),
  notify: fn(playback_state.PlaybackState) -> Nil,
) -> Connection

/// Connects once to the `TweenBase.Completed` event.
@external(javascript, "roblox:event_once", "Completed")
pub fn once_completed(
  self: Instance(TweenBase(sub)),
  notify: fn(playback_state.PlaybackState) -> Nil,
) -> Connection

/// Yields until `TweenBase.Completed` fires.
@external(javascript, "roblox:event_wait", "Completed")
pub fn wait_completed(
  self: Instance(TweenBase(sub)),
  yield: Yield,
) -> playback_state.PlaybackState
