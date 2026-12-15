import roblox/types.{type ClassToken, type Instance, type LogReporterService}

/// Class token for narrowing values to `LogReporterService`.
pub fn class() -> ClassToken(Instance(LogReporterService)) {
  types.class_token("LogReporterService")
}

/// Returns the `LogReporterService` singleton service.
@external(javascript, "roblox:service", "LogReporterService")
pub fn service() -> Instance(LogReporterService)
