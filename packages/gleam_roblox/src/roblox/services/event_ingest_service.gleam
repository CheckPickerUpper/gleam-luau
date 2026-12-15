import roblox/types.{type ClassToken, type EventIngestService, type Instance}

/// Class token for narrowing values to `EventIngestService`.
pub fn class() -> ClassToken(Instance(EventIngestService)) {
  types.class_token("EventIngestService")
}

/// Returns the `EventIngestService` singleton service.
@external(javascript, "roblox:service", "EventIngestService")
pub fn service() -> Instance(EventIngestService)
