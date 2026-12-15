import roblox/types.{type ChangeHistoryService, type ClassToken, type Instance}

/// Class token for narrowing values to `ChangeHistoryService`.
pub fn class() -> ClassToken(Instance(ChangeHistoryService)) {
  types.class_token("ChangeHistoryService")
}

/// Returns the `ChangeHistoryService` singleton service.
@external(javascript, "roblox:service", "ChangeHistoryService")
pub fn service() -> Instance(ChangeHistoryService)
