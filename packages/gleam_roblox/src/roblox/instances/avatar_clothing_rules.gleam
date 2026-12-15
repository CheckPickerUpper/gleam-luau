import roblox/enums/avatar_settings_clothing_mode
import roblox/types.{
  type AvatarClothingRules, type ClassToken, type Instance, type Vector3,
}

/// Class token for narrowing values to `AvatarClothingRules`.
pub fn class() -> ClassToken(Instance(AvatarClothingRules)) {
  types.class_token("AvatarClothingRules")
}

/// Creates a new `AvatarClothingRules` instance.
@external(javascript, "roblox:new", "AvatarClothingRules")
pub fn new() -> Instance(AvatarClothingRules)

/// Reads the `ClassicPantsOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "ClassicPantsOverride")
pub fn classic_pants_override(self: Instance(AvatarClothingRules)) -> Int

/// Sets the `ClassicPantsOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "ClassicPantsOverride")
pub fn set_classic_pants_override(
  self: Instance(AvatarClothingRules),
  value value: Int,
) -> Nil

/// Reads the `ClassicShirtOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "ClassicShirtOverride")
pub fn classic_shirt_override(self: Instance(AvatarClothingRules)) -> Int

/// Sets the `ClassicShirtOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "ClassicShirtOverride")
pub fn set_classic_shirt_override(
  self: Instance(AvatarClothingRules),
  value value: Int,
) -> Nil

/// Reads the `ClassicTShirtOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "ClassicTShirtOverride")
pub fn classic_t_shirt_override(self: Instance(AvatarClothingRules)) -> Int

/// Sets the `ClassicTShirtOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "ClassicTShirtOverride")
pub fn set_classic_t_shirt_override(
  self: Instance(AvatarClothingRules),
  value value: Int,
) -> Nil

/// Reads the `ClothingMode` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "ClothingMode")
pub fn clothing_mode(
  self: Instance(AvatarClothingRules),
) -> avatar_settings_clothing_mode.AvatarSettingsClothingMode

/// Sets the `ClothingMode` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "ClothingMode")
pub fn set_clothing_mode(
  self: Instance(AvatarClothingRules),
  value value: avatar_settings_clothing_mode.AvatarSettingsClothingMode,
) -> Nil

/// Reads the `DressSkirtAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "DressSkirtAccessoryOverride")
pub fn dress_skirt_accessory_override(
  self: Instance(AvatarClothingRules),
) -> Int

/// Sets the `DressSkirtAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "DressSkirtAccessoryOverride")
pub fn set_dress_skirt_accessory_override(
  self: Instance(AvatarClothingRules),
  value value: Int,
) -> Nil

/// Reads the `JacketAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "JacketAccessoryOverride")
pub fn jacket_accessory_override(self: Instance(AvatarClothingRules)) -> Int

/// Sets the `JacketAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "JacketAccessoryOverride")
pub fn set_jacket_accessory_override(
  self: Instance(AvatarClothingRules),
  value value: Int,
) -> Nil

/// Reads the `LeftShoeAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "LeftShoeAccessoryOverride")
pub fn left_shoe_accessory_override(self: Instance(AvatarClothingRules)) -> Int

/// Sets the `LeftShoeAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "LeftShoeAccessoryOverride")
pub fn set_left_shoe_accessory_override(
  self: Instance(AvatarClothingRules),
  value value: Int,
) -> Nil

/// Reads the `LimitBounds` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "LimitBounds")
pub fn limit_bounds(self: Instance(AvatarClothingRules)) -> Vector3

/// Sets the `LimitBounds` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "LimitBounds")
pub fn set_limit_bounds(
  self: Instance(AvatarClothingRules),
  value value: Vector3,
) -> Nil

/// Reads the `PantsAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "PantsAccessoryOverride")
pub fn pants_accessory_override(self: Instance(AvatarClothingRules)) -> Int

/// Sets the `PantsAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "PantsAccessoryOverride")
pub fn set_pants_accessory_override(
  self: Instance(AvatarClothingRules),
  value value: Int,
) -> Nil

/// Reads the `RightShoeAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "RightShoeAccessoryOverride")
pub fn right_shoe_accessory_override(self: Instance(AvatarClothingRules)) -> Int

/// Sets the `RightShoeAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "RightShoeAccessoryOverride")
pub fn set_right_shoe_accessory_override(
  self: Instance(AvatarClothingRules),
  value value: Int,
) -> Nil

/// Reads the `ShirtAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "ShirtAccessoryOverride")
pub fn shirt_accessory_override(self: Instance(AvatarClothingRules)) -> Int

/// Sets the `ShirtAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "ShirtAccessoryOverride")
pub fn set_shirt_accessory_override(
  self: Instance(AvatarClothingRules),
  value value: Int,
) -> Nil

/// Reads the `ShortsAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "ShortsAccessoryOverride")
pub fn shorts_accessory_override(self: Instance(AvatarClothingRules)) -> Int

/// Sets the `ShortsAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "ShortsAccessoryOverride")
pub fn set_shorts_accessory_override(
  self: Instance(AvatarClothingRules),
  value value: Int,
) -> Nil

/// Reads the `SweaterAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "SweaterAccessoryOverride")
pub fn sweater_accessory_override(self: Instance(AvatarClothingRules)) -> Int

/// Sets the `SweaterAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "SweaterAccessoryOverride")
pub fn set_sweater_accessory_override(
  self: Instance(AvatarClothingRules),
  value value: Int,
) -> Nil

/// Reads the `TShirtAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:get", "TShirtAccessoryOverride")
pub fn t_shirt_accessory_override(self: Instance(AvatarClothingRules)) -> Int

/// Sets the `TShirtAccessoryOverride` property of `AvatarClothingRules`.
@external(javascript, "roblox:set", "TShirtAccessoryOverride")
pub fn set_t_shirt_accessory_override(
  self: Instance(AvatarClothingRules),
  value value: Int,
) -> Nil
