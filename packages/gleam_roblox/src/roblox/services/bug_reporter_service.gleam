import roblox/types.{type BugReporterService, type ClassToken, type Instance}

/// Class token for narrowing values to `BugReporterService`.
pub fn class() -> ClassToken(Instance(BugReporterService)) {
  types.class_token("BugReporterService")
}

/// Returns the `BugReporterService` singleton service.
@external(javascript, "roblox:service", "BugReporterService")
pub fn service() -> Instance(BugReporterService)
