import gleam/option.{type Option}
import roblox/enums/listener_location
import roblox/enums/listener_type
import roblox/enums/reverb_type
import roblox/enums/rollout_state
import roblox/types.{
  type CFrame, type ClassToken, type Instance, type SoundService, type Unknown,
  type Variant,
}

/// Class token for narrowing values to `SoundService`.
pub fn class() -> ClassToken(Instance(SoundService)) {
  types.class_token("SoundService")
}

/// Returns the `SoundService` singleton service.
@external(javascript, "roblox:service", "SoundService")
pub fn service() -> Instance(SoundService)

/// Reads the `AcousticSimulationEnabled` property of `SoundService`.
@external(javascript, "roblox:get", "AcousticSimulationEnabled")
pub fn acoustic_simulation_enabled(self: Instance(SoundService)) -> Bool

/// Sets the `AcousticSimulationEnabled` property of `SoundService`.
@external(javascript, "roblox:set", "AcousticSimulationEnabled")
pub fn set_acoustic_simulation_enabled(
  self: Instance(SoundService),
  value value: Bool,
) -> Nil

/// Reads the `AmbientReverb` property of `SoundService`.
@external(javascript, "roblox:get", "AmbientReverb")
pub fn ambient_reverb(self: Instance(SoundService)) -> reverb_type.ReverbType

/// Sets the `AmbientReverb` property of `SoundService`.
@external(javascript, "roblox:set", "AmbientReverb")
pub fn set_ambient_reverb(
  self: Instance(SoundService),
  value value: reverb_type.ReverbType,
) -> Nil

/// Reads the `CharacterSoundsUseNewApi` property of `SoundService`.
@external(javascript, "roblox:get", "CharacterSoundsUseNewApi")
pub fn character_sounds_use_new_api(
  self: Instance(SoundService),
) -> rollout_state.RolloutState

/// Reads the `DefaultListenerLocation` property of `SoundService`.
@external(javascript, "roblox:get", "DefaultListenerLocation")
pub fn default_listener_location(
  self: Instance(SoundService),
) -> listener_location.ListenerLocation

/// Sets the `DefaultListenerLocation` property of `SoundService`.
@external(javascript, "roblox:set", "DefaultListenerLocation")
pub fn set_default_listener_location(
  self: Instance(SoundService),
  value value: listener_location.ListenerLocation,
) -> Nil

/// Reads the `DiffractionEnabled` property of `SoundService`.
@external(javascript, "roblox:get", "DiffractionEnabled")
pub fn diffraction_enabled(self: Instance(SoundService)) -> Bool

/// Sets the `DiffractionEnabled` property of `SoundService`.
@external(javascript, "roblox:set", "DiffractionEnabled")
pub fn set_diffraction_enabled(
  self: Instance(SoundService),
  value value: Bool,
) -> Nil

/// Reads the `DistanceFactor` property of `SoundService`.
@external(javascript, "roblox:get", "DistanceFactor")
pub fn distance_factor(self: Instance(SoundService)) -> Float

/// Sets the `DistanceFactor` property of `SoundService`.
@external(javascript, "roblox:set", "DistanceFactor")
pub fn set_distance_factor(
  self: Instance(SoundService),
  value value: Float,
) -> Nil

/// Reads the `DopplerScale` property of `SoundService`.
@external(javascript, "roblox:get", "DopplerScale")
pub fn doppler_scale(self: Instance(SoundService)) -> Float

/// Sets the `DopplerScale` property of `SoundService`.
@external(javascript, "roblox:set", "DopplerScale")
pub fn set_doppler_scale(
  self: Instance(SoundService),
  value value: Float,
) -> Nil

/// Reads the `ListenerCFrame` property of `SoundService`.
@external(javascript, "roblox:get", "ListenerCFrame")
pub fn listener_cframe(self: Instance(SoundService)) -> CFrame

/// Sets the `ListenerCFrame` property of `SoundService`.
@external(javascript, "roblox:set", "ListenerCFrame")
pub fn set_listener_cframe(
  self: Instance(SoundService),
  value value: CFrame,
) -> Nil

/// Reads the `ListenerObject` property of `SoundService`.
@external(javascript, "roblox:get_option", "ListenerObject")
pub fn listener_object(
  self: Instance(SoundService),
) -> Option(Instance(Unknown))

/// Sets the `ListenerObject` property of `SoundService`.
@external(javascript, "roblox:set_option", "ListenerObject")
pub fn set_listener_object(
  self: Instance(SoundService),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `ListenerType` property of `SoundService`.
@external(javascript, "roblox:get", "ListenerType")
pub fn listener_type(self: Instance(SoundService)) -> listener_type.ListenerType

/// Sets the `ListenerType` property of `SoundService`.
@external(javascript, "roblox:set", "ListenerType")
pub fn set_listener_type(
  self: Instance(SoundService),
  value value: listener_type.ListenerType,
) -> Nil

/// Reads the `OcclusionEnabled` property of `SoundService`.
@external(javascript, "roblox:get", "OcclusionEnabled")
pub fn occlusion_enabled(self: Instance(SoundService)) -> Bool

/// Sets the `OcclusionEnabled` property of `SoundService`.
@external(javascript, "roblox:set", "OcclusionEnabled")
pub fn set_occlusion_enabled(
  self: Instance(SoundService),
  value value: Bool,
) -> Nil

/// Reads the `RespectFilteringEnabled` property of `SoundService`.
@external(javascript, "roblox:get", "RespectFilteringEnabled")
pub fn respect_filtering_enabled(self: Instance(SoundService)) -> Bool

/// Sets the `RespectFilteringEnabled` property of `SoundService`.
@external(javascript, "roblox:set", "RespectFilteringEnabled")
pub fn set_respect_filtering_enabled(
  self: Instance(SoundService),
  value value: Bool,
) -> Nil

/// Reads the `ReverbEnabled` property of `SoundService`.
@external(javascript, "roblox:get", "ReverbEnabled")
pub fn reverb_enabled(self: Instance(SoundService)) -> Bool

/// Sets the `ReverbEnabled` property of `SoundService`.
@external(javascript, "roblox:set", "ReverbEnabled")
pub fn set_reverb_enabled(
  self: Instance(SoundService),
  value value: Bool,
) -> Nil

/// Reads the `RolloffScale` property of `SoundService`.
@external(javascript, "roblox:get", "RolloffScale")
pub fn rolloff_scale(self: Instance(SoundService)) -> Float

/// Sets the `RolloffScale` property of `SoundService`.
@external(javascript, "roblox:set", "RolloffScale")
pub fn set_rolloff_scale(
  self: Instance(SoundService),
  value value: Float,
) -> Nil

/// Calls `SoundService:GetInputDevice`.
@external(javascript, "roblox:method", "GetInputDevice")
pub fn get_input_device(self: Instance(SoundService)) -> Variant

/// Calls `SoundService:GetListener`.
@external(javascript, "roblox:method", "GetListener")
pub fn get_listener(self: Instance(SoundService)) -> Variant

/// Calls `SoundService:GetMixerTime`.
@external(javascript, "roblox:method", "GetMixerTime")
pub fn get_mixer_time(self: Instance(SoundService)) -> Float

/// Calls `SoundService:PlayLocalSound`.
@external(javascript, "roblox:method", "PlayLocalSound")
pub fn play_local_sound(
  self: Instance(SoundService),
  sound sound: Instance(sub_1),
) -> Nil

/// Calls `SoundService:SetInputDevice`.
@external(javascript, "roblox:method", "SetInputDevice")
pub fn set_input_device(
  self: Instance(SoundService),
  name_or_instance name_or_instance: Variant,
  guid_or_pin guid_or_pin: String,
) -> Nil

/// Calls `SoundService:SetListener`.
@external(javascript, "roblox:method", "SetListener")
pub fn set_listener(
  self: Instance(SoundService),
  listener_type listener_type: listener_type.ListenerType,
  listener listener: Variant,
) -> Nil
