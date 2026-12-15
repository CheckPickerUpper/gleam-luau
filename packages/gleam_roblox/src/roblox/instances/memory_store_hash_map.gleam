import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type LuauFunction, type MemoryStoreHashMap,
  type MemoryStoreHashMapPages, type Pages, type Variant, type Yield,
}

/// Class token for narrowing values to `MemoryStoreHashMap`.
pub fn class() -> ClassToken(Instance(MemoryStoreHashMap)) {
  types.class_token("MemoryStoreHashMap")
}

/// Calls `MemoryStoreHashMap:GetAsync`.
@external(javascript, "roblox:yield_method", "GetAsync")
pub fn get_async(
  self: Instance(MemoryStoreHashMap),
  key key: String,
  yield yield: Yield,
) -> Variant

/// Calls `MemoryStoreHashMap:ListItemsAsync`.
@external(javascript, "roblox:yield_method_option", "ListItemsAsync")
pub fn list_items_async(
  self: Instance(MemoryStoreHashMap),
  count count: Int,
  yield yield: Yield,
) -> Option(Instance(Pages(MemoryStoreHashMapPages)))

/// Calls `MemoryStoreHashMap:RemoveAsync`.
@external(javascript, "roblox:yield_method", "RemoveAsync")
pub fn remove_async(
  self: Instance(MemoryStoreHashMap),
  key key: String,
  yield yield: Yield,
) -> Nil

/// Calls `MemoryStoreHashMap:SetAsync`.
@external(javascript, "roblox:yield_method", "SetAsync")
pub fn set_async(
  self: Instance(MemoryStoreHashMap),
  key key: String,
  value value: Variant,
  expiration expiration: Int,
  yield yield: Yield,
) -> Bool

/// Calls `MemoryStoreHashMap:UpdateAsync`.
@external(javascript, "roblox:yield_method", "UpdateAsync")
pub fn update_async(
  self: Instance(MemoryStoreHashMap),
  key key: String,
  transform_function transform_function: LuauFunction,
  expiration expiration: Int,
  yield yield: Yield,
) -> Variant
