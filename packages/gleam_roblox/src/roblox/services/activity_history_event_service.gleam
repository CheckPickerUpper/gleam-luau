import roblox/types.{
  type ActivityHistoryEventService, type ClassToken, type Instance,
}

/// Class token for narrowing values to `ActivityHistoryEventService`.
pub fn class() -> ClassToken(Instance(ActivityHistoryEventService)) {
  types.class_token("ActivityHistoryEventService")
}

/// Returns the `ActivityHistoryEventService` singleton service.
@external(javascript, "roblox:service", "ActivityHistoryEventService")
pub fn service() -> Instance(ActivityHistoryEventService)
