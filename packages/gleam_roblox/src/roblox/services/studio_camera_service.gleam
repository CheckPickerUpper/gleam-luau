import roblox/types.{type ClassToken, type Instance, type StudioCameraService}

/// Class token for narrowing values to `StudioCameraService`.
pub fn class() -> ClassToken(Instance(StudioCameraService)) {
  types.class_token("StudioCameraService")
}

/// Returns the `StudioCameraService` singleton service.
@external(javascript, "roblox:service", "StudioCameraService")
pub fn service() -> Instance(StudioCameraService)
