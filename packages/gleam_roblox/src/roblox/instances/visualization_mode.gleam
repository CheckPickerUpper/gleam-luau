import roblox/types.{type ClassToken, type Instance, type VisualizationMode}

/// Class token for narrowing values to `VisualizationMode`.
pub fn class() -> ClassToken(Instance(VisualizationMode)) {
  types.class_token("VisualizationMode")
}

/// Creates a new `VisualizationMode` instance.
@external(javascript, "roblox:new", "VisualizationMode")
pub fn new() -> Instance(VisualizationMode)
