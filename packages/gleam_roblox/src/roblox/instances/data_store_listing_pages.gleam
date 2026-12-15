import roblox/types.{
  type ClassToken, type DataStoreListingPages, type Instance, type Pages,
}

/// Class token for narrowing values to `DataStoreListingPages`.
pub fn class() -> ClassToken(Instance(Pages(DataStoreListingPages))) {
  types.class_token("DataStoreListingPages")
}

/// Reads the `Cursor` property of `DataStoreListingPages`.
@external(javascript, "roblox:get", "Cursor")
pub fn cursor(self: Instance(Pages(DataStoreListingPages))) -> String
