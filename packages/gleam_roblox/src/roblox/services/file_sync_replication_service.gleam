import roblox/types.{
  type ClassToken, type FileSyncReplicationService, type Instance,
}

/// Class token for narrowing values to `FileSyncReplicationService`.
pub fn class() -> ClassToken(Instance(FileSyncReplicationService)) {
  types.class_token("FileSyncReplicationService")
}

/// Returns the `FileSyncReplicationService` singleton service.
@external(javascript, "roblox:service", "FileSyncReplicationService")
pub fn service() -> Instance(FileSyncReplicationService)
