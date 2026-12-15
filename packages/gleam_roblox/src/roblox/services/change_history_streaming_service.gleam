import roblox/types.{
  type ChangeHistoryStreamingService, type ClassToken, type Instance,
}

/// Class token for narrowing values to `ChangeHistoryStreamingService`.
pub fn class() -> ClassToken(Instance(ChangeHistoryStreamingService)) {
  types.class_token("ChangeHistoryStreamingService")
}

/// Returns the `ChangeHistoryStreamingService` singleton service.
@external(javascript, "roblox:service", "ChangeHistoryStreamingService")
pub fn service() -> Instance(ChangeHistoryStreamingService)
