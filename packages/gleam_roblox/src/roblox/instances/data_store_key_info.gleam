import roblox/types.{
  type Array, type ClassToken, type DataStoreKeyInfo, type Instance,
  type Variant,
}

/// Class token for narrowing values to `DataStoreKeyInfo`.
pub fn class() -> ClassToken(Instance(DataStoreKeyInfo)) {
  types.class_token("DataStoreKeyInfo")
}

/// Reads the `CreatedTime` property of `DataStoreKeyInfo`.
@external(javascript, "roblox:get", "CreatedTime")
pub fn created_time(self: Instance(DataStoreKeyInfo)) -> Int

/// Reads the `UpdatedTime` property of `DataStoreKeyInfo`.
@external(javascript, "roblox:get", "UpdatedTime")
pub fn updated_time(self: Instance(DataStoreKeyInfo)) -> Int

/// Reads the `Version` property of `DataStoreKeyInfo`.
@external(javascript, "roblox:get", "Version")
pub fn version(self: Instance(DataStoreKeyInfo)) -> String

/// Calls `DataStoreKeyInfo:GetMetadata`.
@external(javascript, "roblox:method", "GetMetadata")
pub fn get_metadata(self: Instance(DataStoreKeyInfo)) -> Variant

/// Calls `DataStoreKeyInfo:GetUserIds`.
@external(javascript, "roblox:method_array", "GetUserIds")
pub fn get_user_ids(self: Instance(DataStoreKeyInfo)) -> Array(Variant)
