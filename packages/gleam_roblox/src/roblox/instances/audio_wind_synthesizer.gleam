import gleam/option.{type Option}
import roblox/enums/audio_position_type
import roblox/enums/wind_sound_profile
import roblox/types.{
  type Array, type AudioWindSynthesizer, type ClassToken, type Connection,
  type Instance, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioWindSynthesizer`.
pub fn class() -> ClassToken(Instance(AudioWindSynthesizer)) {
  types.class_token("AudioWindSynthesizer")
}

/// Creates a new `AudioWindSynthesizer` instance.
@external(javascript, "roblox:new", "AudioWindSynthesizer")
pub fn new() -> Instance(AudioWindSynthesizer)

/// Reads the `Enabled` property of `AudioWindSynthesizer`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(AudioWindSynthesizer)) -> Bool

/// Sets the `Enabled` property of `AudioWindSynthesizer`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(AudioWindSynthesizer),
  value value: Bool,
) -> Nil

/// Reads the `PositionInstance` property of `AudioWindSynthesizer`.
@external(javascript, "roblox:get_option", "PositionInstance")
pub fn position_instance(
  self: Instance(AudioWindSynthesizer),
) -> Option(Instance(Unknown))

/// Sets the `PositionInstance` property of `AudioWindSynthesizer`.
@external(javascript, "roblox:set_option", "PositionInstance")
pub fn set_position_instance(
  self: Instance(AudioWindSynthesizer),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `PositionType` property of `AudioWindSynthesizer`.
@external(javascript, "roblox:get", "PositionType")
pub fn position_type(
  self: Instance(AudioWindSynthesizer),
) -> audio_position_type.AudioPositionType

/// Sets the `PositionType` property of `AudioWindSynthesizer`.
@external(javascript, "roblox:set", "PositionType")
pub fn set_position_type(
  self: Instance(AudioWindSynthesizer),
  value value: audio_position_type.AudioPositionType,
) -> Nil

/// Reads the `Profile` property of `AudioWindSynthesizer`.
@external(javascript, "roblox:get", "Profile")
pub fn profile(
  self: Instance(AudioWindSynthesizer),
) -> wind_sound_profile.WindSoundProfile

/// Sets the `Profile` property of `AudioWindSynthesizer`.
@external(javascript, "roblox:set", "Profile")
pub fn set_profile(
  self: Instance(AudioWindSynthesizer),
  value value: wind_sound_profile.WindSoundProfile,
) -> Nil

/// Reads the `Volume` property of `AudioWindSynthesizer`.
@external(javascript, "roblox:get", "Volume")
pub fn volume(self: Instance(AudioWindSynthesizer)) -> Float

/// Sets the `Volume` property of `AudioWindSynthesizer`.
@external(javascript, "roblox:set", "Volume")
pub fn set_volume(
  self: Instance(AudioWindSynthesizer),
  value value: Float,
) -> Nil

/// Calls `AudioWindSynthesizer:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioWindSynthesizer),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioWindSynthesizer:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioWindSynthesizer)) -> Array(Variant)

/// Calls `AudioWindSynthesizer:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioWindSynthesizer)) -> Array(Variant)

/// Connects to the `AudioWindSynthesizer.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioWindSynthesizer),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioWindSynthesizer.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioWindSynthesizer),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioWindSynthesizer.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioWindSynthesizer),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
