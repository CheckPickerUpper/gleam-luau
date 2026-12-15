import roblox/types.{
  type ClassToken, type Instance, type VisualizationModeCategory,
}

/// Class token for narrowing values to `VisualizationModeCategory`.
pub fn class() -> ClassToken(Instance(VisualizationModeCategory)) {
  types.class_token("VisualizationModeCategory")
}

/// Creates a new `VisualizationModeCategory` instance.
@external(javascript, "roblox:new", "VisualizationModeCategory")
pub fn new() -> Instance(VisualizationModeCategory)
