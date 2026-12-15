import roblox/types.{type ClassToken, type Instance, type InternalSyncService}

/// Class token for narrowing values to `InternalSyncService`.
pub fn class() -> ClassToken(Instance(InternalSyncService)) {
  types.class_token("InternalSyncService")
}

/// Returns the `InternalSyncService` singleton service.
@external(javascript, "roblox:service", "InternalSyncService")
pub fn service() -> Instance(InternalSyncService)
