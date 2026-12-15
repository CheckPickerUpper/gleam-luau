import roblox/types.{type ClassToken, type CloudExecutionService, type Instance}

/// Class token for narrowing values to `CloudExecutionService`.
pub fn class() -> ClassToken(Instance(CloudExecutionService)) {
  types.class_token("CloudExecutionService")
}

/// Returns the `CloudExecutionService` singleton service.
@external(javascript, "roblox:service", "CloudExecutionService")
pub fn service() -> Instance(CloudExecutionService)
