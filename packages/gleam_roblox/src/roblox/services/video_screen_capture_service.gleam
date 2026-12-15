import roblox/types.{
  type ClassToken, type Instance, type VideoScreenCaptureService,
}

/// Class token for narrowing values to `VideoScreenCaptureService`.
pub fn class() -> ClassToken(Instance(VideoScreenCaptureService)) {
  types.class_token("VideoScreenCaptureService")
}

/// Returns the `VideoScreenCaptureService` singleton service.
@external(javascript, "roblox:service", "VideoScreenCaptureService")
pub fn service() -> Instance(VideoScreenCaptureService)
