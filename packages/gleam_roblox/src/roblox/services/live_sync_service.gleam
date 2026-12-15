import roblox/types.{
  type ClassToken, type Connection, type Instance, type LiveSyncService,
  type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `LiveSyncService`.
pub fn class() -> ClassToken(Instance(LiveSyncService)) {
  types.class_token("LiveSyncService")
}

/// Returns the `LiveSyncService` singleton service.
@external(javascript, "roblox:service", "LiveSyncService")
pub fn service() -> Instance(LiveSyncService)

/// Reads the `HasSyncedInstances` property of `LiveSyncService`.
@external(javascript, "roblox:get", "HasSyncedInstances")
pub fn has_synced_instances(self: Instance(LiveSyncService)) -> Bool

/// Calls `LiveSyncService:GetSyncState`.
@external(javascript, "roblox:method", "GetSyncState")
pub fn get_sync_state(
  self: Instance(LiveSyncService),
  instance instance: Instance(sub_1),
) -> Variant

/// Connects to the `LiveSyncService.SyncStatusChanged` event.
@external(javascript, "roblox:event_connect", "SyncStatusChanged")
pub fn on_sync_status_changed(
  self: Instance(LiveSyncService),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `LiveSyncService.SyncStatusChanged` event.
@external(javascript, "roblox:event_once", "SyncStatusChanged")
pub fn once_sync_status_changed(
  self: Instance(LiveSyncService),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `LiveSyncService.SyncStatusChanged` fires.
@external(javascript, "roblox:event_wait", "SyncStatusChanged")
pub fn wait_sync_status_changed(
  self: Instance(LiveSyncService),
  yield: Yield,
) -> Instance(Unknown)
