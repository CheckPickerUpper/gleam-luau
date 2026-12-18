import roblox/enums/asset_fetch_status
import roblox/types.{
  type Array, type ClassToken, type Connection, type Content, type Instance,
  type Unknown, type Variant, type Vector2, type VideoPlayer, type Wire,
  type Yield,
}

/// Class token for narrowing values to `VideoPlayer`.
pub fn class() -> ClassToken(Instance(VideoPlayer)) {
  types.class_token("VideoPlayer")
}

/// Creates a new `VideoPlayer` instance.
@external(javascript, "roblox:new", "VideoPlayer")
pub fn new() -> Instance(VideoPlayer)

/// Reads the `IsLoaded` property of `VideoPlayer`.
@external(javascript, "roblox:get", "IsLoaded")
pub fn is_loaded(self: Instance(VideoPlayer)) -> Bool

/// Reads the `IsPlaying` property of `VideoPlayer`.
@external(javascript, "roblox:get", "IsPlaying")
pub fn is_playing(self: Instance(VideoPlayer)) -> Bool

/// Reads the `Looping` property of `VideoPlayer`.
@external(javascript, "roblox:get", "Looping")
pub fn looping(self: Instance(VideoPlayer)) -> Bool

/// Sets the `Looping` property of `VideoPlayer`.
@external(javascript, "roblox:set", "Looping")
pub fn set_looping(self: Instance(VideoPlayer), value value: Bool) -> Nil

/// Reads the `PlaybackSpeed` property of `VideoPlayer`.
@external(javascript, "roblox:get", "PlaybackSpeed")
pub fn playback_speed(self: Instance(VideoPlayer)) -> Float

/// Sets the `PlaybackSpeed` property of `VideoPlayer`.
@external(javascript, "roblox:set", "PlaybackSpeed")
pub fn set_playback_speed(
  self: Instance(VideoPlayer),
  value value: Float,
) -> Nil

/// Reads the `Resolution` property of `VideoPlayer`.
@external(javascript, "roblox:get", "Resolution")
pub fn resolution(self: Instance(VideoPlayer)) -> Vector2

/// Reads the `TimeLength` property of `VideoPlayer`.
@external(javascript, "roblox:get", "TimeLength")
pub fn time_length(self: Instance(VideoPlayer)) -> Float

/// Reads the `TimePosition` property of `VideoPlayer`.
@external(javascript, "roblox:get", "TimePosition")
pub fn time_position(self: Instance(VideoPlayer)) -> Float

/// Sets the `TimePosition` property of `VideoPlayer`.
@external(javascript, "roblox:set", "TimePosition")
pub fn set_time_position(self: Instance(VideoPlayer), value value: Float) -> Nil

/// Reads the `VideoContent` property of `VideoPlayer`.
@external(javascript, "roblox:get", "VideoContent")
pub fn video_content(self: Instance(VideoPlayer)) -> Content

/// Sets the `VideoContent` property of `VideoPlayer`.
@external(javascript, "roblox:set", "VideoContent")
pub fn set_video_content(
  self: Instance(VideoPlayer),
  value value: Content,
) -> Nil

/// Reads the `Volume` property of `VideoPlayer`.
@external(javascript, "roblox:get", "Volume")
pub fn volume(self: Instance(VideoPlayer)) -> Float

/// Sets the `Volume` property of `VideoPlayer`.
@external(javascript, "roblox:set", "Volume")
pub fn set_volume(self: Instance(VideoPlayer), value value: Float) -> Nil

/// Calls `VideoPlayer:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(VideoPlayer),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `VideoPlayer:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(VideoPlayer)) -> Array(Variant)

/// Calls `VideoPlayer:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(VideoPlayer)) -> Array(Variant)

/// Calls `VideoPlayer:Pause`.
@external(javascript, "roblox:method", "Pause")
pub fn pause(self: Instance(VideoPlayer)) -> Nil

/// Calls `VideoPlayer:Play`.
@external(javascript, "roblox:method", "Play")
pub fn play(self: Instance(VideoPlayer)) -> Nil

/// Calls `VideoPlayer:Unload`.
@external(javascript, "roblox:method", "Unload")
pub fn unload(self: Instance(VideoPlayer)) -> Nil

/// Calls `VideoPlayer:LoadAsync`.
@external(javascript, "roblox:yield_method", "LoadAsync")
pub fn load_async(
  self: Instance(VideoPlayer),
  yield yield: Yield,
) -> asset_fetch_status.AssetFetchStatus

/// Connects to the `VideoPlayer.DidEnd` event.
@external(javascript, "roblox:event_connect", "DidEnd")
pub fn on_did_end(
  self: Instance(VideoPlayer),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `VideoPlayer.DidEnd` event.
@external(javascript, "roblox:event_once", "DidEnd")
pub fn once_did_end(
  self: Instance(VideoPlayer),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `VideoPlayer.DidEnd` fires.
@external(javascript, "roblox:event_wait", "DidEnd")
pub fn wait_did_end(self: Instance(VideoPlayer), yield: Yield) -> Nil

/// Connects to the `VideoPlayer.DidLoop` event.
@external(javascript, "roblox:event_connect", "DidLoop")
pub fn on_did_loop(
  self: Instance(VideoPlayer),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `VideoPlayer.DidLoop` event.
@external(javascript, "roblox:event_once", "DidLoop")
pub fn once_did_loop(
  self: Instance(VideoPlayer),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `VideoPlayer.DidLoop` fires.
@external(javascript, "roblox:event_wait", "DidLoop")
pub fn wait_did_loop(self: Instance(VideoPlayer), yield: Yield) -> Nil

/// Connects to the `VideoPlayer.PlayFailed` event.
@external(javascript, "roblox:event_connect", "PlayFailed")
pub fn on_play_failed(
  self: Instance(VideoPlayer),
  notify: fn(asset_fetch_status.AssetFetchStatus) -> Nil,
) -> Connection

/// Connects once to the `VideoPlayer.PlayFailed` event.
@external(javascript, "roblox:event_once", "PlayFailed")
pub fn once_play_failed(
  self: Instance(VideoPlayer),
  notify: fn(asset_fetch_status.AssetFetchStatus) -> Nil,
) -> Connection

/// Yields until `VideoPlayer.PlayFailed` fires.
@external(javascript, "roblox:event_wait", "PlayFailed")
pub fn wait_play_failed(
  self: Instance(VideoPlayer),
  yield: Yield,
) -> asset_fetch_status.AssetFetchStatus

/// Connects to the `VideoPlayer.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(VideoPlayer),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `VideoPlayer.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(VideoPlayer),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `VideoPlayer.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(VideoPlayer),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
