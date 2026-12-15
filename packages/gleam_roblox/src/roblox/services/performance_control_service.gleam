import roblox/types.{
  type ClassToken, type Instance, type PerformanceControlService,
}

/// Class token for narrowing values to `PerformanceControlService`.
pub fn class() -> ClassToken(Instance(PerformanceControlService)) {
  types.class_token("PerformanceControlService")
}

/// Returns the `PerformanceControlService` singleton service.
@external(javascript, "roblox:service", "PerformanceControlService")
pub fn service() -> Instance(PerformanceControlService)
