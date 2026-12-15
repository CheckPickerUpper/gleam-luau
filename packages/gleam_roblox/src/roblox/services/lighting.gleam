import roblox/enums/light_attenuation_mode
import roblox/enums/lighting_style
import roblox/types.{
  type ClassToken, type Color3, type Connection, type Instance, type Lighting,
  type Vector3, type Yield,
}

/// Class token for narrowing values to `Lighting`.
pub fn class() -> ClassToken(Instance(Lighting)) {
  types.class_token("Lighting")
}

/// Returns the `Lighting` singleton service.
@external(javascript, "roblox:service", "Lighting")
pub fn service() -> Instance(Lighting)

/// Reads the `Ambient` property of `Lighting`.
@external(javascript, "roblox:get", "Ambient")
pub fn ambient(self: Instance(Lighting)) -> Color3

/// Sets the `Ambient` property of `Lighting`.
@external(javascript, "roblox:set", "Ambient")
pub fn set_ambient(self: Instance(Lighting), value value: Color3) -> Nil

/// Reads the `AmbientOcclusionIntensity` property of `Lighting`.
@external(javascript, "roblox:get", "AmbientOcclusionIntensity")
pub fn ambient_occlusion_intensity(self: Instance(Lighting)) -> Float

/// Sets the `AmbientOcclusionIntensity` property of `Lighting`.
@external(javascript, "roblox:set", "AmbientOcclusionIntensity")
pub fn set_ambient_occlusion_intensity(
  self: Instance(Lighting),
  value value: Float,
) -> Nil

/// Reads the `Brightness` property of `Lighting`.
@external(javascript, "roblox:get", "Brightness")
pub fn brightness(self: Instance(Lighting)) -> Float

/// Sets the `Brightness` property of `Lighting`.
@external(javascript, "roblox:set", "Brightness")
pub fn set_brightness(self: Instance(Lighting), value value: Float) -> Nil

/// Reads the `ClockTime` property of `Lighting`.
@external(javascript, "roblox:get", "ClockTime")
pub fn clock_time(self: Instance(Lighting)) -> Float

/// Sets the `ClockTime` property of `Lighting`.
@external(javascript, "roblox:set", "ClockTime")
pub fn set_clock_time(self: Instance(Lighting), value value: Float) -> Nil

/// Reads the `ColorShift_Bottom` property of `Lighting`.
@external(javascript, "roblox:get", "ColorShift_Bottom")
pub fn color_shift_bottom(self: Instance(Lighting)) -> Color3

/// Sets the `ColorShift_Bottom` property of `Lighting`.
@external(javascript, "roblox:set", "ColorShift_Bottom")
pub fn set_color_shift_bottom(
  self: Instance(Lighting),
  value value: Color3,
) -> Nil

/// Reads the `ColorShift_Top` property of `Lighting`.
@external(javascript, "roblox:get", "ColorShift_Top")
pub fn color_shift_top(self: Instance(Lighting)) -> Color3

/// Sets the `ColorShift_Top` property of `Lighting`.
@external(javascript, "roblox:set", "ColorShift_Top")
pub fn set_color_shift_top(self: Instance(Lighting), value value: Color3) -> Nil

/// Reads the `EnvironmentDiffuseScale` property of `Lighting`.
@external(javascript, "roblox:get", "EnvironmentDiffuseScale")
pub fn environment_diffuse_scale(self: Instance(Lighting)) -> Float

/// Sets the `EnvironmentDiffuseScale` property of `Lighting`.
@external(javascript, "roblox:set", "EnvironmentDiffuseScale")
pub fn set_environment_diffuse_scale(
  self: Instance(Lighting),
  value value: Float,
) -> Nil

/// Reads the `EnvironmentSpecularScale` property of `Lighting`.
@external(javascript, "roblox:get", "EnvironmentSpecularScale")
pub fn environment_specular_scale(self: Instance(Lighting)) -> Float

/// Sets the `EnvironmentSpecularScale` property of `Lighting`.
@external(javascript, "roblox:set", "EnvironmentSpecularScale")
pub fn set_environment_specular_scale(
  self: Instance(Lighting),
  value value: Float,
) -> Nil

/// Reads the `ExposureCompensation` property of `Lighting`.
@external(javascript, "roblox:get", "ExposureCompensation")
pub fn exposure_compensation(self: Instance(Lighting)) -> Float

/// Sets the `ExposureCompensation` property of `Lighting`.
@external(javascript, "roblox:set", "ExposureCompensation")
pub fn set_exposure_compensation(
  self: Instance(Lighting),
  value value: Float,
) -> Nil

/// Reads the `FogColor` property of `Lighting`.
@external(javascript, "roblox:get", "FogColor")
pub fn fog_color(self: Instance(Lighting)) -> Color3

/// Sets the `FogColor` property of `Lighting`.
@external(javascript, "roblox:set", "FogColor")
pub fn set_fog_color(self: Instance(Lighting), value value: Color3) -> Nil

/// Reads the `FogEnd` property of `Lighting`.
@external(javascript, "roblox:get", "FogEnd")
pub fn fog_end(self: Instance(Lighting)) -> Float

/// Sets the `FogEnd` property of `Lighting`.
@external(javascript, "roblox:set", "FogEnd")
pub fn set_fog_end(self: Instance(Lighting), value value: Float) -> Nil

/// Reads the `FogStart` property of `Lighting`.
@external(javascript, "roblox:get", "FogStart")
pub fn fog_start(self: Instance(Lighting)) -> Float

/// Sets the `FogStart` property of `Lighting`.
@external(javascript, "roblox:set", "FogStart")
pub fn set_fog_start(self: Instance(Lighting), value value: Float) -> Nil

/// Reads the `GeographicLatitude` property of `Lighting`.
@external(javascript, "roblox:get", "GeographicLatitude")
pub fn geographic_latitude(self: Instance(Lighting)) -> Float

/// Sets the `GeographicLatitude` property of `Lighting`.
@external(javascript, "roblox:set", "GeographicLatitude")
pub fn set_geographic_latitude(
  self: Instance(Lighting),
  value value: Float,
) -> Nil

/// Reads the `GlobalShadows` property of `Lighting`.
@external(javascript, "roblox:get", "GlobalShadows")
pub fn global_shadows(self: Instance(Lighting)) -> Bool

/// Sets the `GlobalShadows` property of `Lighting`.
@external(javascript, "roblox:set", "GlobalShadows")
pub fn set_global_shadows(self: Instance(Lighting), value value: Bool) -> Nil

/// Reads the `LightAttenuationMode` property of `Lighting`.
@external(javascript, "roblox:get", "LightAttenuationMode")
pub fn light_attenuation_mode(
  self: Instance(Lighting),
) -> light_attenuation_mode.LightAttenuationMode

/// Sets the `LightAttenuationMode` property of `Lighting`.
@external(javascript, "roblox:set", "LightAttenuationMode")
pub fn set_light_attenuation_mode(
  self: Instance(Lighting),
  value value: light_attenuation_mode.LightAttenuationMode,
) -> Nil

/// Reads the `LightingStyle` property of `Lighting`.
@external(javascript, "roblox:get", "LightingStyle")
pub fn lighting_style(self: Instance(Lighting)) -> lighting_style.LightingStyle

/// Sets the `LightingStyle` property of `Lighting`.
@external(javascript, "roblox:set", "LightingStyle")
pub fn set_lighting_style(
  self: Instance(Lighting),
  value value: lighting_style.LightingStyle,
) -> Nil

/// Reads the `OutdoorAmbient` property of `Lighting`.
@external(javascript, "roblox:get", "OutdoorAmbient")
pub fn outdoor_ambient(self: Instance(Lighting)) -> Color3

/// Sets the `OutdoorAmbient` property of `Lighting`.
@external(javascript, "roblox:set", "OutdoorAmbient")
pub fn set_outdoor_ambient(self: Instance(Lighting), value value: Color3) -> Nil

/// Reads the `PrioritizeLightingQuality` property of `Lighting`.
@external(javascript, "roblox:get", "PrioritizeLightingQuality")
pub fn prioritize_lighting_quality(self: Instance(Lighting)) -> Bool

/// Sets the `PrioritizeLightingQuality` property of `Lighting`.
@external(javascript, "roblox:set", "PrioritizeLightingQuality")
pub fn set_prioritize_lighting_quality(
  self: Instance(Lighting),
  value value: Bool,
) -> Nil

/// Reads the `ShadowSoftness` property of `Lighting`.
@external(javascript, "roblox:get", "ShadowSoftness")
pub fn shadow_softness(self: Instance(Lighting)) -> Float

/// Sets the `ShadowSoftness` property of `Lighting`.
@external(javascript, "roblox:set", "ShadowSoftness")
pub fn set_shadow_softness(self: Instance(Lighting), value value: Float) -> Nil

/// Reads the `TimeOfDay` property of `Lighting`.
@external(javascript, "roblox:get", "TimeOfDay")
pub fn time_of_day(self: Instance(Lighting)) -> String

/// Sets the `TimeOfDay` property of `Lighting`.
@external(javascript, "roblox:set", "TimeOfDay")
pub fn set_time_of_day(self: Instance(Lighting), value value: String) -> Nil

/// Calls `Lighting:GetMinutesAfterMidnight`.
@external(javascript, "roblox:method", "GetMinutesAfterMidnight")
pub fn get_minutes_after_midnight(self: Instance(Lighting)) -> Float

/// Calls `Lighting:GetMoonDirection`.
@external(javascript, "roblox:method", "GetMoonDirection")
pub fn get_moon_direction(self: Instance(Lighting)) -> Vector3

/// Calls `Lighting:GetMoonPhase`.
@external(javascript, "roblox:method", "GetMoonPhase")
pub fn get_moon_phase(self: Instance(Lighting)) -> Float

/// Calls `Lighting:GetSunDirection`.
@external(javascript, "roblox:method", "GetSunDirection")
pub fn get_sun_direction(self: Instance(Lighting)) -> Vector3

/// Calls `Lighting:SetMinutesAfterMidnight`.
@external(javascript, "roblox:method", "SetMinutesAfterMidnight")
pub fn set_minutes_after_midnight(
  self: Instance(Lighting),
  minutes minutes: Float,
) -> Nil

/// Connects to the `Lighting.LightingChanged` event.
@external(javascript, "roblox:event_connect", "LightingChanged")
pub fn on_lighting_changed(
  self: Instance(Lighting),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Connects once to the `Lighting.LightingChanged` event.
@external(javascript, "roblox:event_once", "LightingChanged")
pub fn once_lighting_changed(
  self: Instance(Lighting),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Yields until `Lighting.LightingChanged` fires.
@external(javascript, "roblox:event_wait", "LightingChanged")
pub fn wait_lighting_changed(self: Instance(Lighting), yield: Yield) -> Bool
