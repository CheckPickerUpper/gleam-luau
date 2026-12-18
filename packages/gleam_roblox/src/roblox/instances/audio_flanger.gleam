import roblox/types.{
  type Array, type AudioFlanger, type ClassToken, type Connection, type Instance,
  type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioFlanger`.
pub fn class() -> ClassToken(Instance(AudioFlanger)) {
  types.class_token("AudioFlanger")
}

/// Creates a new `AudioFlanger` instance.
@external(javascript, "roblox:new", "AudioFlanger")
pub fn new() -> Instance(AudioFlanger)

/// Reads the `Bypass` property of `AudioFlanger`.
@external(javascript, "roblox:get", "Bypass")
pub fn bypass(self: Instance(AudioFlanger)) -> Bool

/// Sets the `Bypass` property of `AudioFlanger`.
@external(javascript, "roblox:set", "Bypass")
pub fn set_bypass(self: Instance(AudioFlanger), value value: Bool) -> Nil

/// Reads the `Depth` property of `AudioFlanger`.
@external(javascript, "roblox:get", "Depth")
pub fn depth(self: Instance(AudioFlanger)) -> Float

/// Sets the `Depth` property of `AudioFlanger`.
@external(javascript, "roblox:set", "Depth")
pub fn set_depth(self: Instance(AudioFlanger), value value: Float) -> Nil

/// Reads the `Mix` property of `AudioFlanger`.
@external(javascript, "roblox:get", "Mix")
pub fn mix(self: Instance(AudioFlanger)) -> Float

/// Sets the `Mix` property of `AudioFlanger`.
@external(javascript, "roblox:set", "Mix")
pub fn set_mix(self: Instance(AudioFlanger), value value: Float) -> Nil

/// Reads the `Rate` property of `AudioFlanger`.
@external(javascript, "roblox:get", "Rate")
pub fn rate(self: Instance(AudioFlanger)) -> Float

/// Sets the `Rate` property of `AudioFlanger`.
@external(javascript, "roblox:set", "Rate")
pub fn set_rate(self: Instance(AudioFlanger), value value: Float) -> Nil

/// Calls `AudioFlanger:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioFlanger),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioFlanger:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioFlanger)) -> Array(Variant)

/// Calls `AudioFlanger:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioFlanger)) -> Array(Variant)

/// Connects to the `AudioFlanger.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioFlanger),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioFlanger.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioFlanger),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioFlanger.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioFlanger),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
