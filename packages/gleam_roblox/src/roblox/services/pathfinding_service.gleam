import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type Path, type PathfindingService,
  type Variant, type Vector3, type Yield,
}

/// Class token for narrowing values to `PathfindingService`.
pub fn class() -> ClassToken(Instance(PathfindingService)) {
  types.class_token("PathfindingService")
}

/// Returns the `PathfindingService` singleton service.
@external(javascript, "roblox:service", "PathfindingService")
pub fn service() -> Instance(PathfindingService)

/// Calls `PathfindingService:CreatePath`.
@external(javascript, "roblox:method_option", "CreatePath")
pub fn create_path(
  self: Instance(PathfindingService),
  agent_parameters agent_parameters: Variant,
) -> Option(Instance(Path))

/// Calls `PathfindingService:FindPathAsync`.
@external(javascript, "roblox:yield_method_option", "FindPathAsync")
pub fn find_path_async(
  self: Instance(PathfindingService),
  start start: Vector3,
  finish finish: Vector3,
  yield yield: Yield,
) -> Option(Instance(Path))
