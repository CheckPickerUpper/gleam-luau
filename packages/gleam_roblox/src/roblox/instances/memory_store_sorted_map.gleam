import roblox/enums/sort_direction
import roblox/types.{
  type Array, type ClassToken, type Instance, type LuauFunction,
  type MemoryStoreSortedMap, type Variant, type Yield,
}

/// Class token for narrowing values to `MemoryStoreSortedMap`.
pub fn class() -> ClassToken(Instance(MemoryStoreSortedMap)) {
  types.class_token("MemoryStoreSortedMap")
}

/// Calls `MemoryStoreSortedMap:GetAsync`.
@external(javascript, "roblox:yield_method", "GetAsync")
pub fn get_async(
  self: Instance(MemoryStoreSortedMap),
  key key: String,
  yield yield: Yield,
) -> Variant

/// Calls `MemoryStoreSortedMap:GetRangeAsync`.
@external(javascript, "roblox:yield_method_array", "GetRangeAsync")
pub fn get_range_async(
  self: Instance(MemoryStoreSortedMap),
  direction direction: sort_direction.SortDirection,
  count count: Int,
  exclusive_lower_bound exclusive_lower_bound: Variant,
  exclusive_upper_bound exclusive_upper_bound: Variant,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `MemoryStoreSortedMap:GetSizeAsync`.
@external(javascript, "roblox:yield_method", "GetSizeAsync")
pub fn get_size_async(
  self: Instance(MemoryStoreSortedMap),
  yield yield: Yield,
) -> Int

/// Calls `MemoryStoreSortedMap:RemoveAsync`.
@external(javascript, "roblox:yield_method", "RemoveAsync")
pub fn remove_async(
  self: Instance(MemoryStoreSortedMap),
  key key: String,
  yield yield: Yield,
) -> Nil

/// Calls `MemoryStoreSortedMap:SetAsync`.
@external(javascript, "roblox:yield_method", "SetAsync")
pub fn set_async(
  self: Instance(MemoryStoreSortedMap),
  key key: String,
  value value: Variant,
  expiration expiration: Int,
  sort_key sort_key: Variant,
  yield yield: Yield,
) -> Bool

/// Calls `MemoryStoreSortedMap:UpdateAsync`.
@external(javascript, "roblox:yield_method", "UpdateAsync")
pub fn update_async(
  self: Instance(MemoryStoreSortedMap),
  key key: String,
  transform_function transform_function: LuauFunction,
  expiration expiration: Int,
  yield yield: Yield,
) -> Variant
