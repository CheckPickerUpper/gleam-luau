import roblox/types.{type ClassToken, type Instance, type RomarkService}

/// Class token for narrowing values to `RomarkService`.
pub fn class() -> ClassToken(Instance(RomarkService)) {
  types.class_token("RomarkService")
}

/// Returns the `RomarkService` singleton service.
@external(javascript, "roblox:service", "RomarkService")
pub fn service() -> Instance(RomarkService)

/// Calls `RomarkService:EndRemoteRomarkTest`.
@external(javascript, "roblox:method", "EndRemoteRomarkTest")
pub fn end_remote_romark_test(self: Instance(RomarkService)) -> Nil
