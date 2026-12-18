import roblox/enums/audio_filter_type
import roblox/types.{
  type Array, type AudioFilter, type ClassToken, type Connection, type Instance,
  type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioFilter`.
pub fn class() -> ClassToken(Instance(AudioFilter)) {
  types.class_token("AudioFilter")
}

/// Creates a new `AudioFilter` instance.
@external(javascript, "roblox:new", "AudioFilter")
pub fn new() -> Instance(AudioFilter)

/// Reads the `Bypass` property of `AudioFilter`.
@external(javascript, "roblox:get", "Bypass")
pub fn bypass(self: Instance(AudioFilter)) -> Bool

/// Sets the `Bypass` property of `AudioFilter`.
@external(javascript, "roblox:set", "Bypass")
pub fn set_bypass(self: Instance(AudioFilter), value value: Bool) -> Nil

/// Reads the `FilterType` property of `AudioFilter`.
@external(javascript, "roblox:get", "FilterType")
pub fn filter_type(
  self: Instance(AudioFilter),
) -> audio_filter_type.AudioFilterType

/// Sets the `FilterType` property of `AudioFilter`.
@external(javascript, "roblox:set", "FilterType")
pub fn set_filter_type(
  self: Instance(AudioFilter),
  value value: audio_filter_type.AudioFilterType,
) -> Nil

/// Reads the `Frequency` property of `AudioFilter`.
@external(javascript, "roblox:get", "Frequency")
pub fn frequency(self: Instance(AudioFilter)) -> Float

/// Sets the `Frequency` property of `AudioFilter`.
@external(javascript, "roblox:set", "Frequency")
pub fn set_frequency(self: Instance(AudioFilter), value value: Float) -> Nil

/// Reads the `Gain` property of `AudioFilter`.
@external(javascript, "roblox:get", "Gain")
pub fn gain(self: Instance(AudioFilter)) -> Float

/// Sets the `Gain` property of `AudioFilter`.
@external(javascript, "roblox:set", "Gain")
pub fn set_gain(self: Instance(AudioFilter), value value: Float) -> Nil

/// Reads the `Q` property of `AudioFilter`.
@external(javascript, "roblox:get", "Q")
pub fn q(self: Instance(AudioFilter)) -> Float

/// Sets the `Q` property of `AudioFilter`.
@external(javascript, "roblox:set", "Q")
pub fn set_q(self: Instance(AudioFilter), value value: Float) -> Nil

/// Calls `AudioFilter:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioFilter),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioFilter:GetGainAt`.
@external(javascript, "roblox:method", "GetGainAt")
pub fn get_gain_at(
  self: Instance(AudioFilter),
  frequency frequency: Float,
) -> Float

/// Calls `AudioFilter:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioFilter)) -> Array(Variant)

/// Calls `AudioFilter:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioFilter)) -> Array(Variant)

/// Connects to the `AudioFilter.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioFilter),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioFilter.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioFilter),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioFilter.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioFilter),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
