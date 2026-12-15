import roblox/types.{
  type ClassToken, type ImageScreenCaptureService, type Instance,
}

/// Class token for narrowing values to `ImageScreenCaptureService`.
pub fn class() -> ClassToken(Instance(ImageScreenCaptureService)) {
  types.class_token("ImageScreenCaptureService")
}

/// Returns the `ImageScreenCaptureService` singleton service.
@external(javascript, "roblox:service", "ImageScreenCaptureService")
pub fn service() -> Instance(ImageScreenCaptureService)
