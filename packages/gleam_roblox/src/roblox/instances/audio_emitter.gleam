import gleam/option.{type Option}
import roblox/enums/distance_attenuation_mode
import roblox/enums/emitter_position_type
import roblox/enums/simulation_mode
import roblox/types.{
  type Array, type AudioEmitter, type AudioListener, type ClassToken,
  type Connection, type Instance, type NumberRange, type Unknown, type Variant,
  type Wire, type Yield,
}

/// Class token for narrowing values to `AudioEmitter`.
pub fn class() -> ClassToken(Instance(AudioEmitter)) {
  types.class_token("AudioEmitter")
}

/// Creates a new `AudioEmitter` instance.
@external(javascript, "roblox:new", "AudioEmitter")
pub fn new() -> Instance(AudioEmitter)

/// Reads the `AcousticSimulationEnabled` property of `AudioEmitter`.
@external(javascript, "roblox:get", "AcousticSimulationEnabled")
pub fn acoustic_simulation_enabled(self: Instance(AudioEmitter)) -> Bool

/// Sets the `AcousticSimulationEnabled` property of `AudioEmitter`.
@external(javascript, "roblox:set", "AcousticSimulationEnabled")
pub fn set_acoustic_simulation_enabled(
  self: Instance(AudioEmitter),
  value value: Bool,
) -> Nil

/// Reads the `AudioInteractionGroup` property of `AudioEmitter`.
@external(javascript, "roblox:get", "AudioInteractionGroup")
pub fn audio_interaction_group(self: Instance(AudioEmitter)) -> String

/// Sets the `AudioInteractionGroup` property of `AudioEmitter`.
@external(javascript, "roblox:set", "AudioInteractionGroup")
pub fn set_audio_interaction_group(
  self: Instance(AudioEmitter),
  value value: String,
) -> Nil

/// Reads the `DiffractionEnabled` property of `AudioEmitter`.
@external(javascript, "roblox:get", "DiffractionEnabled")
pub fn diffraction_enabled(
  self: Instance(AudioEmitter),
) -> simulation_mode.SimulationMode

/// Sets the `DiffractionEnabled` property of `AudioEmitter`.
@external(javascript, "roblox:set", "DiffractionEnabled")
pub fn set_diffraction_enabled(
  self: Instance(AudioEmitter),
  value value: simulation_mode.SimulationMode,
) -> Nil

/// Reads the `DistanceAttenuationBounds` property of `AudioEmitter`.
@external(javascript, "roblox:get", "DistanceAttenuationBounds")
pub fn distance_attenuation_bounds(self: Instance(AudioEmitter)) -> NumberRange

/// Sets the `DistanceAttenuationBounds` property of `AudioEmitter`.
@external(javascript, "roblox:set", "DistanceAttenuationBounds")
pub fn set_distance_attenuation_bounds(
  self: Instance(AudioEmitter),
  value value: NumberRange,
) -> Nil

/// Reads the `DistanceAttenuationMode` property of `AudioEmitter`.
@external(javascript, "roblox:get", "DistanceAttenuationMode")
pub fn distance_attenuation_mode(
  self: Instance(AudioEmitter),
) -> distance_attenuation_mode.DistanceAttenuationMode

/// Sets the `DistanceAttenuationMode` property of `AudioEmitter`.
@external(javascript, "roblox:set", "DistanceAttenuationMode")
pub fn set_distance_attenuation_mode(
  self: Instance(AudioEmitter),
  value value: distance_attenuation_mode.DistanceAttenuationMode,
) -> Nil

/// Reads the `OcclusionEnabled` property of `AudioEmitter`.
@external(javascript, "roblox:get", "OcclusionEnabled")
pub fn occlusion_enabled(
  self: Instance(AudioEmitter),
) -> simulation_mode.SimulationMode

/// Sets the `OcclusionEnabled` property of `AudioEmitter`.
@external(javascript, "roblox:set", "OcclusionEnabled")
pub fn set_occlusion_enabled(
  self: Instance(AudioEmitter),
  value value: simulation_mode.SimulationMode,
) -> Nil

/// Reads the `PositionInstance` property of `AudioEmitter`.
@external(javascript, "roblox:get_option", "PositionInstance")
pub fn position_instance(
  self: Instance(AudioEmitter),
) -> Option(Instance(Unknown))

/// Sets the `PositionInstance` property of `AudioEmitter`.
@external(javascript, "roblox:set_option", "PositionInstance")
pub fn set_position_instance(
  self: Instance(AudioEmitter),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `PositionType` property of `AudioEmitter`.
@external(javascript, "roblox:get", "PositionType")
pub fn position_type(
  self: Instance(AudioEmitter),
) -> emitter_position_type.EmitterPositionType

/// Sets the `PositionType` property of `AudioEmitter`.
@external(javascript, "roblox:set", "PositionType")
pub fn set_position_type(
  self: Instance(AudioEmitter),
  value value: emitter_position_type.EmitterPositionType,
) -> Nil

/// Reads the `ReverbEnabled` property of `AudioEmitter`.
@external(javascript, "roblox:get", "ReverbEnabled")
pub fn reverb_enabled(
  self: Instance(AudioEmitter),
) -> simulation_mode.SimulationMode

/// Sets the `ReverbEnabled` property of `AudioEmitter`.
@external(javascript, "roblox:set", "ReverbEnabled")
pub fn set_reverb_enabled(
  self: Instance(AudioEmitter),
  value value: simulation_mode.SimulationMode,
) -> Nil

/// Calls `AudioEmitter:GetAngleAttenuation`.
@external(javascript, "roblox:method", "GetAngleAttenuation")
pub fn get_angle_attenuation(self: Instance(AudioEmitter)) -> Variant

/// Calls `AudioEmitter:GetAudibilityFor`.
@external(javascript, "roblox:method", "GetAudibilityFor")
pub fn get_audibility_for(
  self: Instance(AudioEmitter),
  listener listener: Instance(AudioListener),
) -> Float

/// Calls `AudioEmitter:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioEmitter),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioEmitter:GetDistanceAttenuation`.
@external(javascript, "roblox:method", "GetDistanceAttenuation")
pub fn get_distance_attenuation(self: Instance(AudioEmitter)) -> Variant

/// Calls `AudioEmitter:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioEmitter)) -> Array(Variant)

/// Calls `AudioEmitter:GetInteractingListeners`.
@external(javascript, "roblox:method_array", "GetInteractingListeners")
pub fn get_interacting_listeners(
  self: Instance(AudioEmitter),
) -> Array(Instance(Unknown))

/// Calls `AudioEmitter:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioEmitter)) -> Array(Variant)

/// Calls `AudioEmitter:SetAngleAttenuation`.
@external(javascript, "roblox:method", "SetAngleAttenuation")
pub fn set_angle_attenuation(
  self: Instance(AudioEmitter),
  curve curve: Variant,
) -> Nil

/// Calls `AudioEmitter:SetDistanceAttenuation`.
@external(javascript, "roblox:method", "SetDistanceAttenuation")
pub fn set_distance_attenuation(
  self: Instance(AudioEmitter),
  curve curve: Variant,
) -> Nil

/// Connects to the `AudioEmitter.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioEmitter),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioEmitter.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioEmitter),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioEmitter.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioEmitter),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
