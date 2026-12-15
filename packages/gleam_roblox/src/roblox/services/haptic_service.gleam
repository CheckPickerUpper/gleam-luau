import roblox/enums/user_input_type
import roblox/enums/vibration_motor
import roblox/types.{
  type ClassToken, type HapticService, type Instance, type Variant,
}

/// Class token for narrowing values to `HapticService`.
pub fn class() -> ClassToken(Instance(HapticService)) {
  types.class_token("HapticService")
}

/// Returns the `HapticService` singleton service.
@external(javascript, "roblox:service", "HapticService")
pub fn service() -> Instance(HapticService)

/// Calls `HapticService:GetMotor`.
@external(javascript, "roblox:method", "GetMotor")
pub fn get_motor(
  self: Instance(HapticService),
  input_type input_type: user_input_type.UserInputType,
  vibration_motor vibration_motor: vibration_motor.VibrationMotor,
) -> Variant

/// Calls `HapticService:IsMotorSupported`.
@external(javascript, "roblox:method", "IsMotorSupported")
pub fn is_motor_supported(
  self: Instance(HapticService),
  input_type input_type: user_input_type.UserInputType,
  vibration_motor vibration_motor: vibration_motor.VibrationMotor,
) -> Bool

/// Calls `HapticService:IsVibrationSupported`.
@external(javascript, "roblox:method", "IsVibrationSupported")
pub fn is_vibration_supported(
  self: Instance(HapticService),
  input_type input_type: user_input_type.UserInputType,
) -> Bool

/// Calls `HapticService:SetMotor`.
@external(javascript, "roblox:method", "SetMotor")
pub fn set_motor(
  self: Instance(HapticService),
  input_type input_type: user_input_type.UserInputType,
  vibration_motor vibration_motor: vibration_motor.VibrationMotor,
  vibration_values vibration_values: Variant,
) -> Nil
