import roblox/types.{
  type ClassToken, type Instance, type ProcessInstancePhysicsService,
}

/// Class token for narrowing values to `ProcessInstancePhysicsService`.
pub fn class() -> ClassToken(Instance(ProcessInstancePhysicsService)) {
  types.class_token("ProcessInstancePhysicsService")
}

/// Returns the `ProcessInstancePhysicsService` singleton service.
@external(javascript, "roblox:service", "ProcessInstancePhysicsService")
pub fn service() -> Instance(ProcessInstancePhysicsService)
