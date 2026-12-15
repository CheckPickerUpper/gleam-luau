import roblox/types.{
  type ClassToken, type DataStoreKeyPages, type Instance, type Pages,
}

/// Class token for narrowing values to `DataStoreKeyPages`.
pub fn class() -> ClassToken(Instance(Pages(DataStoreKeyPages))) {
  types.class_token("DataStoreKeyPages")
}

/// Reads the `Cursor` property of `DataStoreKeyPages`.
@external(javascript, "roblox:get", "Cursor")
pub fn cursor(self: Instance(Pages(DataStoreKeyPages))) -> String
