import roblox/types.{type ClassToken, type Instance, type PopLatencyService}

/// Class token for narrowing values to `PopLatencyService`.
pub fn class() -> ClassToken(Instance(PopLatencyService)) {
  types.class_token("PopLatencyService")
}

/// Returns the `PopLatencyService` singleton service.
@external(javascript, "roblox:service", "PopLatencyService")
pub fn service() -> Instance(PopLatencyService)
