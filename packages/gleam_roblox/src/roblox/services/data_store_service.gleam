import gleam/option.{type Option}
import roblox/enums/data_store_request_type
import roblox/types.{
  type ClassToken, type DataStore, type DataStoreListingPages,
  type DataStoreService, type GlobalDataStore, type Instance,
  type OrderedDataStore, type Pages, type Yield,
}

/// Class token for narrowing values to `DataStoreService`.
pub fn class() -> ClassToken(Instance(DataStoreService)) {
  types.class_token("DataStoreService")
}

/// Returns the `DataStoreService` singleton service.
@external(javascript, "roblox:service", "DataStoreService")
pub fn service() -> Instance(DataStoreService)

/// Calls `DataStoreService:GetDataStore`.
@external(javascript, "roblox:method_option", "GetDataStore")
pub fn get_data_store(
  self: Instance(DataStoreService),
  name name: String,
  scope scope: String,
  options options: Instance(sub_1),
) -> Option(Instance(GlobalDataStore(DataStore)))

/// Calls `DataStoreService:GetGlobalDataStore`.
@external(javascript, "roblox:method_option", "GetGlobalDataStore")
pub fn get_global_data_store(
  self: Instance(DataStoreService),
) -> Option(Instance(GlobalDataStore(DataStore)))

/// Calls `DataStoreService:GetOrderedDataStore`.
@external(javascript, "roblox:method_option", "GetOrderedDataStore")
pub fn get_ordered_data_store(
  self: Instance(DataStoreService),
  name name: String,
  scope scope: String,
) -> Option(Instance(GlobalDataStore(OrderedDataStore)))

/// Calls `DataStoreService:GetRequestBudgetForRequestType`.
@external(javascript, "roblox:method", "GetRequestBudgetForRequestType")
pub fn get_request_budget_for_request_type(
  self: Instance(DataStoreService),
  request_type request_type: data_store_request_type.DataStoreRequestType,
) -> Int

/// Calls `DataStoreService:SetRateLimitForRequestType`.
@external(javascript, "roblox:method", "SetRateLimitForRequestType")
pub fn set_rate_limit_for_request_type(
  self: Instance(DataStoreService),
  request_type request_type: data_store_request_type.DataStoreRequestType,
  base_limit base_limit: Int,
  per_player_limit per_player_limit: Int,
) -> Nil

/// Calls `DataStoreService:ListDataStoresAsync`.
@external(javascript, "roblox:yield_method_option", "ListDataStoresAsync")
pub fn list_data_stores_async(
  self: Instance(DataStoreService),
  prefix prefix: String,
  page_size page_size: Int,
  cursor cursor: String,
  yield yield: Yield,
) -> Option(Instance(Pages(DataStoreListingPages)))
