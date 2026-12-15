import roblox/types.{type ClassToken, type Instance, type VRStatusService}

/// Class token for narrowing values to `VRStatusService`.
pub fn class() -> ClassToken(Instance(VRStatusService)) {
  types.class_token("VRStatusService")
}

/// Returns the `VRStatusService` singleton service.
@external(javascript, "roblox:service", "VRStatusService")
pub fn service() -> Instance(VRStatusService)
