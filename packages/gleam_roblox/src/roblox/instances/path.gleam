import roblox/enums/path_status
import roblox/types.{
  type Array, type ClassToken, type Connection, type Instance, type Path,
  type Variant, type Vector3, type Yield,
}

/// Class token for narrowing values to `Path`.
pub fn class() -> ClassToken(Instance(Path)) {
  types.class_token("Path")
}

/// Reads the `Status` property of `Path`.
@external(javascript, "roblox:get", "Status")
pub fn status(self: Instance(Path)) -> path_status.PathStatus

/// Calls `Path:GetWaypoints`.
@external(javascript, "roblox:method_array", "GetWaypoints")
pub fn get_waypoints(self: Instance(Path)) -> Array(Variant)

/// Calls `Path:CheckOcclusionAsync`.
@external(javascript, "roblox:yield_method", "CheckOcclusionAsync")
pub fn check_occlusion_async(
  self: Instance(Path),
  start start: Int,
  yield yield: Yield,
) -> Int

/// Calls `Path:ComputeAsync`.
@external(javascript, "roblox:yield_method", "ComputeAsync")
pub fn compute_async(
  self: Instance(Path),
  start start: Vector3,
  finish finish: Vector3,
  yield yield: Yield,
) -> Nil

/// Connects to the `Path.Blocked` event.
@external(javascript, "roblox:event_connect", "Blocked")
pub fn on_blocked(self: Instance(Path), notify: fn(Int) -> Nil) -> Connection

/// Connects once to the `Path.Blocked` event.
@external(javascript, "roblox:event_once", "Blocked")
pub fn once_blocked(self: Instance(Path), notify: fn(Int) -> Nil) -> Connection

/// Yields until `Path.Blocked` fires.
@external(javascript, "roblox:event_wait", "Blocked")
pub fn wait_blocked(self: Instance(Path), yield: Yield) -> Int

/// Connects to the `Path.Unblocked` event.
@external(javascript, "roblox:event_connect", "Unblocked")
pub fn on_unblocked(self: Instance(Path), notify: fn(Int) -> Nil) -> Connection

/// Connects once to the `Path.Unblocked` event.
@external(javascript, "roblox:event_once", "Unblocked")
pub fn once_unblocked(
  self: Instance(Path),
  notify: fn(Int) -> Nil,
) -> Connection

/// Yields until `Path.Unblocked` fires.
@external(javascript, "roblox:event_wait", "Unblocked")
pub fn wait_unblocked(self: Instance(Path), yield: Yield) -> Int
