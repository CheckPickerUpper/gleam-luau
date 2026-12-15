import roblox/types.{type ClassToken, type Instance, type TelemetryService}

/// Class token for narrowing values to `TelemetryService`.
pub fn class() -> ClassToken(Instance(TelemetryService)) {
  types.class_token("TelemetryService")
}

/// Returns the `TelemetryService` singleton service.
@external(javascript, "roblox:service", "TelemetryService")
pub fn service() -> Instance(TelemetryService)
