import roblox/types.{
  type Array, type AudioLimiter, type ClassToken, type Connection, type Instance,
  type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioLimiter`.
pub fn class() -> ClassToken(Instance(AudioLimiter)) {
  types.class_token("AudioLimiter")
}

/// Creates a new `AudioLimiter` instance.
@external(javascript, "roblox:new", "AudioLimiter")
pub fn new() -> Instance(AudioLimiter)

/// Reads the `Bypass` property of `AudioLimiter`.
@external(javascript, "roblox:get", "Bypass")
pub fn bypass(self: Instance(AudioLimiter)) -> Bool

/// Sets the `Bypass` property of `AudioLimiter`.
@external(javascript, "roblox:set", "Bypass")
pub fn set_bypass(self: Instance(AudioLimiter), value value: Bool) -> Nil

/// Reads the `MaxLevel` property of `AudioLimiter`.
@external(javascript, "roblox:get", "MaxLevel")
pub fn max_level(self: Instance(AudioLimiter)) -> Float

/// Sets the `MaxLevel` property of `AudioLimiter`.
@external(javascript, "roblox:set", "MaxLevel")
pub fn set_max_level(self: Instance(AudioLimiter), value value: Float) -> Nil

/// Reads the `Release` property of `AudioLimiter`.
@external(javascript, "roblox:get", "Release")
pub fn release(self: Instance(AudioLimiter)) -> Float

/// Sets the `Release` property of `AudioLimiter`.
@external(javascript, "roblox:set", "Release")
pub fn set_release(self: Instance(AudioLimiter), value value: Float) -> Nil

/// Calls `AudioLimiter:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioLimiter),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioLimiter:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioLimiter)) -> Array(Variant)

/// Calls `AudioLimiter:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioLimiter)) -> Array(Variant)

/// Connects to the `AudioLimiter.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioLimiter),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioLimiter.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioLimiter),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioLimiter.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioLimiter),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
