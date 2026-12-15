import roblox/types.{type ClassToken, type Instance, type StudioCaptureService}

/// Class token for narrowing values to `StudioCaptureService`.
pub fn class() -> ClassToken(Instance(StudioCaptureService)) {
  types.class_token("StudioCaptureService")
}

/// Returns the `StudioCaptureService` singleton service.
@external(javascript, "roblox:service", "StudioCaptureService")
pub fn service() -> Instance(StudioCaptureService)
