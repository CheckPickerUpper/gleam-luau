import roblox/enums/computer_camera_movement_mode
import roblox/enums/computer_movement_mode
import roblox/enums/control_mode
import roblox/enums/rotation_type
import roblox/enums/saved_quality_setting
import roblox/enums/touch_camera_movement_mode
import roblox/enums/touch_movement_mode
import roblox/types.{
  type ClassToken, type Connection, type Instance, type UserGameSettings,
  type Yield,
}

/// Class token for narrowing values to `UserGameSettings`.
pub fn class() -> ClassToken(Instance(UserGameSettings)) {
  types.class_token("UserGameSettings")
}

/// Returns the `UserGameSettings` singleton service.
@external(javascript, "roblox:service", "UserGameSettings")
pub fn service() -> Instance(UserGameSettings)

/// Reads the `ComputerCameraMovementMode` property of `UserGameSettings`.
@external(javascript, "roblox:get", "ComputerCameraMovementMode")
pub fn computer_camera_movement_mode(
  self: Instance(UserGameSettings),
) -> computer_camera_movement_mode.ComputerCameraMovementMode

/// Sets the `ComputerCameraMovementMode` property of `UserGameSettings`.
@external(javascript, "roblox:set", "ComputerCameraMovementMode")
pub fn set_computer_camera_movement_mode(
  self: Instance(UserGameSettings),
  value value: computer_camera_movement_mode.ComputerCameraMovementMode,
) -> Nil

/// Reads the `ComputerMovementMode` property of `UserGameSettings`.
@external(javascript, "roblox:get", "ComputerMovementMode")
pub fn computer_movement_mode(
  self: Instance(UserGameSettings),
) -> computer_movement_mode.ComputerMovementMode

/// Sets the `ComputerMovementMode` property of `UserGameSettings`.
@external(javascript, "roblox:set", "ComputerMovementMode")
pub fn set_computer_movement_mode(
  self: Instance(UserGameSettings),
  value value: computer_movement_mode.ComputerMovementMode,
) -> Nil

/// Reads the `ControlMode` property of `UserGameSettings`.
@external(javascript, "roblox:get", "ControlMode")
pub fn control_mode(
  self: Instance(UserGameSettings),
) -> control_mode.ControlMode

/// Sets the `ControlMode` property of `UserGameSettings`.
@external(javascript, "roblox:set", "ControlMode")
pub fn set_control_mode(
  self: Instance(UserGameSettings),
  value value: control_mode.ControlMode,
) -> Nil

/// Reads the `GamepadCameraSensitivity` property of `UserGameSettings`.
@external(javascript, "roblox:get", "GamepadCameraSensitivity")
pub fn gamepad_camera_sensitivity(self: Instance(UserGameSettings)) -> Float

/// Sets the `GamepadCameraSensitivity` property of `UserGameSettings`.
@external(javascript, "roblox:set", "GamepadCameraSensitivity")
pub fn set_gamepad_camera_sensitivity(
  self: Instance(UserGameSettings),
  value value: Float,
) -> Nil

/// Reads the `MouseSensitivity` property of `UserGameSettings`.
@external(javascript, "roblox:get", "MouseSensitivity")
pub fn mouse_sensitivity(self: Instance(UserGameSettings)) -> Float

/// Sets the `MouseSensitivity` property of `UserGameSettings`.
@external(javascript, "roblox:set", "MouseSensitivity")
pub fn set_mouse_sensitivity(
  self: Instance(UserGameSettings),
  value value: Float,
) -> Nil

/// Reads the `RCCProfilerRecordFrameRate` property of `UserGameSettings`.
@external(javascript, "roblox:get", "RCCProfilerRecordFrameRate")
pub fn rcc_profiler_record_frame_rate(self: Instance(UserGameSettings)) -> Int

/// Sets the `RCCProfilerRecordFrameRate` property of `UserGameSettings`.
@external(javascript, "roblox:set", "RCCProfilerRecordFrameRate")
pub fn set_rcc_profiler_record_frame_rate(
  self: Instance(UserGameSettings),
  value value: Int,
) -> Nil

/// Reads the `RCCProfilerRecordTimeFrame` property of `UserGameSettings`.
@external(javascript, "roblox:get", "RCCProfilerRecordTimeFrame")
pub fn rcc_profiler_record_time_frame(self: Instance(UserGameSettings)) -> Int

/// Sets the `RCCProfilerRecordTimeFrame` property of `UserGameSettings`.
@external(javascript, "roblox:set", "RCCProfilerRecordTimeFrame")
pub fn set_rcc_profiler_record_time_frame(
  self: Instance(UserGameSettings),
  value value: Int,
) -> Nil

/// Reads the `RotationType` property of `UserGameSettings`.
@external(javascript, "roblox:get", "RotationType")
pub fn rotation_type(
  self: Instance(UserGameSettings),
) -> rotation_type.RotationType

/// Sets the `RotationType` property of `UserGameSettings`.
@external(javascript, "roblox:set", "RotationType")
pub fn set_rotation_type(
  self: Instance(UserGameSettings),
  value value: rotation_type.RotationType,
) -> Nil

/// Reads the `SavedQualityLevel` property of `UserGameSettings`.
@external(javascript, "roblox:get", "SavedQualityLevel")
pub fn saved_quality_level(
  self: Instance(UserGameSettings),
) -> saved_quality_setting.SavedQualitySetting

/// Sets the `SavedQualityLevel` property of `UserGameSettings`.
@external(javascript, "roblox:set", "SavedQualityLevel")
pub fn set_saved_quality_level(
  self: Instance(UserGameSettings),
  value value: saved_quality_setting.SavedQualitySetting,
) -> Nil

/// Reads the `TouchCameraMovementMode` property of `UserGameSettings`.
@external(javascript, "roblox:get", "TouchCameraMovementMode")
pub fn touch_camera_movement_mode(
  self: Instance(UserGameSettings),
) -> touch_camera_movement_mode.TouchCameraMovementMode

/// Sets the `TouchCameraMovementMode` property of `UserGameSettings`.
@external(javascript, "roblox:set", "TouchCameraMovementMode")
pub fn set_touch_camera_movement_mode(
  self: Instance(UserGameSettings),
  value value: touch_camera_movement_mode.TouchCameraMovementMode,
) -> Nil

/// Reads the `TouchMovementMode` property of `UserGameSettings`.
@external(javascript, "roblox:get", "TouchMovementMode")
pub fn touch_movement_mode(
  self: Instance(UserGameSettings),
) -> touch_movement_mode.TouchMovementMode

/// Sets the `TouchMovementMode` property of `UserGameSettings`.
@external(javascript, "roblox:set", "TouchMovementMode")
pub fn set_touch_movement_mode(
  self: Instance(UserGameSettings),
  value value: touch_movement_mode.TouchMovementMode,
) -> Nil

/// Reads the `VRSmoothRotationEnabled` property of `UserGameSettings`.
@external(javascript, "roblox:get", "VRSmoothRotationEnabled")
pub fn vr_smooth_rotation_enabled(self: Instance(UserGameSettings)) -> Bool

/// Reads the `VignetteEnabled` property of `UserGameSettings`.
@external(javascript, "roblox:get", "VignetteEnabled")
pub fn vignette_enabled(self: Instance(UserGameSettings)) -> Bool

/// Calls `UserGameSettings:GetCameraYInvertValue`.
@external(javascript, "roblox:method", "GetCameraYInvertValue")
pub fn get_camera_y_invert_value(self: Instance(UserGameSettings)) -> Int

/// Calls `UserGameSettings:GetOnboardingCompleted`.
@external(javascript, "roblox:method", "GetOnboardingCompleted")
pub fn get_onboarding_completed(
  self: Instance(UserGameSettings),
  onboarding_id onboarding_id: String,
) -> Bool

/// Calls `UserGameSettings:InFullScreen`.
@external(javascript, "roblox:method", "InFullScreen")
pub fn in_full_screen(self: Instance(UserGameSettings)) -> Bool

/// Calls `UserGameSettings:InStudioMode`.
@external(javascript, "roblox:method", "InStudioMode")
pub fn in_studio_mode(self: Instance(UserGameSettings)) -> Bool

/// Calls `UserGameSettings:SetCameraYInvertVisible`.
@external(javascript, "roblox:method", "SetCameraYInvertVisible")
pub fn set_camera_y_invert_visible(self: Instance(UserGameSettings)) -> Nil

/// Calls `UserGameSettings:SetGamepadCameraSensitivityVisible`.
@external(javascript, "roblox:method", "SetGamepadCameraSensitivityVisible")
pub fn set_gamepad_camera_sensitivity_visible(
  self: Instance(UserGameSettings),
) -> Nil

/// Calls `UserGameSettings:SetOnboardingCompleted`.
@external(javascript, "roblox:method", "SetOnboardingCompleted")
pub fn set_onboarding_completed(
  self: Instance(UserGameSettings),
  onboarding_id onboarding_id: String,
) -> Nil

/// Connects to the `UserGameSettings.FullscreenChanged` event.
@external(javascript, "roblox:event_connect", "FullscreenChanged")
pub fn on_fullscreen_changed(
  self: Instance(UserGameSettings),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Connects once to the `UserGameSettings.FullscreenChanged` event.
@external(javascript, "roblox:event_once", "FullscreenChanged")
pub fn once_fullscreen_changed(
  self: Instance(UserGameSettings),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Yields until `UserGameSettings.FullscreenChanged` fires.
@external(javascript, "roblox:event_wait", "FullscreenChanged")
pub fn wait_fullscreen_changed(
  self: Instance(UserGameSettings),
  yield: Yield,
) -> Bool

/// Connects to the `UserGameSettings.StudioModeChanged` event.
@external(javascript, "roblox:event_connect", "StudioModeChanged")
pub fn on_studio_mode_changed(
  self: Instance(UserGameSettings),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Connects once to the `UserGameSettings.StudioModeChanged` event.
@external(javascript, "roblox:event_once", "StudioModeChanged")
pub fn once_studio_mode_changed(
  self: Instance(UserGameSettings),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Yields until `UserGameSettings.StudioModeChanged` fires.
@external(javascript, "roblox:event_wait", "StudioModeChanged")
pub fn wait_studio_mode_changed(
  self: Instance(UserGameSettings),
  yield: Yield,
) -> Bool
