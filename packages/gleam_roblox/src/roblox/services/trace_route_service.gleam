import roblox/types.{type ClassToken, type Instance, type TraceRouteService}

/// Class token for narrowing values to `TraceRouteService`.
pub fn class() -> ClassToken(Instance(TraceRouteService)) {
  types.class_token("TraceRouteService")
}

/// Returns the `TraceRouteService` singleton service.
@external(javascript, "roblox:service", "TraceRouteService")
pub fn service() -> Instance(TraceRouteService)
