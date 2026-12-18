import roblox/types.{
  type Array, type AudioTremolo, type ClassToken, type Connection, type Instance,
  type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioTremolo`.
pub fn class() -> ClassToken(Instance(AudioTremolo)) {
  types.class_token("AudioTremolo")
}

/// Creates a new `AudioTremolo` instance.
@external(javascript, "roblox:new", "AudioTremolo")
pub fn new() -> Instance(AudioTremolo)

/// Reads the `Bypass` property of `AudioTremolo`.
@external(javascript, "roblox:get", "Bypass")
pub fn bypass(self: Instance(AudioTremolo)) -> Bool

/// Sets the `Bypass` property of `AudioTremolo`.
@external(javascript, "roblox:set", "Bypass")
pub fn set_bypass(self: Instance(AudioTremolo), value value: Bool) -> Nil

/// Reads the `Depth` property of `AudioTremolo`.
@external(javascript, "roblox:get", "Depth")
pub fn depth(self: Instance(AudioTremolo)) -> Float

/// Sets the `Depth` property of `AudioTremolo`.
@external(javascript, "roblox:set", "Depth")
pub fn set_depth(self: Instance(AudioTremolo), value value: Float) -> Nil

/// Reads the `Duty` property of `AudioTremolo`.
@external(javascript, "roblox:get", "Duty")
pub fn duty(self: Instance(AudioTremolo)) -> Float

/// Sets the `Duty` property of `AudioTremolo`.
@external(javascript, "roblox:set", "Duty")
pub fn set_duty(self: Instance(AudioTremolo), value value: Float) -> Nil

/// Reads the `Frequency` property of `AudioTremolo`.
@external(javascript, "roblox:get", "Frequency")
pub fn frequency(self: Instance(AudioTremolo)) -> Float

/// Sets the `Frequency` property of `AudioTremolo`.
@external(javascript, "roblox:set", "Frequency")
pub fn set_frequency(self: Instance(AudioTremolo), value value: Float) -> Nil

/// Reads the `Shape` property of `AudioTremolo`.
@external(javascript, "roblox:get", "Shape")
pub fn shape(self: Instance(AudioTremolo)) -> Float

/// Sets the `Shape` property of `AudioTremolo`.
@external(javascript, "roblox:set", "Shape")
pub fn set_shape(self: Instance(AudioTremolo), value value: Float) -> Nil

/// Reads the `Skew` property of `AudioTremolo`.
@external(javascript, "roblox:get", "Skew")
pub fn skew(self: Instance(AudioTremolo)) -> Float

/// Sets the `Skew` property of `AudioTremolo`.
@external(javascript, "roblox:set", "Skew")
pub fn set_skew(self: Instance(AudioTremolo), value value: Float) -> Nil

/// Reads the `Square` property of `AudioTremolo`.
@external(javascript, "roblox:get", "Square")
pub fn square(self: Instance(AudioTremolo)) -> Float

/// Sets the `Square` property of `AudioTremolo`.
@external(javascript, "roblox:set", "Square")
pub fn set_square(self: Instance(AudioTremolo), value value: Float) -> Nil

/// Calls `AudioTremolo:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioTremolo),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioTremolo:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioTremolo)) -> Array(Variant)

/// Calls `AudioTremolo:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioTremolo)) -> Array(Variant)

/// Connects to the `AudioTremolo.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioTremolo),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioTremolo.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioTremolo),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioTremolo.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioTremolo),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
