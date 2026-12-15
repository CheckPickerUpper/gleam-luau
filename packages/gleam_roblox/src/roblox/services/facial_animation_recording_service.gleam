import roblox/types.{
  type ClassToken, type FacialAnimationRecordingService, type Instance,
}

/// Class token for narrowing values to `FacialAnimationRecordingService`.
pub fn class() -> ClassToken(Instance(FacialAnimationRecordingService)) {
  types.class_token("FacialAnimationRecordingService")
}

/// Returns the `FacialAnimationRecordingService` singleton service.
@external(javascript, "roblox:service", "FacialAnimationRecordingService")
pub fn service() -> Instance(FacialAnimationRecordingService)
