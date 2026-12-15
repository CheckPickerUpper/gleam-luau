import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type DataStorePages, type GlobalDataStore, type Instance,
  type OrderedDataStore, type Pages, type Variant, type Yield,
}

/// Class token for narrowing values to `OrderedDataStore`.
pub fn class() -> ClassToken(Instance(GlobalDataStore(OrderedDataStore))) {
  types.class_token("OrderedDataStore")
}

/// Calls `OrderedDataStore:GetSortedAsync`.
@external(javascript, "roblox:yield_method_option", "GetSortedAsync")
pub fn get_sorted_async(
  self: Instance(GlobalDataStore(OrderedDataStore)),
  ascending ascending: Bool,
  pagesize pagesize: Int,
  min_value min_value: Variant,
  max_value max_value: Variant,
  yield yield: Yield,
) -> Option(Instance(Pages(DataStorePages)))
