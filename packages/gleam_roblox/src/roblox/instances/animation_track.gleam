import gleam/option.{type Option}
import roblox/enums/animation_priority
import roblox/types.{
  type Animation, type AnimationTrack, type Array, type ClassToken,
  type Connection, type Instance, type Signal, type Unknown, type Variant,
  type Yield,
}

/// Class token for narrowing values to `AnimationTrack`.
pub fn class() -> ClassToken(Instance(AnimationTrack)) {
  types.class_token("AnimationTrack")
}

/// Reads the `Animation` property of `AnimationTrack`.
@external(javascript, "roblox:get_option", "Animation")
pub fn animation(self: Instance(AnimationTrack)) -> Option(Instance(Animation))

/// Reads the `IsPlaying` property of `AnimationTrack`.
@external(javascript, "roblox:get", "IsPlaying")
pub fn is_playing(self: Instance(AnimationTrack)) -> Bool

/// Reads the `Length` property of `AnimationTrack`.
@external(javascript, "roblox:get", "Length")
pub fn length(self: Instance(AnimationTrack)) -> Float

/// Reads the `Looped` property of `AnimationTrack`.
@external(javascript, "roblox:get", "Looped")
pub fn looped(self: Instance(AnimationTrack)) -> Bool

/// Sets the `Looped` property of `AnimationTrack`.
@external(javascript, "roblox:set", "Looped")
pub fn set_looped(self: Instance(AnimationTrack), value value: Bool) -> Nil

/// Reads the `Priority` property of `AnimationTrack`.
@external(javascript, "roblox:get", "Priority")
pub fn priority(
  self: Instance(AnimationTrack),
) -> animation_priority.AnimationPriority

/// Sets the `Priority` property of `AnimationTrack`.
@external(javascript, "roblox:set", "Priority")
pub fn set_priority(
  self: Instance(AnimationTrack),
  value value: animation_priority.AnimationPriority,
) -> Nil

/// Reads the `Speed` property of `AnimationTrack`.
@external(javascript, "roblox:get", "Speed")
pub fn speed(self: Instance(AnimationTrack)) -> Float

/// Reads the `TimePosition` property of `AnimationTrack`.
@external(javascript, "roblox:get", "TimePosition")
pub fn time_position(self: Instance(AnimationTrack)) -> Float

/// Sets the `TimePosition` property of `AnimationTrack`.
@external(javascript, "roblox:set", "TimePosition")
pub fn set_time_position(
  self: Instance(AnimationTrack),
  value value: Float,
) -> Nil

/// Reads the `WeightCurrent` property of `AnimationTrack`.
@external(javascript, "roblox:get", "WeightCurrent")
pub fn weight_current(self: Instance(AnimationTrack)) -> Float

/// Reads the `WeightTarget` property of `AnimationTrack`.
@external(javascript, "roblox:get", "WeightTarget")
pub fn weight_target(self: Instance(AnimationTrack)) -> Float

/// Calls `AnimationTrack:AdjustSpeed`.
@external(javascript, "roblox:method", "AdjustSpeed")
pub fn adjust_speed(self: Instance(AnimationTrack), speed speed: Float) -> Nil

/// Calls `AnimationTrack:AdjustWeight`.
@external(javascript, "roblox:method", "AdjustWeight")
pub fn adjust_weight(
  self: Instance(AnimationTrack),
  weight weight: Float,
  fade_time fade_time: Float,
) -> Nil

/// Calls `AnimationTrack:GetInternalDebugData`.
@external(javascript, "roblox:method", "GetInternalDebugData")
pub fn get_internal_debug_data(self: Instance(AnimationTrack)) -> Variant

/// Calls `AnimationTrack:GetMarkerReachedSignal`.
@external(javascript, "roblox:method", "GetMarkerReachedSignal")
pub fn get_marker_reached_signal(
  self: Instance(AnimationTrack),
  name name: String,
) -> Signal(Variant)

/// Calls `AnimationTrack:GetParameter`.
@external(javascript, "roblox:method", "GetParameter")
pub fn get_parameter(self: Instance(AnimationTrack), key key: String) -> Variant

/// Calls `AnimationTrack:GetParameterDefaults`.
@external(javascript, "roblox:method", "GetParameterDefaults")
pub fn get_parameter_defaults(self: Instance(AnimationTrack)) -> Variant

/// Calls `AnimationTrack:GetTargetInstance`.
@external(javascript, "roblox:method_option", "GetTargetInstance")
pub fn get_target_instance(
  self: Instance(AnimationTrack),
  name name: String,
) -> Option(Instance(Unknown))

/// Calls `AnimationTrack:GetTargetNames`.
@external(javascript, "roblox:method_array", "GetTargetNames")
pub fn get_target_names(self: Instance(AnimationTrack)) -> Array(Variant)

/// Calls `AnimationTrack:GetTimeOfKeyframe`.
@external(javascript, "roblox:method", "GetTimeOfKeyframe")
pub fn get_time_of_keyframe(
  self: Instance(AnimationTrack),
  keyframe_name keyframe_name: String,
) -> Float

/// Calls `AnimationTrack:Play`.
@external(javascript, "roblox:method", "Play")
pub fn play(
  self: Instance(AnimationTrack),
  fade_time fade_time: Float,
  weight weight: Float,
  speed speed: Float,
) -> Nil

/// Calls `AnimationTrack:SetParameter`.
@external(javascript, "roblox:method", "SetParameter")
pub fn set_parameter(
  self: Instance(AnimationTrack),
  key key: String,
  value value: Variant,
) -> Nil

/// Calls `AnimationTrack:SetTargetInstance`.
@external(javascript, "roblox:method", "SetTargetInstance")
pub fn set_target_instance(
  self: Instance(AnimationTrack),
  name name: String,
  target target: Instance(sub_1),
) -> Nil

/// Calls `AnimationTrack:Stop`.
@external(javascript, "roblox:method", "Stop")
pub fn stop(self: Instance(AnimationTrack), fade_time fade_time: Float) -> Nil

/// Connects to the `AnimationTrack.DidLoop` event.
@external(javascript, "roblox:event_connect", "DidLoop")
pub fn on_did_loop(
  self: Instance(AnimationTrack),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `AnimationTrack.DidLoop` event.
@external(javascript, "roblox:event_once", "DidLoop")
pub fn once_did_loop(
  self: Instance(AnimationTrack),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `AnimationTrack.DidLoop` fires.
@external(javascript, "roblox:event_wait", "DidLoop")
pub fn wait_did_loop(self: Instance(AnimationTrack), yield: Yield) -> Nil

/// Connects to the `AnimationTrack.Ended` event.
@external(javascript, "roblox:event_connect", "Ended")
pub fn on_ended(
  self: Instance(AnimationTrack),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `AnimationTrack.Ended` event.
@external(javascript, "roblox:event_once", "Ended")
pub fn once_ended(
  self: Instance(AnimationTrack),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `AnimationTrack.Ended` fires.
@external(javascript, "roblox:event_wait", "Ended")
pub fn wait_ended(self: Instance(AnimationTrack), yield: Yield) -> Nil

/// Connects to the `AnimationTrack.KeyframeReached` event.
@external(javascript, "roblox:event_connect", "KeyframeReached")
pub fn on_keyframe_reached(
  self: Instance(AnimationTrack),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `AnimationTrack.KeyframeReached` event.
@external(javascript, "roblox:event_once", "KeyframeReached")
pub fn once_keyframe_reached(
  self: Instance(AnimationTrack),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `AnimationTrack.KeyframeReached` fires.
@external(javascript, "roblox:event_wait", "KeyframeReached")
pub fn wait_keyframe_reached(
  self: Instance(AnimationTrack),
  yield: Yield,
) -> String

/// Connects to the `AnimationTrack.Stopped` event.
@external(javascript, "roblox:event_connect", "Stopped")
pub fn on_stopped(
  self: Instance(AnimationTrack),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `AnimationTrack.Stopped` event.
@external(javascript, "roblox:event_once", "Stopped")
pub fn once_stopped(
  self: Instance(AnimationTrack),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `AnimationTrack.Stopped` fires.
@external(javascript, "roblox:event_wait", "Stopped")
pub fn wait_stopped(self: Instance(AnimationTrack), yield: Yield) -> Nil
