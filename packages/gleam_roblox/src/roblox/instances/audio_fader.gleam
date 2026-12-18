import roblox/types.{
  type Array, type AudioFader, type ClassToken, type Connection, type Instance,
  type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioFader`.
pub fn class() -> ClassToken(Instance(AudioFader)) {
  types.class_token("AudioFader")
}

/// Creates a new `AudioFader` instance.
@external(javascript, "roblox:new", "AudioFader")
pub fn new() -> Instance(AudioFader)

/// Reads the `Bypass` property of `AudioFader`.
@external(javascript, "roblox:get", "Bypass")
pub fn bypass(self: Instance(AudioFader)) -> Bool

/// Sets the `Bypass` property of `AudioFader`.
@external(javascript, "roblox:set", "Bypass")
pub fn set_bypass(self: Instance(AudioFader), value value: Bool) -> Nil

/// Reads the `Volume` property of `AudioFader`.
@external(javascript, "roblox:get", "Volume")
pub fn volume(self: Instance(AudioFader)) -> Float

/// Sets the `Volume` property of `AudioFader`.
@external(javascript, "roblox:set", "Volume")
pub fn set_volume(self: Instance(AudioFader), value value: Float) -> Nil

/// Calls `AudioFader:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioFader),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioFader:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioFader)) -> Array(Variant)

/// Calls `AudioFader:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioFader)) -> Array(Variant)

/// Connects to the `AudioFader.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioFader),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioFader.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioFader),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioFader.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioFader),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
