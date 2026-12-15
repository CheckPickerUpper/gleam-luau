import roblox/types.{
  type AnimationImportData, type BaseImportData, type ClassToken, type Instance,
}

/// Class token for narrowing values to `AnimationImportData`.
pub fn class() -> ClassToken(Instance(BaseImportData(AnimationImportData))) {
  types.class_token("AnimationImportData")
}

/// Reads the `ForceNewVersion` property of `AnimationImportData`.
@external(javascript, "roblox:get", "ForceNewVersion")
pub fn force_new_version(
  self: Instance(BaseImportData(AnimationImportData)),
) -> Bool

/// Sets the `ForceNewVersion` property of `AnimationImportData`.
@external(javascript, "roblox:set", "ForceNewVersion")
pub fn set_force_new_version(
  self: Instance(BaseImportData(AnimationImportData)),
  value value: Bool,
) -> Nil

/// Reads the `VersionedAssetId` property of `AnimationImportData`.
@external(javascript, "roblox:get", "VersionedAssetId")
pub fn versioned_asset_id(
  self: Instance(BaseImportData(AnimationImportData)),
) -> Int

/// Sets the `VersionedAssetId` property of `AnimationImportData`.
@external(javascript, "roblox:set", "VersionedAssetId")
pub fn set_versioned_asset_id(
  self: Instance(BaseImportData(AnimationImportData)),
  value value: Int,
) -> Nil
