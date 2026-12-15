import roblox/types.{type ClassToken, type Instance, type PlaceStatsService}

/// Class token for narrowing values to `PlaceStatsService`.
pub fn class() -> ClassToken(Instance(PlaceStatsService)) {
  types.class_token("PlaceStatsService")
}

/// Returns the `PlaceStatsService` singleton service.
@external(javascript, "roblox:service", "PlaceStatsService")
pub fn service() -> Instance(PlaceStatsService)
