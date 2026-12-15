import roblox/types.{
  type BaseImportData, type ClassToken, type GroupImportData, type Instance,
}

/// Class token for narrowing values to `GroupImportData`.
pub fn class() -> ClassToken(Instance(BaseImportData(GroupImportData))) {
  types.class_token("GroupImportData")
}

/// Reads the `Anchored` property of `GroupImportData`.
@external(javascript, "roblox:get", "Anchored")
pub fn anchored(self: Instance(BaseImportData(GroupImportData))) -> Bool

/// Sets the `Anchored` property of `GroupImportData`.
@external(javascript, "roblox:set", "Anchored")
pub fn set_anchored(
  self: Instance(BaseImportData(GroupImportData)),
  value value: Bool,
) -> Nil

/// Reads the `ImportAsModelAsset` property of `GroupImportData`.
@external(javascript, "roblox:get", "ImportAsModelAsset")
pub fn import_as_model_asset(
  self: Instance(BaseImportData(GroupImportData)),
) -> Bool

/// Sets the `ImportAsModelAsset` property of `GroupImportData`.
@external(javascript, "roblox:set", "ImportAsModelAsset")
pub fn set_import_as_model_asset(
  self: Instance(BaseImportData(GroupImportData)),
  value value: Bool,
) -> Nil

/// Reads the `InsertInWorkspace` property of `GroupImportData`.
@external(javascript, "roblox:get", "InsertInWorkspace")
pub fn insert_in_workspace(
  self: Instance(BaseImportData(GroupImportData)),
) -> Bool

/// Sets the `InsertInWorkspace` property of `GroupImportData`.
@external(javascript, "roblox:set", "InsertInWorkspace")
pub fn set_insert_in_workspace(
  self: Instance(BaseImportData(GroupImportData)),
  value value: Bool,
) -> Nil
