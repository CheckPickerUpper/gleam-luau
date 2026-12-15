import roblox/types.{type ClassToken, type Instance, type RenderSettings}

/// Class token for narrowing values to `RenderSettings`.
pub fn class() -> ClassToken(Instance(RenderSettings)) {
  types.class_token("RenderSettings")
}

/// Returns the `RenderSettings` singleton service.
@external(javascript, "roblox:service", "RenderSettings")
pub fn service() -> Instance(RenderSettings)
