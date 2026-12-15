import roblox/types.{
  type ClassToken, type Instance, type MemoryStoreQueue, type Variant,
  type Yield,
}

/// Class token for narrowing values to `MemoryStoreQueue`.
pub fn class() -> ClassToken(Instance(MemoryStoreQueue)) {
  types.class_token("MemoryStoreQueue")
}

/// Calls `MemoryStoreQueue:AddAsync`.
@external(javascript, "roblox:yield_method", "AddAsync")
pub fn add_async(
  self: Instance(MemoryStoreQueue),
  value value: Variant,
  expiration expiration: Int,
  priority priority: Float,
  yield yield: Yield,
) -> Nil

/// Calls `MemoryStoreQueue:GetSizeAsync`.
@external(javascript, "roblox:yield_method", "GetSizeAsync")
pub fn get_size_async(
  self: Instance(MemoryStoreQueue),
  exclude_invisible exclude_invisible: Bool,
  yield yield: Yield,
) -> Int

/// Calls `MemoryStoreQueue:ReadAsync`.
@external(javascript, "roblox:yield_method", "ReadAsync")
pub fn read_async(
  self: Instance(MemoryStoreQueue),
  count count: Int,
  all_or_nothing all_or_nothing: Bool,
  wait_timeout wait_timeout: Float,
  yield yield: Yield,
) -> Variant

/// Calls `MemoryStoreQueue:RemoveAsync`.
@external(javascript, "roblox:yield_method", "RemoveAsync")
pub fn remove_async(
  self: Instance(MemoryStoreQueue),
  id id: String,
  yield yield: Yield,
) -> Nil
