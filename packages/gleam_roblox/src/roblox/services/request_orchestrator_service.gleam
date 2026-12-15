import roblox/types.{
  type ClassToken, type Instance, type RequestOrchestratorService,
}

/// Class token for narrowing values to `RequestOrchestratorService`.
pub fn class() -> ClassToken(Instance(RequestOrchestratorService)) {
  types.class_token("RequestOrchestratorService")
}

/// Returns the `RequestOrchestratorService` singleton service.
@external(javascript, "roblox:service", "RequestOrchestratorService")
pub fn service() -> Instance(RequestOrchestratorService)
