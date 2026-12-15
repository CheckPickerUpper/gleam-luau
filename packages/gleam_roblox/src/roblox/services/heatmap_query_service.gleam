import roblox/types.{type ClassToken, type HeatmapQueryService, type Instance}

/// Class token for narrowing values to `HeatmapQueryService`.
pub fn class() -> ClassToken(Instance(HeatmapQueryService)) {
  types.class_token("HeatmapQueryService")
}

/// Returns the `HeatmapQueryService` singleton service.
@external(javascript, "roblox:service", "HeatmapQueryService")
pub fn service() -> Instance(HeatmapQueryService)
