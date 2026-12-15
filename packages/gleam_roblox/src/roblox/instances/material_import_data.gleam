import roblox/types.{
  type BaseImportData, type ClassToken, type Instance, type MaterialImportData,
}

/// Class token for narrowing values to `MaterialImportData`.
pub fn class() -> ClassToken(Instance(BaseImportData(MaterialImportData))) {
  types.class_token("MaterialImportData")
}

/// Reads the `DiffuseFilePath` property of `MaterialImportData`.
@external(javascript, "roblox:get", "DiffuseFilePath")
pub fn diffuse_file_path(
  self: Instance(BaseImportData(MaterialImportData)),
) -> String

/// Sets the `DiffuseFilePath` property of `MaterialImportData`.
@external(javascript, "roblox:set", "DiffuseFilePath")
pub fn set_diffuse_file_path(
  self: Instance(BaseImportData(MaterialImportData)),
  value value: String,
) -> Nil

/// Reads the `DiffuseVersionedAssetId` property of `MaterialImportData`.
@external(javascript, "roblox:get", "DiffuseVersionedAssetId")
pub fn diffuse_versioned_asset_id(
  self: Instance(BaseImportData(MaterialImportData)),
) -> Int

/// Sets the `DiffuseVersionedAssetId` property of `MaterialImportData`.
@external(javascript, "roblox:set", "DiffuseVersionedAssetId")
pub fn set_diffuse_versioned_asset_id(
  self: Instance(BaseImportData(MaterialImportData)),
  value value: Int,
) -> Nil

/// Reads the `EmissiveFilePath` property of `MaterialImportData`.
@external(javascript, "roblox:get", "EmissiveFilePath")
pub fn emissive_file_path(
  self: Instance(BaseImportData(MaterialImportData)),
) -> String

/// Sets the `EmissiveFilePath` property of `MaterialImportData`.
@external(javascript, "roblox:set", "EmissiveFilePath")
pub fn set_emissive_file_path(
  self: Instance(BaseImportData(MaterialImportData)),
  value value: String,
) -> Nil

/// Reads the `EmissiveVersionedAssetId` property of `MaterialImportData`.
@external(javascript, "roblox:get", "EmissiveVersionedAssetId")
pub fn emissive_versioned_asset_id(
  self: Instance(BaseImportData(MaterialImportData)),
) -> Int

/// Sets the `EmissiveVersionedAssetId` property of `MaterialImportData`.
@external(javascript, "roblox:set", "EmissiveVersionedAssetId")
pub fn set_emissive_versioned_asset_id(
  self: Instance(BaseImportData(MaterialImportData)),
  value value: Int,
) -> Nil

/// Reads the `IsPbr` property of `MaterialImportData`.
@external(javascript, "roblox:get", "IsPbr")
pub fn is_pbr(self: Instance(BaseImportData(MaterialImportData))) -> Bool

/// Reads the `MetalnessFilePath` property of `MaterialImportData`.
@external(javascript, "roblox:get", "MetalnessFilePath")
pub fn metalness_file_path(
  self: Instance(BaseImportData(MaterialImportData)),
) -> String

/// Sets the `MetalnessFilePath` property of `MaterialImportData`.
@external(javascript, "roblox:set", "MetalnessFilePath")
pub fn set_metalness_file_path(
  self: Instance(BaseImportData(MaterialImportData)),
  value value: String,
) -> Nil

/// Reads the `MetalnessVersionedAssetId` property of `MaterialImportData`.
@external(javascript, "roblox:get", "MetalnessVersionedAssetId")
pub fn metalness_versioned_asset_id(
  self: Instance(BaseImportData(MaterialImportData)),
) -> Int

/// Sets the `MetalnessVersionedAssetId` property of `MaterialImportData`.
@external(javascript, "roblox:set", "MetalnessVersionedAssetId")
pub fn set_metalness_versioned_asset_id(
  self: Instance(BaseImportData(MaterialImportData)),
  value value: Int,
) -> Nil

/// Reads the `NormalFilePath` property of `MaterialImportData`.
@external(javascript, "roblox:get", "NormalFilePath")
pub fn normal_file_path(
  self: Instance(BaseImportData(MaterialImportData)),
) -> String

/// Sets the `NormalFilePath` property of `MaterialImportData`.
@external(javascript, "roblox:set", "NormalFilePath")
pub fn set_normal_file_path(
  self: Instance(BaseImportData(MaterialImportData)),
  value value: String,
) -> Nil

/// Reads the `NormalVersionedAssetId` property of `MaterialImportData`.
@external(javascript, "roblox:get", "NormalVersionedAssetId")
pub fn normal_versioned_asset_id(
  self: Instance(BaseImportData(MaterialImportData)),
) -> Int

/// Sets the `NormalVersionedAssetId` property of `MaterialImportData`.
@external(javascript, "roblox:set", "NormalVersionedAssetId")
pub fn set_normal_versioned_asset_id(
  self: Instance(BaseImportData(MaterialImportData)),
  value value: Int,
) -> Nil

/// Reads the `RoughnessFilePath` property of `MaterialImportData`.
@external(javascript, "roblox:get", "RoughnessFilePath")
pub fn roughness_file_path(
  self: Instance(BaseImportData(MaterialImportData)),
) -> String

/// Sets the `RoughnessFilePath` property of `MaterialImportData`.
@external(javascript, "roblox:set", "RoughnessFilePath")
pub fn set_roughness_file_path(
  self: Instance(BaseImportData(MaterialImportData)),
  value value: String,
) -> Nil

/// Reads the `RoughnessVersionedAssetId` property of `MaterialImportData`.
@external(javascript, "roblox:get", "RoughnessVersionedAssetId")
pub fn roughness_versioned_asset_id(
  self: Instance(BaseImportData(MaterialImportData)),
) -> Int

/// Sets the `RoughnessVersionedAssetId` property of `MaterialImportData`.
@external(javascript, "roblox:set", "RoughnessVersionedAssetId")
pub fn set_roughness_versioned_asset_id(
  self: Instance(BaseImportData(MaterialImportData)),
  value value: Int,
) -> Nil
