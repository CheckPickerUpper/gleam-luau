import roblox/enums/haptic_effect_type
import roblox/types.{
  type Array, type ClassToken, type Connection, type HapticEffect, type Instance,
  type Variant, type Vector3, type Yield,
}

/// Class token for narrowing values to `HapticEffect`.
pub fn class() -> ClassToken(Instance(HapticEffect)) {
  types.class_token("HapticEffect")
}

/// Creates a new `HapticEffect` instance.
@external(javascript, "roblox:new", "HapticEffect")
pub fn new() -> Instance(HapticEffect)

/// Reads the `Looped` property of `HapticEffect`.
@external(javascript, "roblox:get", "Looped")
pub fn looped(self: Instance(HapticEffect)) -> Bool

/// Sets the `Looped` property of `HapticEffect`.
@external(javascript, "roblox:set", "Looped")
pub fn set_looped(self: Instance(HapticEffect), value value: Bool) -> Nil

/// Reads the `Position` property of `HapticEffect`.
@external(javascript, "roblox:get", "Position")
pub fn position(self: Instance(HapticEffect)) -> Vector3

/// Sets the `Position` property of `HapticEffect`.
@external(javascript, "roblox:set", "Position")
pub fn set_position(self: Instance(HapticEffect), value value: Vector3) -> Nil

/// Reads the `Radius` property of `HapticEffect`.
@external(javascript, "roblox:get", "Radius")
pub fn radius(self: Instance(HapticEffect)) -> Float

/// Sets the `Radius` property of `HapticEffect`.
@external(javascript, "roblox:set", "Radius")
pub fn set_radius(self: Instance(HapticEffect), value value: Float) -> Nil

/// Reads the `Type` property of `HapticEffect`.
@external(javascript, "roblox:get", "Type")
pub fn type_(
  self: Instance(HapticEffect),
) -> haptic_effect_type.HapticEffectType

/// Sets the `Type` property of `HapticEffect`.
@external(javascript, "roblox:set", "Type")
pub fn set_type(
  self: Instance(HapticEffect),
  value value: haptic_effect_type.HapticEffectType,
) -> Nil

/// Calls `HapticEffect:GetWaveformKeys`.
@external(javascript, "roblox:method_array", "GetWaveformKeys")
pub fn get_waveform_keys(self: Instance(HapticEffect)) -> Array(Variant)

/// Calls `HapticEffect:Play`.
@external(javascript, "roblox:method", "Play")
pub fn play(self: Instance(HapticEffect)) -> Nil

/// Calls `HapticEffect:SetWaveformKeys`.
@external(javascript, "roblox:method", "SetWaveformKeys")
pub fn set_waveform_keys(
  self: Instance(HapticEffect),
  keys keys: Array(Variant),
) -> Nil

/// Calls `HapticEffect:Stop`.
@external(javascript, "roblox:method", "Stop")
pub fn stop(self: Instance(HapticEffect)) -> Nil

/// Connects to the `HapticEffect.Ended` event.
@external(javascript, "roblox:event_connect", "Ended")
pub fn on_ended(self: Instance(HapticEffect), notify: fn() -> Nil) -> Connection

/// Connects once to the `HapticEffect.Ended` event.
@external(javascript, "roblox:event_once", "Ended")
pub fn once_ended(
  self: Instance(HapticEffect),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `HapticEffect.Ended` fires.
@external(javascript, "roblox:event_wait", "Ended")
pub fn wait_ended(self: Instance(HapticEffect), yield: Yield) -> Nil
