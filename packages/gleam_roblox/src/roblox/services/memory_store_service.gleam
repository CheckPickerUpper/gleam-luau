import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type MemoryStoreDistributedCounter,
  type MemoryStoreHashMap, type MemoryStoreQueue, type MemoryStoreService,
  type MemoryStoreSortedMap,
}

/// Class token for narrowing values to `MemoryStoreService`.
pub fn class() -> ClassToken(Instance(MemoryStoreService)) {
  types.class_token("MemoryStoreService")
}

/// Creates a new `MemoryStoreService` instance.
@external(javascript, "roblox:new", "MemoryStoreService")
pub fn new() -> Instance(MemoryStoreService)

/// Returns the `MemoryStoreService` singleton service.
@external(javascript, "roblox:service", "MemoryStoreService")
pub fn service() -> Instance(MemoryStoreService)

/// Calls `MemoryStoreService:GetDistributedCounter`.
@external(javascript, "roblox:method_option", "GetDistributedCounter")
pub fn get_distributed_counter(
  self: Instance(MemoryStoreService),
  name name: String,
) -> Option(Instance(MemoryStoreDistributedCounter))

/// Calls `MemoryStoreService:GetHashMap`.
@external(javascript, "roblox:method_option", "GetHashMap")
pub fn get_hash_map(
  self: Instance(MemoryStoreService),
  name name: String,
) -> Option(Instance(MemoryStoreHashMap))

/// Calls `MemoryStoreService:GetQueue`.
@external(javascript, "roblox:method_option", "GetQueue")
pub fn get_queue(
  self: Instance(MemoryStoreService),
  name name: String,
  invisibility_timeout invisibility_timeout: Int,
) -> Option(Instance(MemoryStoreQueue))

/// Calls `MemoryStoreService:GetSortedMap`.
@external(javascript, "roblox:method_option", "GetSortedMap")
pub fn get_sorted_map(
  self: Instance(MemoryStoreService),
  name name: String,
) -> Option(Instance(MemoryStoreSortedMap))
