import roblox/types.{
  type ClassToken, type Instance, type ProceduralBehaviorSchedulerService,
}

/// Class token for narrowing values to `ProceduralBehaviorSchedulerService`.
pub fn class() -> ClassToken(Instance(ProceduralBehaviorSchedulerService)) {
  types.class_token("ProceduralBehaviorSchedulerService")
}

/// Returns the `ProceduralBehaviorSchedulerService` singleton service.
@external(javascript, "roblox:service", "ProceduralBehaviorSchedulerService")
pub fn service() -> Instance(ProceduralBehaviorSchedulerService)
