import roblox/types.{type ClassToken, type DataStoreKey, type Instance}

/// Class token for narrowing values to `DataStoreKey`.
pub fn class() -> ClassToken(Instance(DataStoreKey)) {
  types.class_token("DataStoreKey")
}

/// Reads the `KeyName` property of `DataStoreKey`.
@external(javascript, "roblox:get", "KeyName")
pub fn key_name(self: Instance(DataStoreKey)) -> String
