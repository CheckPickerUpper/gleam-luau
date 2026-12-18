import roblox/types.{
  type Array, type AudioReverb, type ClassToken, type Connection, type Instance,
  type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioReverb`.
pub fn class() -> ClassToken(Instance(AudioReverb)) {
  types.class_token("AudioReverb")
}

/// Creates a new `AudioReverb` instance.
@external(javascript, "roblox:new", "AudioReverb")
pub fn new() -> Instance(AudioReverb)

/// Reads the `Bypass` property of `AudioReverb`.
@external(javascript, "roblox:get", "Bypass")
pub fn bypass(self: Instance(AudioReverb)) -> Bool

/// Sets the `Bypass` property of `AudioReverb`.
@external(javascript, "roblox:set", "Bypass")
pub fn set_bypass(self: Instance(AudioReverb), value value: Bool) -> Nil

/// Reads the `DecayRatio` property of `AudioReverb`.
@external(javascript, "roblox:get", "DecayRatio")
pub fn decay_ratio(self: Instance(AudioReverb)) -> Float

/// Sets the `DecayRatio` property of `AudioReverb`.
@external(javascript, "roblox:set", "DecayRatio")
pub fn set_decay_ratio(self: Instance(AudioReverb), value value: Float) -> Nil

/// Reads the `DecayTime` property of `AudioReverb`.
@external(javascript, "roblox:get", "DecayTime")
pub fn decay_time(self: Instance(AudioReverb)) -> Float

/// Sets the `DecayTime` property of `AudioReverb`.
@external(javascript, "roblox:set", "DecayTime")
pub fn set_decay_time(self: Instance(AudioReverb), value value: Float) -> Nil

/// Reads the `Density` property of `AudioReverb`.
@external(javascript, "roblox:get", "Density")
pub fn density(self: Instance(AudioReverb)) -> Float

/// Sets the `Density` property of `AudioReverb`.
@external(javascript, "roblox:set", "Density")
pub fn set_density(self: Instance(AudioReverb), value value: Float) -> Nil

/// Reads the `Diffusion` property of `AudioReverb`.
@external(javascript, "roblox:get", "Diffusion")
pub fn diffusion(self: Instance(AudioReverb)) -> Float

/// Sets the `Diffusion` property of `AudioReverb`.
@external(javascript, "roblox:set", "Diffusion")
pub fn set_diffusion(self: Instance(AudioReverb), value value: Float) -> Nil

/// Reads the `DryLevel` property of `AudioReverb`.
@external(javascript, "roblox:get", "DryLevel")
pub fn dry_level(self: Instance(AudioReverb)) -> Float

/// Sets the `DryLevel` property of `AudioReverb`.
@external(javascript, "roblox:set", "DryLevel")
pub fn set_dry_level(self: Instance(AudioReverb), value value: Float) -> Nil

/// Reads the `EarlyDelayTime` property of `AudioReverb`.
@external(javascript, "roblox:get", "EarlyDelayTime")
pub fn early_delay_time(self: Instance(AudioReverb)) -> Float

/// Sets the `EarlyDelayTime` property of `AudioReverb`.
@external(javascript, "roblox:set", "EarlyDelayTime")
pub fn set_early_delay_time(
  self: Instance(AudioReverb),
  value value: Float,
) -> Nil

/// Reads the `HighCutFrequency` property of `AudioReverb`.
@external(javascript, "roblox:get", "HighCutFrequency")
pub fn high_cut_frequency(self: Instance(AudioReverb)) -> Float

/// Sets the `HighCutFrequency` property of `AudioReverb`.
@external(javascript, "roblox:set", "HighCutFrequency")
pub fn set_high_cut_frequency(
  self: Instance(AudioReverb),
  value value: Float,
) -> Nil

/// Reads the `LateDelayTime` property of `AudioReverb`.
@external(javascript, "roblox:get", "LateDelayTime")
pub fn late_delay_time(self: Instance(AudioReverb)) -> Float

/// Sets the `LateDelayTime` property of `AudioReverb`.
@external(javascript, "roblox:set", "LateDelayTime")
pub fn set_late_delay_time(
  self: Instance(AudioReverb),
  value value: Float,
) -> Nil

/// Reads the `LowShelfFrequency` property of `AudioReverb`.
@external(javascript, "roblox:get", "LowShelfFrequency")
pub fn low_shelf_frequency(self: Instance(AudioReverb)) -> Float

/// Sets the `LowShelfFrequency` property of `AudioReverb`.
@external(javascript, "roblox:set", "LowShelfFrequency")
pub fn set_low_shelf_frequency(
  self: Instance(AudioReverb),
  value value: Float,
) -> Nil

/// Reads the `LowShelfGain` property of `AudioReverb`.
@external(javascript, "roblox:get", "LowShelfGain")
pub fn low_shelf_gain(self: Instance(AudioReverb)) -> Float

/// Sets the `LowShelfGain` property of `AudioReverb`.
@external(javascript, "roblox:set", "LowShelfGain")
pub fn set_low_shelf_gain(
  self: Instance(AudioReverb),
  value value: Float,
) -> Nil

/// Reads the `ReferenceFrequency` property of `AudioReverb`.
@external(javascript, "roblox:get", "ReferenceFrequency")
pub fn reference_frequency(self: Instance(AudioReverb)) -> Float

/// Sets the `ReferenceFrequency` property of `AudioReverb`.
@external(javascript, "roblox:set", "ReferenceFrequency")
pub fn set_reference_frequency(
  self: Instance(AudioReverb),
  value value: Float,
) -> Nil

/// Reads the `WetLevel` property of `AudioReverb`.
@external(javascript, "roblox:get", "WetLevel")
pub fn wet_level(self: Instance(AudioReverb)) -> Float

/// Sets the `WetLevel` property of `AudioReverb`.
@external(javascript, "roblox:set", "WetLevel")
pub fn set_wet_level(self: Instance(AudioReverb), value value: Float) -> Nil

/// Calls `AudioReverb:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioReverb),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioReverb:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioReverb)) -> Array(Variant)

/// Calls `AudioReverb:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioReverb)) -> Array(Variant)

/// Connects to the `AudioReverb.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioReverb),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioReverb.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioReverb),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioReverb.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioReverb),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
