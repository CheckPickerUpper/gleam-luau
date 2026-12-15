import roblox/types.{type ClassToken, type CoreScriptSyncService, type Instance}

/// Class token for narrowing values to `CoreScriptSyncService`.
pub fn class() -> ClassToken(Instance(CoreScriptSyncService)) {
  types.class_token("CoreScriptSyncService")
}

/// Returns the `CoreScriptSyncService` singleton service.
@external(javascript, "roblox:service", "CoreScriptSyncService")
pub fn service() -> Instance(CoreScriptSyncService)
