import roblox/enums/avatar_settings_accessory_limit_method
import roblox/enums/avatar_settings_accessory_mode
import roblox/types.{
  type AvatarAccessoryRules, type ClassToken, type Instance, type Vector3,
}

/// Class token for narrowing values to `AvatarAccessoryRules`.
pub fn class() -> ClassToken(Instance(AvatarAccessoryRules)) {
  types.class_token("AvatarAccessoryRules")
}

/// Creates a new `AvatarAccessoryRules` instance.
@external(javascript, "roblox:new", "AvatarAccessoryRules")
pub fn new() -> Instance(AvatarAccessoryRules)

/// Reads the `AccessoryMode` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "AccessoryMode")
pub fn accessory_mode(
  self: Instance(AvatarAccessoryRules),
) -> avatar_settings_accessory_mode.AvatarSettingsAccessoryMode

/// Sets the `AccessoryMode` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "AccessoryMode")
pub fn set_accessory_mode(
  self: Instance(AvatarAccessoryRules),
  value value: avatar_settings_accessory_mode.AvatarSettingsAccessoryMode,
) -> Nil

/// Reads the `BackAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "BackAccessoryOverride")
pub fn back_accessory_override(self: Instance(AvatarAccessoryRules)) -> Int

/// Sets the `BackAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "BackAccessoryOverride")
pub fn set_back_accessory_override(
  self: Instance(AvatarAccessoryRules),
  value value: Int,
) -> Nil

/// Reads the `EnableEmissives` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "EnableEmissives")
pub fn enable_emissives(self: Instance(AvatarAccessoryRules)) -> Bool

/// Sets the `EnableEmissives` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "EnableEmissives")
pub fn set_enable_emissives(
  self: Instance(AvatarAccessoryRules),
  value value: Bool,
) -> Nil

/// Reads the `EnableSound` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "EnableSound")
pub fn enable_sound(self: Instance(AvatarAccessoryRules)) -> Bool

/// Sets the `EnableSound` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "EnableSound")
pub fn set_enable_sound(
  self: Instance(AvatarAccessoryRules),
  value value: Bool,
) -> Nil

/// Reads the `EnableSpawnEffects` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "EnableSpawnEffects")
pub fn enable_spawn_effects(self: Instance(AvatarAccessoryRules)) -> Bool

/// Sets the `EnableSpawnEffects` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "EnableSpawnEffects")
pub fn set_enable_spawn_effects(
  self: Instance(AvatarAccessoryRules),
  value value: Bool,
) -> Nil

/// Reads the `EnableVFX` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "EnableVFX")
pub fn enable_vfx(self: Instance(AvatarAccessoryRules)) -> Bool

/// Sets the `EnableVFX` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "EnableVFX")
pub fn set_enable_vfx(
  self: Instance(AvatarAccessoryRules),
  value value: Bool,
) -> Nil

/// Reads the `FaceAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "FaceAccessoryOverride")
pub fn face_accessory_override(self: Instance(AvatarAccessoryRules)) -> Int

/// Sets the `FaceAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "FaceAccessoryOverride")
pub fn set_face_accessory_override(
  self: Instance(AvatarAccessoryRules),
  value value: Int,
) -> Nil

/// Reads the `FrontAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "FrontAccessoryOverride")
pub fn front_accessory_override(self: Instance(AvatarAccessoryRules)) -> Int

/// Sets the `FrontAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "FrontAccessoryOverride")
pub fn set_front_accessory_override(
  self: Instance(AvatarAccessoryRules),
  value value: Int,
) -> Nil

/// Reads the `HairAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "HairAccessoryOverride")
pub fn hair_accessory_override(self: Instance(AvatarAccessoryRules)) -> Int

/// Sets the `HairAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "HairAccessoryOverride")
pub fn set_hair_accessory_override(
  self: Instance(AvatarAccessoryRules),
  value value: Int,
) -> Nil

/// Reads the `HeadAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "HeadAccessoryOverride")
pub fn head_accessory_override(self: Instance(AvatarAccessoryRules)) -> Int

/// Sets the `HeadAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "HeadAccessoryOverride")
pub fn set_head_accessory_override(
  self: Instance(AvatarAccessoryRules),
  value value: Int,
) -> Nil

/// Reads the `LimitBounds` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "LimitBounds")
pub fn limit_bounds(self: Instance(AvatarAccessoryRules)) -> Vector3

/// Sets the `LimitBounds` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "LimitBounds")
pub fn set_limit_bounds(
  self: Instance(AvatarAccessoryRules),
  value value: Vector3,
) -> Nil

/// Reads the `LimitMethod` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "LimitMethod")
pub fn limit_method(
  self: Instance(AvatarAccessoryRules),
) -> avatar_settings_accessory_limit_method.AvatarSettingsAccessoryLimitMethod

/// Sets the `LimitMethod` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "LimitMethod")
pub fn set_limit_method(
  self: Instance(AvatarAccessoryRules),
  value value: avatar_settings_accessory_limit_method.AvatarSettingsAccessoryLimitMethod,
) -> Nil

/// Reads the `NeckAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "NeckAccessoryOverride")
pub fn neck_accessory_override(self: Instance(AvatarAccessoryRules)) -> Int

/// Sets the `NeckAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "NeckAccessoryOverride")
pub fn set_neck_accessory_override(
  self: Instance(AvatarAccessoryRules),
  value value: Int,
) -> Nil

/// Reads the `ShoulderAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "ShoulderAccessoryOverride")
pub fn shoulder_accessory_override(self: Instance(AvatarAccessoryRules)) -> Int

/// Sets the `ShoulderAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "ShoulderAccessoryOverride")
pub fn set_shoulder_accessory_override(
  self: Instance(AvatarAccessoryRules),
  value value: Int,
) -> Nil

/// Reads the `WaistAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:get", "WaistAccessoryOverride")
pub fn waist_accessory_override(self: Instance(AvatarAccessoryRules)) -> Int

/// Sets the `WaistAccessoryOverride` property of `AvatarAccessoryRules`.
@external(javascript, "roblox:set", "WaistAccessoryOverride")
pub fn set_waist_accessory_override(
  self: Instance(AvatarAccessoryRules),
  value value: Int,
) -> Nil
