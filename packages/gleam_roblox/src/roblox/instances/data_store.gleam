import gleam/option.{type Option}
import roblox/enums/sort_direction
import roblox/types.{
  type ClassToken, type DataStore, type DataStoreKeyPages,
  type DataStoreVersionPages, type GlobalDataStore, type Instance, type Pages,
  type Variant, type Yield,
}

/// Class token for narrowing values to `DataStore`.
pub fn class() -> ClassToken(Instance(GlobalDataStore(DataStore))) {
  types.class_token("DataStore")
}

/// Calls `DataStore:GetVersionAsync`.
@external(javascript, "roblox:yield_method", "GetVersionAsync")
pub fn get_version_async(
  self: Instance(GlobalDataStore(DataStore)),
  key key: String,
  version version: String,
  yield yield: Yield,
) -> Variant

/// Calls `DataStore:GetVersionAtTimeAsync`.
@external(javascript, "roblox:yield_method", "GetVersionAtTimeAsync")
pub fn get_version_at_time_async(
  self: Instance(GlobalDataStore(DataStore)),
  key key: String,
  timestamp timestamp: Int,
  yield yield: Yield,
) -> Variant

/// Calls `DataStore:ListKeysAsync`.
@external(javascript, "roblox:yield_method_option", "ListKeysAsync")
pub fn list_keys_async(
  self: Instance(GlobalDataStore(DataStore)),
  prefix prefix: String,
  page_size page_size: Int,
  cursor cursor: String,
  exclude_deleted exclude_deleted: Bool,
  yield yield: Yield,
) -> Option(Instance(Pages(DataStoreKeyPages)))

/// Calls `DataStore:ListVersionsAsync`.
@external(javascript, "roblox:yield_method_option", "ListVersionsAsync")
pub fn list_versions_async(
  self: Instance(GlobalDataStore(DataStore)),
  key key: String,
  sort_direction sort_direction: sort_direction.SortDirection,
  min_date min_date: Int,
  max_date max_date: Int,
  page_size page_size: Int,
  yield yield: Yield,
) -> Option(Instance(Pages(DataStoreVersionPages)))
