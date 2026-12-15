import roblox/types.{
  type ClassToken, type Instance, type VisualizationModeService,
}

/// Class token for narrowing values to `VisualizationModeService`.
pub fn class() -> ClassToken(Instance(VisualizationModeService)) {
  types.class_token("VisualizationModeService")
}

/// Returns the `VisualizationModeService` singleton service.
@external(javascript, "roblox:service", "VisualizationModeService")
pub fn service() -> Instance(VisualizationModeService)
