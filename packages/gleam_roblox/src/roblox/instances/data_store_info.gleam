import roblox/types.{type ClassToken, type DataStoreInfo, type Instance}

/// Class token for narrowing values to `DataStoreInfo`.
pub fn class() -> ClassToken(Instance(DataStoreInfo)) {
  types.class_token("DataStoreInfo")
}

/// Reads the `CreatedTime` property of `DataStoreInfo`.
@external(javascript, "roblox:get", "CreatedTime")
pub fn created_time(self: Instance(DataStoreInfo)) -> Int

/// Reads the `DataStoreName` property of `DataStoreInfo`.
@external(javascript, "roblox:get", "DataStoreName")
pub fn data_store_name(self: Instance(DataStoreInfo)) -> String

/// Reads the `UpdatedTime` property of `DataStoreInfo`.
@external(javascript, "roblox:get", "UpdatedTime")
pub fn updated_time(self: Instance(DataStoreInfo)) -> Int
