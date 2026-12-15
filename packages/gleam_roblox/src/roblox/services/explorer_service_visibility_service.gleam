import roblox/types.{
  type ClassToken, type ExplorerServiceVisibilityService, type Instance,
}

/// Class token for narrowing values to `ExplorerServiceVisibilityService`.
pub fn class() -> ClassToken(Instance(ExplorerServiceVisibilityService)) {
  types.class_token("ExplorerServiceVisibilityService")
}

/// Returns the `ExplorerServiceVisibilityService` singleton service.
@external(javascript, "roblox:service", "ExplorerServiceVisibilityService")
pub fn service() -> Instance(ExplorerServiceVisibilityService)

/// Calls `ExplorerServiceVisibilityService:GetServiceVisibility`.
@external(javascript, "roblox:method", "GetServiceVisibility")
pub fn get_service_visibility(
  self: Instance(ExplorerServiceVisibilityService),
  service service: Instance(sub_1),
) -> Bool
