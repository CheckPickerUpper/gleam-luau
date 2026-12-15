import roblox/types.{
  type ClassToken, type Instance, type InstanceFileSyncService,
}

/// Class token for narrowing values to `InstanceFileSyncService`.
pub fn class() -> ClassToken(Instance(InstanceFileSyncService)) {
  types.class_token("InstanceFileSyncService")
}

/// Returns the `InstanceFileSyncService` singleton service.
@external(javascript, "roblox:service", "InstanceFileSyncService")
pub fn service() -> Instance(InstanceFileSyncService)
