import roblox/enums/avatar_settings_build_mode
import roblox/enums/avatar_settings_scale_mode
import roblox/enums/game_avatar_type
import roblox/types.{
  type AvatarBodyRules, type ClassToken, type Instance, type NumberRange,
}

/// Class token for narrowing values to `AvatarBodyRules`.
pub fn class() -> ClassToken(Instance(AvatarBodyRules)) {
  types.class_token("AvatarBodyRules")
}

/// Creates a new `AvatarBodyRules` instance.
@external(javascript, "roblox:new", "AvatarBodyRules")
pub fn new() -> Instance(AvatarBodyRules)

/// Reads the `AvatarType` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "AvatarType")
pub fn avatar_type(
  self: Instance(AvatarBodyRules),
) -> game_avatar_type.GameAvatarType

/// Sets the `AvatarType` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "AvatarType")
pub fn set_avatar_type(
  self: Instance(AvatarBodyRules),
  value value: game_avatar_type.GameAvatarType,
) -> Nil

/// Reads the `BuildMode` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "BuildMode")
pub fn build_mode(
  self: Instance(AvatarBodyRules),
) -> avatar_settings_build_mode.AvatarSettingsBuildMode

/// Sets the `BuildMode` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "BuildMode")
pub fn set_build_mode(
  self: Instance(AvatarBodyRules),
  value value: avatar_settings_build_mode.AvatarSettingsBuildMode,
) -> Nil

/// Reads the `CustomBuildBodyType` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "CustomBuildBodyType")
pub fn custom_build_body_type(self: Instance(AvatarBodyRules)) -> NumberRange

/// Sets the `CustomBuildBodyType` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "CustomBuildBodyType")
pub fn set_custom_build_body_type(
  self: Instance(AvatarBodyRules),
  value value: NumberRange,
) -> Nil

/// Reads the `CustomBuildHead` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "CustomBuildHead")
pub fn custom_build_head(self: Instance(AvatarBodyRules)) -> NumberRange

/// Sets the `CustomBuildHead` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "CustomBuildHead")
pub fn set_custom_build_head(
  self: Instance(AvatarBodyRules),
  value value: NumberRange,
) -> Nil

/// Reads the `CustomBuildHeight` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "CustomBuildHeight")
pub fn custom_build_height(self: Instance(AvatarBodyRules)) -> NumberRange

/// Sets the `CustomBuildHeight` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "CustomBuildHeight")
pub fn set_custom_build_height(
  self: Instance(AvatarBodyRules),
  value value: NumberRange,
) -> Nil

/// Reads the `CustomBuildProportions` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "CustomBuildProportions")
pub fn custom_build_proportions(self: Instance(AvatarBodyRules)) -> NumberRange

/// Sets the `CustomBuildProportions` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "CustomBuildProportions")
pub fn set_custom_build_proportions(
  self: Instance(AvatarBodyRules),
  value value: NumberRange,
) -> Nil

/// Reads the `CustomBuildWidth` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "CustomBuildWidth")
pub fn custom_build_width(self: Instance(AvatarBodyRules)) -> NumberRange

/// Sets the `CustomBuildWidth` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "CustomBuildWidth")
pub fn set_custom_build_width(
  self: Instance(AvatarBodyRules),
  value value: NumberRange,
) -> Nil

/// Reads the `CustomWorldHeight` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "CustomWorldHeight")
pub fn custom_world_height(self: Instance(AvatarBodyRules)) -> NumberRange

/// Sets the `CustomWorldHeight` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "CustomWorldHeight")
pub fn set_custom_world_height(
  self: Instance(AvatarBodyRules),
  value value: NumberRange,
) -> Nil

/// Reads the `HeadOverride` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "HeadOverride")
pub fn head_override(self: Instance(AvatarBodyRules)) -> Int

/// Sets the `HeadOverride` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "HeadOverride")
pub fn set_head_override(
  self: Instance(AvatarBodyRules),
  value value: Int,
) -> Nil

/// Reads the `LeftArmOverride` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "LeftArmOverride")
pub fn left_arm_override(self: Instance(AvatarBodyRules)) -> Int

/// Sets the `LeftArmOverride` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "LeftArmOverride")
pub fn set_left_arm_override(
  self: Instance(AvatarBodyRules),
  value value: Int,
) -> Nil

/// Reads the `LeftLegOverride` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "LeftLegOverride")
pub fn left_leg_override(self: Instance(AvatarBodyRules)) -> Int

/// Sets the `LeftLegOverride` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "LeftLegOverride")
pub fn set_left_leg_override(
  self: Instance(AvatarBodyRules),
  value value: Int,
) -> Nil

/// Reads the `RightArmOverride` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "RightArmOverride")
pub fn right_arm_override(self: Instance(AvatarBodyRules)) -> Int

/// Sets the `RightArmOverride` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "RightArmOverride")
pub fn set_right_arm_override(
  self: Instance(AvatarBodyRules),
  value value: Int,
) -> Nil

/// Reads the `RightLegOverride` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "RightLegOverride")
pub fn right_leg_override(self: Instance(AvatarBodyRules)) -> Int

/// Sets the `RightLegOverride` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "RightLegOverride")
pub fn set_right_leg_override(
  self: Instance(AvatarBodyRules),
  value value: Int,
) -> Nil

/// Reads the `ScaleMode` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "ScaleMode")
pub fn scale_mode(
  self: Instance(AvatarBodyRules),
) -> avatar_settings_scale_mode.AvatarSettingsScaleMode

/// Sets the `ScaleMode` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "ScaleMode")
pub fn set_scale_mode(
  self: Instance(AvatarBodyRules),
  value value: avatar_settings_scale_mode.AvatarSettingsScaleMode,
) -> Nil

/// Reads the `TorsoOverride` property of `AvatarBodyRules`.
@external(javascript, "roblox:get", "TorsoOverride")
pub fn torso_override(self: Instance(AvatarBodyRules)) -> Int

/// Sets the `TorsoOverride` property of `AvatarBodyRules`.
@external(javascript, "roblox:set", "TorsoOverride")
pub fn set_torso_override(
  self: Instance(AvatarBodyRules),
  value value: Int,
) -> Nil
