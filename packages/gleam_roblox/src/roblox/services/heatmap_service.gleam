import roblox/types.{type ClassToken, type HeatmapService, type Instance}

/// Class token for narrowing values to `HeatmapService`.
pub fn class() -> ClassToken(Instance(HeatmapService)) {
  types.class_token("HeatmapService")
}

/// Returns the `HeatmapService` singleton service.
@external(javascript, "roblox:service", "HeatmapService")
pub fn service() -> Instance(HeatmapService)
