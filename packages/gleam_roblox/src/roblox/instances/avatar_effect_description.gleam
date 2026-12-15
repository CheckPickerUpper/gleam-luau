import roblox/enums/avatar_effect_type
import roblox/types.{
  type AvatarEffectDescription, type ClassToken, type Instance,
}

/// Class token for narrowing values to `AvatarEffectDescription`.
pub fn class() -> ClassToken(Instance(AvatarEffectDescription)) {
  types.class_token("AvatarEffectDescription")
}

/// Creates a new `AvatarEffectDescription` instance.
@external(javascript, "roblox:new", "AvatarEffectDescription")
pub fn new() -> Instance(AvatarEffectDescription)

/// Reads the `AssetId` property of `AvatarEffectDescription`.
@external(javascript, "roblox:get", "AssetId")
pub fn asset_id(self: Instance(AvatarEffectDescription)) -> Int

/// Sets the `AssetId` property of `AvatarEffectDescription`.
@external(javascript, "roblox:set", "AssetId")
pub fn set_asset_id(
  self: Instance(AvatarEffectDescription),
  value value: Int,
) -> Nil

/// Reads the `EffectType` property of `AvatarEffectDescription`.
@external(javascript, "roblox:get", "EffectType")
pub fn effect_type(
  self: Instance(AvatarEffectDescription),
) -> avatar_effect_type.AvatarEffectType

/// Sets the `EffectType` property of `AvatarEffectDescription`.
@external(javascript, "roblox:set", "EffectType")
pub fn set_effect_type(
  self: Instance(AvatarEffectDescription),
  value value: avatar_effect_type.AvatarEffectType,
) -> Nil
