import gleam/option.{type Option}
import roblox/enums/camera_mode
import roblox/enums/character_control_mode
import roblox/enums/dev_camera_occlusion_mode
import roblox/enums/dev_computer_camera_movement_mode
import roblox/enums/dev_computer_movement_mode
import roblox/enums/dev_touch_camera_movement_mode
import roblox/enums/dev_touch_movement_mode
import roblox/enums/load_character_layered_clothing
import roblox/types.{
  type ClassToken, type Instance, type StarterPlayer, type Unknown,
}

/// Class token for narrowing values to `StarterPlayer`.
pub fn class() -> ClassToken(Instance(StarterPlayer)) {
  types.class_token("StarterPlayer")
}

/// Returns the `StarterPlayer` singleton service.
@external(javascript, "roblox:service", "StarterPlayer")
pub fn service() -> Instance(StarterPlayer)

/// Reads the `AutoJumpEnabled` property of `StarterPlayer`.
@external(javascript, "roblox:get", "AutoJumpEnabled")
pub fn auto_jump_enabled(self: Instance(StarterPlayer)) -> Bool

/// Sets the `AutoJumpEnabled` property of `StarterPlayer`.
@external(javascript, "roblox:set", "AutoJumpEnabled")
pub fn set_auto_jump_enabled(
  self: Instance(StarterPlayer),
  value value: Bool,
) -> Nil

/// Reads the `CameraMaxZoomDistance` property of `StarterPlayer`.
@external(javascript, "roblox:get", "CameraMaxZoomDistance")
pub fn camera_max_zoom_distance(self: Instance(StarterPlayer)) -> Float

/// Sets the `CameraMaxZoomDistance` property of `StarterPlayer`.
@external(javascript, "roblox:set", "CameraMaxZoomDistance")
pub fn set_camera_max_zoom_distance(
  self: Instance(StarterPlayer),
  value value: Float,
) -> Nil

/// Reads the `CameraMinZoomDistance` property of `StarterPlayer`.
@external(javascript, "roblox:get", "CameraMinZoomDistance")
pub fn camera_min_zoom_distance(self: Instance(StarterPlayer)) -> Float

/// Sets the `CameraMinZoomDistance` property of `StarterPlayer`.
@external(javascript, "roblox:set", "CameraMinZoomDistance")
pub fn set_camera_min_zoom_distance(
  self: Instance(StarterPlayer),
  value value: Float,
) -> Nil

/// Reads the `CameraMode` property of `StarterPlayer`.
@external(javascript, "roblox:get", "CameraMode")
pub fn camera_mode(self: Instance(StarterPlayer)) -> camera_mode.CameraMode

/// Sets the `CameraMode` property of `StarterPlayer`.
@external(javascript, "roblox:set", "CameraMode")
pub fn set_camera_mode(
  self: Instance(StarterPlayer),
  value value: camera_mode.CameraMode,
) -> Nil

/// Reads the `CharacterBreakJointsOnDeath` property of `StarterPlayer`.
@external(javascript, "roblox:get", "CharacterBreakJointsOnDeath")
pub fn character_break_joints_on_death(self: Instance(StarterPlayer)) -> Bool

/// Sets the `CharacterBreakJointsOnDeath` property of `StarterPlayer`.
@external(javascript, "roblox:set", "CharacterBreakJointsOnDeath")
pub fn set_character_break_joints_on_death(
  self: Instance(StarterPlayer),
  value value: Bool,
) -> Nil

/// Reads the `CharacterJumpHeight` property of `StarterPlayer`.
@external(javascript, "roblox:get", "CharacterJumpHeight")
pub fn character_jump_height(self: Instance(StarterPlayer)) -> Float

/// Sets the `CharacterJumpHeight` property of `StarterPlayer`.
@external(javascript, "roblox:set", "CharacterJumpHeight")
pub fn set_character_jump_height(
  self: Instance(StarterPlayer),
  value value: Float,
) -> Nil

/// Reads the `CharacterJumpPower` property of `StarterPlayer`.
@external(javascript, "roblox:get", "CharacterJumpPower")
pub fn character_jump_power(self: Instance(StarterPlayer)) -> Float

/// Sets the `CharacterJumpPower` property of `StarterPlayer`.
@external(javascript, "roblox:set", "CharacterJumpPower")
pub fn set_character_jump_power(
  self: Instance(StarterPlayer),
  value value: Float,
) -> Nil

/// Reads the `CharacterMaxSlopeAngle` property of `StarterPlayer`.
@external(javascript, "roblox:get", "CharacterMaxSlopeAngle")
pub fn character_max_slope_angle(self: Instance(StarterPlayer)) -> Float

/// Sets the `CharacterMaxSlopeAngle` property of `StarterPlayer`.
@external(javascript, "roblox:set", "CharacterMaxSlopeAngle")
pub fn set_character_max_slope_angle(
  self: Instance(StarterPlayer),
  value value: Float,
) -> Nil

/// Reads the `CharacterUseJumpPower` property of `StarterPlayer`.
@external(javascript, "roblox:get", "CharacterUseJumpPower")
pub fn character_use_jump_power(self: Instance(StarterPlayer)) -> Bool

/// Sets the `CharacterUseJumpPower` property of `StarterPlayer`.
@external(javascript, "roblox:set", "CharacterUseJumpPower")
pub fn set_character_use_jump_power(
  self: Instance(StarterPlayer),
  value value: Bool,
) -> Nil

/// Reads the `CharacterWalkSpeed` property of `StarterPlayer`.
@external(javascript, "roblox:get", "CharacterWalkSpeed")
pub fn character_walk_speed(self: Instance(StarterPlayer)) -> Float

/// Sets the `CharacterWalkSpeed` property of `StarterPlayer`.
@external(javascript, "roblox:set", "CharacterWalkSpeed")
pub fn set_character_walk_speed(
  self: Instance(StarterPlayer),
  value value: Float,
) -> Nil

/// Reads the `ClassicDeath` property of `StarterPlayer`.
@external(javascript, "roblox:get", "ClassicDeath")
pub fn classic_death(self: Instance(StarterPlayer)) -> Bool

/// Sets the `ClassicDeath` property of `StarterPlayer`.
@external(javascript, "roblox:set", "ClassicDeath")
pub fn set_classic_death(
  self: Instance(StarterPlayer),
  value value: Bool,
) -> Nil

/// Reads the `CreateDefaultPlayerModule` property of `StarterPlayer`.
@external(javascript, "roblox:get", "CreateDefaultPlayerModule")
pub fn create_default_player_module(self: Instance(StarterPlayer)) -> Bool

/// Sets the `CreateDefaultPlayerModule` property of `StarterPlayer`.
@external(javascript, "roblox:set", "CreateDefaultPlayerModule")
pub fn set_create_default_player_module(
  self: Instance(StarterPlayer),
  value value: Bool,
) -> Nil

/// Reads the `DevCameraOcclusionMode` property of `StarterPlayer`.
@external(javascript, "roblox:get", "DevCameraOcclusionMode")
pub fn dev_camera_occlusion_mode(
  self: Instance(StarterPlayer),
) -> dev_camera_occlusion_mode.DevCameraOcclusionMode

/// Sets the `DevCameraOcclusionMode` property of `StarterPlayer`.
@external(javascript, "roblox:set", "DevCameraOcclusionMode")
pub fn set_dev_camera_occlusion_mode(
  self: Instance(StarterPlayer),
  value value: dev_camera_occlusion_mode.DevCameraOcclusionMode,
) -> Nil

/// Reads the `DevComputerCameraMovementMode` property of `StarterPlayer`.
@external(javascript, "roblox:get", "DevComputerCameraMovementMode")
pub fn dev_computer_camera_movement_mode(
  self: Instance(StarterPlayer),
) -> dev_computer_camera_movement_mode.DevComputerCameraMovementMode

/// Sets the `DevComputerCameraMovementMode` property of `StarterPlayer`.
@external(javascript, "roblox:set", "DevComputerCameraMovementMode")
pub fn set_dev_computer_camera_movement_mode(
  self: Instance(StarterPlayer),
  value value: dev_computer_camera_movement_mode.DevComputerCameraMovementMode,
) -> Nil

/// Reads the `DevComputerMovementMode` property of `StarterPlayer`.
@external(javascript, "roblox:get", "DevComputerMovementMode")
pub fn dev_computer_movement_mode(
  self: Instance(StarterPlayer),
) -> dev_computer_movement_mode.DevComputerMovementMode

/// Sets the `DevComputerMovementMode` property of `StarterPlayer`.
@external(javascript, "roblox:set", "DevComputerMovementMode")
pub fn set_dev_computer_movement_mode(
  self: Instance(StarterPlayer),
  value value: dev_computer_movement_mode.DevComputerMovementMode,
) -> Nil

/// Reads the `DevTouchCameraMovementMode` property of `StarterPlayer`.
@external(javascript, "roblox:get", "DevTouchCameraMovementMode")
pub fn dev_touch_camera_movement_mode(
  self: Instance(StarterPlayer),
) -> dev_touch_camera_movement_mode.DevTouchCameraMovementMode

/// Sets the `DevTouchCameraMovementMode` property of `StarterPlayer`.
@external(javascript, "roblox:set", "DevTouchCameraMovementMode")
pub fn set_dev_touch_camera_movement_mode(
  self: Instance(StarterPlayer),
  value value: dev_touch_camera_movement_mode.DevTouchCameraMovementMode,
) -> Nil

/// Reads the `DevTouchMovementMode` property of `StarterPlayer`.
@external(javascript, "roblox:get", "DevTouchMovementMode")
pub fn dev_touch_movement_mode(
  self: Instance(StarterPlayer),
) -> dev_touch_movement_mode.DevTouchMovementMode

/// Sets the `DevTouchMovementMode` property of `StarterPlayer`.
@external(javascript, "roblox:set", "DevTouchMovementMode")
pub fn set_dev_touch_movement_mode(
  self: Instance(StarterPlayer),
  value value: dev_touch_movement_mode.DevTouchMovementMode,
) -> Nil

/// Reads the `EnableMouseLockOption` property of `StarterPlayer`.
@external(javascript, "roblox:get", "EnableMouseLockOption")
pub fn enable_mouse_lock_option(self: Instance(StarterPlayer)) -> Bool

/// Sets the `EnableMouseLockOption` property of `StarterPlayer`.
@external(javascript, "roblox:set", "EnableMouseLockOption")
pub fn set_enable_mouse_lock_option(
  self: Instance(StarterPlayer),
  value value: Bool,
) -> Nil

/// Reads the `HealthDisplayDistance` property of `StarterPlayer`.
@external(javascript, "roblox:get", "HealthDisplayDistance")
pub fn health_display_distance(self: Instance(StarterPlayer)) -> Float

/// Sets the `HealthDisplayDistance` property of `StarterPlayer`.
@external(javascript, "roblox:set", "HealthDisplayDistance")
pub fn set_health_display_distance(
  self: Instance(StarterPlayer),
  value value: Float,
) -> Nil

/// Reads the `LoadCharacterAppearance` property of `StarterPlayer`.
@external(javascript, "roblox:get", "LoadCharacterAppearance")
pub fn load_character_appearance(self: Instance(StarterPlayer)) -> Bool

/// Sets the `LoadCharacterAppearance` property of `StarterPlayer`.
@external(javascript, "roblox:set", "LoadCharacterAppearance")
pub fn set_load_character_appearance(
  self: Instance(StarterPlayer),
  value value: Bool,
) -> Nil

/// Reads the `LuaCharacterController` property of `StarterPlayer`.
@external(javascript, "roblox:get", "LuaCharacterController")
pub fn lua_character_controller(
  self: Instance(StarterPlayer),
) -> character_control_mode.CharacterControlMode

/// Sets the `LuaCharacterController` property of `StarterPlayer`.
@external(javascript, "roblox:set", "LuaCharacterController")
pub fn set_lua_character_controller(
  self: Instance(StarterPlayer),
  value value: character_control_mode.CharacterControlMode,
) -> Nil

/// Reads the `NameDisplayDistance` property of `StarterPlayer`.
@external(javascript, "roblox:get", "NameDisplayDistance")
pub fn name_display_distance(self: Instance(StarterPlayer)) -> Float

/// Sets the `NameDisplayDistance` property of `StarterPlayer`.
@external(javascript, "roblox:set", "NameDisplayDistance")
pub fn set_name_display_distance(
  self: Instance(StarterPlayer),
  value value: Float,
) -> Nil

/// Reads the `PlaceAvatarRules` property of `StarterPlayer`.
@external(javascript, "roblox:get_option", "PlaceAvatarRules")
pub fn place_avatar_rules(
  self: Instance(StarterPlayer),
) -> Option(Instance(Unknown))

/// Sets the `PlaceAvatarRules` property of `StarterPlayer`.
@external(javascript, "roblox:set_option", "PlaceAvatarRules")
pub fn set_place_avatar_rules(
  self: Instance(StarterPlayer),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `UserEmotesEnabled` property of `StarterPlayer`.
@external(javascript, "roblox:get", "UserEmotesEnabled")
pub fn user_emotes_enabled(self: Instance(StarterPlayer)) -> Bool

/// Sets the `UserEmotesEnabled` property of `StarterPlayer`.
@external(javascript, "roblox:set", "UserEmotesEnabled")
pub fn set_user_emotes_enabled(
  self: Instance(StarterPlayer),
  value value: Bool,
) -> Nil

/// Calls `StarterPlayer:GetLoadCharacterLayeredClothing`.
@external(javascript, "roblox:method", "GetLoadCharacterLayeredClothing")
pub fn get_load_character_layered_clothing(
  self: Instance(StarterPlayer),
) -> load_character_layered_clothing.LoadCharacterLayeredClothing

/// Calls `StarterPlayer:SetLoadCharacterLayeredClothing`.
@external(javascript, "roblox:method", "SetLoadCharacterLayeredClothing")
pub fn set_load_character_layered_clothing(
  self: Instance(StarterPlayer),
  mode mode: load_character_layered_clothing.LoadCharacterLayeredClothing,
) -> Nil
