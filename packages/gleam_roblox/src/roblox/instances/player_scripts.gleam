import roblox/enums/computer_camera_movement_mode
import roblox/enums/computer_movement_mode
import roblox/enums/touch_camera_movement_mode
import roblox/enums/touch_movement_mode
import roblox/types.{type ClassToken, type Instance, type PlayerScripts}

/// Class token for narrowing values to `PlayerScripts`.
pub fn class() -> ClassToken(Instance(PlayerScripts)) {
  types.class_token("PlayerScripts")
}

/// Calls `PlayerScripts:ClearComputerCameraMovementModes`.
@external(javascript, "roblox:method", "ClearComputerCameraMovementModes")
pub fn clear_computer_camera_movement_modes(
  self: Instance(PlayerScripts),
) -> Nil

/// Calls `PlayerScripts:ClearComputerMovementModes`.
@external(javascript, "roblox:method", "ClearComputerMovementModes")
pub fn clear_computer_movement_modes(self: Instance(PlayerScripts)) -> Nil

/// Calls `PlayerScripts:ClearTouchCameraMovementModes`.
@external(javascript, "roblox:method", "ClearTouchCameraMovementModes")
pub fn clear_touch_camera_movement_modes(self: Instance(PlayerScripts)) -> Nil

/// Calls `PlayerScripts:ClearTouchMovementModes`.
@external(javascript, "roblox:method", "ClearTouchMovementModes")
pub fn clear_touch_movement_modes(self: Instance(PlayerScripts)) -> Nil

/// Calls `PlayerScripts:RegisterComputerCameraMovementMode`.
@external(javascript, "roblox:method", "RegisterComputerCameraMovementMode")
pub fn register_computer_camera_movement_mode(
  self: Instance(PlayerScripts),
  camera_movement_mode camera_movement_mode: computer_camera_movement_mode.ComputerCameraMovementMode,
) -> Nil

/// Calls `PlayerScripts:RegisterComputerMovementMode`.
@external(javascript, "roblox:method", "RegisterComputerMovementMode")
pub fn register_computer_movement_mode(
  self: Instance(PlayerScripts),
  movement_mode movement_mode: computer_movement_mode.ComputerMovementMode,
) -> Nil

/// Calls `PlayerScripts:RegisterTouchCameraMovementMode`.
@external(javascript, "roblox:method", "RegisterTouchCameraMovementMode")
pub fn register_touch_camera_movement_mode(
  self: Instance(PlayerScripts),
  camera_movement_mode camera_movement_mode: touch_camera_movement_mode.TouchCameraMovementMode,
) -> Nil

/// Calls `PlayerScripts:RegisterTouchMovementMode`.
@external(javascript, "roblox:method", "RegisterTouchMovementMode")
pub fn register_touch_movement_mode(
  self: Instance(PlayerScripts),
  movement_mode movement_mode: touch_movement_mode.TouchMovementMode,
) -> Nil
