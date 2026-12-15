import roblox/types.{
  type ClassToken, type Instance, type MemoryStoreDistributedCounter, type Yield,
}

/// Class token for narrowing values to `MemoryStoreDistributedCounter`.
pub fn class() -> ClassToken(Instance(MemoryStoreDistributedCounter)) {
  types.class_token("MemoryStoreDistributedCounter")
}

/// Calls `MemoryStoreDistributedCounter:GetAsync`.
@external(javascript, "roblox:yield_method", "GetAsync")
pub fn get_async(
  self: Instance(MemoryStoreDistributedCounter),
  yield yield: Yield,
) -> Int

/// Calls `MemoryStoreDistributedCounter:IncrementAsync`.
@external(javascript, "roblox:yield_method", "IncrementAsync")
pub fn increment_async(
  self: Instance(MemoryStoreDistributedCounter),
  delta delta: Int,
  expiration expiration: Int,
  yield yield: Yield,
) -> Int
