import roblox/types.{
  type ClassToken, type DataStoreObjectVersionInfo, type Instance,
}

/// Class token for narrowing values to `DataStoreObjectVersionInfo`.
pub fn class() -> ClassToken(Instance(DataStoreObjectVersionInfo)) {
  types.class_token("DataStoreObjectVersionInfo")
}

/// Reads the `CreatedTime` property of `DataStoreObjectVersionInfo`.
@external(javascript, "roblox:get", "CreatedTime")
pub fn created_time(self: Instance(DataStoreObjectVersionInfo)) -> Int

/// Reads the `IsDeleted` property of `DataStoreObjectVersionInfo`.
@external(javascript, "roblox:get", "IsDeleted")
pub fn is_deleted(self: Instance(DataStoreObjectVersionInfo)) -> Bool

/// Reads the `Version` property of `DataStoreObjectVersionInfo`.
@external(javascript, "roblox:get", "Version")
pub fn version(self: Instance(DataStoreObjectVersionInfo)) -> String
