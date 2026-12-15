import roblox/types.{type ClassToken, type Instance, type InternalSyncItem}

/// Class token for narrowing values to `InternalSyncItem`.
pub fn class() -> ClassToken(Instance(InternalSyncItem)) {
  types.class_token("InternalSyncItem")
}

/// Creates a new `InternalSyncItem` instance.
@external(javascript, "roblox:new", "InternalSyncItem")
pub fn new() -> Instance(InternalSyncItem)
