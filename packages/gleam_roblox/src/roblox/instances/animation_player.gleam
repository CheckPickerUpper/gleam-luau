import roblox/types.{
  type AnimationPlayer, type ClassToken, type Connection, type Content,
  type Instance, type Variant, type Yield,
}

/// Class token for narrowing values to `AnimationPlayer`.
pub fn class() -> ClassToken(Instance(AnimationPlayer)) {
  types.class_token("AnimationPlayer")
}

/// Creates a new `AnimationPlayer` instance.
@external(javascript, "roblox:new", "AnimationPlayer")
pub fn new() -> Instance(AnimationPlayer)

/// Reads the `AnimationContent` property of `AnimationPlayer`.
@external(javascript, "roblox:get", "AnimationContent")
pub fn animation_content(self: Instance(AnimationPlayer)) -> Content

/// Sets the `AnimationContent` property of `AnimationPlayer`.
@external(javascript, "roblox:set", "AnimationContent")
pub fn set_animation_content(
  self: Instance(AnimationPlayer),
  value value: Content,
) -> Nil

/// Reads the `AutoPlay` property of `AnimationPlayer`.
@external(javascript, "roblox:get", "AutoPlay")
pub fn auto_play(self: Instance(AnimationPlayer)) -> Bool

/// Sets the `AutoPlay` property of `AnimationPlayer`.
@external(javascript, "roblox:set", "AutoPlay")
pub fn set_auto_play(self: Instance(AnimationPlayer), value value: Bool) -> Nil

/// Reads the `Enabled` property of `AnimationPlayer`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(AnimationPlayer)) -> Bool

/// Sets the `Enabled` property of `AnimationPlayer`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(AnimationPlayer), value value: Bool) -> Nil

/// Reads the `IsPlaying` property of `AnimationPlayer`.
@external(javascript, "roblox:get", "IsPlaying")
pub fn is_playing(self: Instance(AnimationPlayer)) -> Bool

/// Reads the `Loop` property of `AnimationPlayer`.
@external(javascript, "roblox:get", "Loop")
pub fn loop(self: Instance(AnimationPlayer)) -> Bool

/// Sets the `Loop` property of `AnimationPlayer`.
@external(javascript, "roblox:set", "Loop")
pub fn set_loop(self: Instance(AnimationPlayer), value value: Bool) -> Nil

/// Reads the `Speed` property of `AnimationPlayer`.
@external(javascript, "roblox:get", "Speed")
pub fn speed(self: Instance(AnimationPlayer)) -> Float

/// Sets the `Speed` property of `AnimationPlayer`.
@external(javascript, "roblox:set", "Speed")
pub fn set_speed(self: Instance(AnimationPlayer), value value: Float) -> Nil

/// Reads the `TimePosition` property of `AnimationPlayer`.
@external(javascript, "roblox:get", "TimePosition")
pub fn time_position(self: Instance(AnimationPlayer)) -> Float

/// Sets the `TimePosition` property of `AnimationPlayer`.
@external(javascript, "roblox:set", "TimePosition")
pub fn set_time_position(
  self: Instance(AnimationPlayer),
  value value: Float,
) -> Nil

/// Calls `AnimationPlayer:GetParameter`.
@external(javascript, "roblox:method", "GetParameter")
pub fn get_parameter(
  self: Instance(AnimationPlayer),
  name name: String,
) -> Variant

/// Calls `AnimationPlayer:Pause`.
@external(javascript, "roblox:method", "Pause")
pub fn pause(self: Instance(AnimationPlayer)) -> Nil

/// Calls `AnimationPlayer:Play`.
@external(javascript, "roblox:method", "Play")
pub fn play(self: Instance(AnimationPlayer)) -> Nil

/// Calls `AnimationPlayer:SetParameter`.
@external(javascript, "roblox:method", "SetParameter")
pub fn set_parameter(
  self: Instance(AnimationPlayer),
  name name: String,
  value value: Variant,
) -> Nil

/// Calls `AnimationPlayer:Stop`.
@external(javascript, "roblox:method", "Stop")
pub fn stop(self: Instance(AnimationPlayer)) -> Nil

/// Connects to the `AnimationPlayer.Ended` event.
@external(javascript, "roblox:event_connect", "Ended")
pub fn on_ended(
  self: Instance(AnimationPlayer),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `AnimationPlayer.Ended` event.
@external(javascript, "roblox:event_once", "Ended")
pub fn once_ended(
  self: Instance(AnimationPlayer),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `AnimationPlayer.Ended` fires.
@external(javascript, "roblox:event_wait", "Ended")
pub fn wait_ended(self: Instance(AnimationPlayer), yield: Yield) -> Nil

/// Connects to the `AnimationPlayer.Stopped` event.
@external(javascript, "roblox:event_connect", "Stopped")
pub fn on_stopped(
  self: Instance(AnimationPlayer),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `AnimationPlayer.Stopped` event.
@external(javascript, "roblox:event_once", "Stopped")
pub fn once_stopped(
  self: Instance(AnimationPlayer),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `AnimationPlayer.Stopped` fires.
@external(javascript, "roblox:event_wait", "Stopped")
pub fn wait_stopped(self: Instance(AnimationPlayer), yield: Yield) -> Nil
