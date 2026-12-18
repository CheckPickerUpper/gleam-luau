import gleam/option.{type Option}
import roblox/enums/listener_position_type
import roblox/enums/simulation_mode
import roblox/types.{
  type Array, type AudioEmitter, type AudioListener, type ClassToken,
  type Connection, type Instance, type Unknown, type Variant, type Wire,
  type Yield,
}

/// Class token for narrowing values to `AudioListener`.
pub fn class() -> ClassToken(Instance(AudioListener)) {
  types.class_token("AudioListener")
}

/// Creates a new `AudioListener` instance.
@external(javascript, "roblox:new", "AudioListener")
pub fn new() -> Instance(AudioListener)

/// Reads the `AcousticSimulationEnabled` property of `AudioListener`.
@external(javascript, "roblox:get", "AcousticSimulationEnabled")
pub fn acoustic_simulation_enabled(self: Instance(AudioListener)) -> Bool

/// Sets the `AcousticSimulationEnabled` property of `AudioListener`.
@external(javascript, "roblox:set", "AcousticSimulationEnabled")
pub fn set_acoustic_simulation_enabled(
  self: Instance(AudioListener),
  value value: Bool,
) -> Nil

/// Reads the `AudioInteractionGroup` property of `AudioListener`.
@external(javascript, "roblox:get", "AudioInteractionGroup")
pub fn audio_interaction_group(self: Instance(AudioListener)) -> String

/// Sets the `AudioInteractionGroup` property of `AudioListener`.
@external(javascript, "roblox:set", "AudioInteractionGroup")
pub fn set_audio_interaction_group(
  self: Instance(AudioListener),
  value value: String,
) -> Nil

/// Reads the `DiffractionEnabled` property of `AudioListener`.
@external(javascript, "roblox:get", "DiffractionEnabled")
pub fn diffraction_enabled(
  self: Instance(AudioListener),
) -> simulation_mode.SimulationMode

/// Sets the `DiffractionEnabled` property of `AudioListener`.
@external(javascript, "roblox:set", "DiffractionEnabled")
pub fn set_diffraction_enabled(
  self: Instance(AudioListener),
  value value: simulation_mode.SimulationMode,
) -> Nil

/// Reads the `OcclusionEnabled` property of `AudioListener`.
@external(javascript, "roblox:get", "OcclusionEnabled")
pub fn occlusion_enabled(
  self: Instance(AudioListener),
) -> simulation_mode.SimulationMode

/// Sets the `OcclusionEnabled` property of `AudioListener`.
@external(javascript, "roblox:set", "OcclusionEnabled")
pub fn set_occlusion_enabled(
  self: Instance(AudioListener),
  value value: simulation_mode.SimulationMode,
) -> Nil

/// Reads the `PositionInstance` property of `AudioListener`.
@external(javascript, "roblox:get_option", "PositionInstance")
pub fn position_instance(
  self: Instance(AudioListener),
) -> Option(Instance(Unknown))

/// Sets the `PositionInstance` property of `AudioListener`.
@external(javascript, "roblox:set_option", "PositionInstance")
pub fn set_position_instance(
  self: Instance(AudioListener),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `PositionType` property of `AudioListener`.
@external(javascript, "roblox:get", "PositionType")
pub fn position_type(
  self: Instance(AudioListener),
) -> listener_position_type.ListenerPositionType

/// Sets the `PositionType` property of `AudioListener`.
@external(javascript, "roblox:set", "PositionType")
pub fn set_position_type(
  self: Instance(AudioListener),
  value value: listener_position_type.ListenerPositionType,
) -> Nil

/// Reads the `ReverbEnabled` property of `AudioListener`.
@external(javascript, "roblox:get", "ReverbEnabled")
pub fn reverb_enabled(
  self: Instance(AudioListener),
) -> simulation_mode.SimulationMode

/// Sets the `ReverbEnabled` property of `AudioListener`.
@external(javascript, "roblox:set", "ReverbEnabled")
pub fn set_reverb_enabled(
  self: Instance(AudioListener),
  value value: simulation_mode.SimulationMode,
) -> Nil

/// Calls `AudioListener:GetAngleAttenuation`.
@external(javascript, "roblox:method", "GetAngleAttenuation")
pub fn get_angle_attenuation(self: Instance(AudioListener)) -> Variant

/// Calls `AudioListener:GetAudibilityFor`.
@external(javascript, "roblox:method", "GetAudibilityFor")
pub fn get_audibility_for(
  self: Instance(AudioListener),
  emitter emitter: Instance(AudioEmitter),
) -> Float

/// Calls `AudioListener:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioListener),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioListener:GetDistanceAttenuation`.
@external(javascript, "roblox:method", "GetDistanceAttenuation")
pub fn get_distance_attenuation(self: Instance(AudioListener)) -> Variant

/// Calls `AudioListener:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioListener)) -> Array(Variant)

/// Calls `AudioListener:GetInteractingEmitters`.
@external(javascript, "roblox:method_array", "GetInteractingEmitters")
pub fn get_interacting_emitters(
  self: Instance(AudioListener),
) -> Array(Instance(Unknown))

/// Calls `AudioListener:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioListener)) -> Array(Variant)

/// Calls `AudioListener:SetAngleAttenuation`.
@external(javascript, "roblox:method", "SetAngleAttenuation")
pub fn set_angle_attenuation(
  self: Instance(AudioListener),
  curve curve: Variant,
) -> Nil

/// Calls `AudioListener:SetDistanceAttenuation`.
@external(javascript, "roblox:method", "SetDistanceAttenuation")
pub fn set_distance_attenuation(
  self: Instance(AudioListener),
  curve curve: Variant,
) -> Nil

/// Connects to the `AudioListener.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioListener),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioListener.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioListener),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioListener.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioListener),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
