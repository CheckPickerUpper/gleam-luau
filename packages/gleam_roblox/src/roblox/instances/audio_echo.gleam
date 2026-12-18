import roblox/types.{
  type Array, type AudioEcho, type ClassToken, type Connection, type Instance,
  type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioEcho`.
pub fn class() -> ClassToken(Instance(AudioEcho)) {
  types.class_token("AudioEcho")
}

/// Creates a new `AudioEcho` instance.
@external(javascript, "roblox:new", "AudioEcho")
pub fn new() -> Instance(AudioEcho)

/// Reads the `Bypass` property of `AudioEcho`.
@external(javascript, "roblox:get", "Bypass")
pub fn bypass(self: Instance(AudioEcho)) -> Bool

/// Sets the `Bypass` property of `AudioEcho`.
@external(javascript, "roblox:set", "Bypass")
pub fn set_bypass(self: Instance(AudioEcho), value value: Bool) -> Nil

/// Reads the `DelayTime` property of `AudioEcho`.
@external(javascript, "roblox:get", "DelayTime")
pub fn delay_time(self: Instance(AudioEcho)) -> Float

/// Sets the `DelayTime` property of `AudioEcho`.
@external(javascript, "roblox:set", "DelayTime")
pub fn set_delay_time(self: Instance(AudioEcho), value value: Float) -> Nil

/// Reads the `DryLevel` property of `AudioEcho`.
@external(javascript, "roblox:get", "DryLevel")
pub fn dry_level(self: Instance(AudioEcho)) -> Float

/// Sets the `DryLevel` property of `AudioEcho`.
@external(javascript, "roblox:set", "DryLevel")
pub fn set_dry_level(self: Instance(AudioEcho), value value: Float) -> Nil

/// Reads the `Feedback` property of `AudioEcho`.
@external(javascript, "roblox:get", "Feedback")
pub fn feedback(self: Instance(AudioEcho)) -> Float

/// Sets the `Feedback` property of `AudioEcho`.
@external(javascript, "roblox:set", "Feedback")
pub fn set_feedback(self: Instance(AudioEcho), value value: Float) -> Nil

/// Reads the `RampTime` property of `AudioEcho`.
@external(javascript, "roblox:get", "RampTime")
pub fn ramp_time(self: Instance(AudioEcho)) -> Float

/// Sets the `RampTime` property of `AudioEcho`.
@external(javascript, "roblox:set", "RampTime")
pub fn set_ramp_time(self: Instance(AudioEcho), value value: Float) -> Nil

/// Reads the `WetLevel` property of `AudioEcho`.
@external(javascript, "roblox:get", "WetLevel")
pub fn wet_level(self: Instance(AudioEcho)) -> Float

/// Sets the `WetLevel` property of `AudioEcho`.
@external(javascript, "roblox:set", "WetLevel")
pub fn set_wet_level(self: Instance(AudioEcho), value value: Float) -> Nil

/// Calls `AudioEcho:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioEcho),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioEcho:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioEcho)) -> Array(Variant)

/// Calls `AudioEcho:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioEcho)) -> Array(Variant)

/// Connects to the `AudioEcho.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioEcho),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioEcho.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioEcho),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioEcho.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioEcho),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
