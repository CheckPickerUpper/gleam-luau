import roblox/types.{
  type ClassToken, type ExperienceStateRecordingService, type Instance,
}

/// Class token for narrowing values to `ExperienceStateRecordingService`.
pub fn class() -> ClassToken(Instance(ExperienceStateRecordingService)) {
  types.class_token("ExperienceStateRecordingService")
}

/// Returns the `ExperienceStateRecordingService` singleton service.
@external(javascript, "roblox:service", "ExperienceStateRecordingService")
pub fn service() -> Instance(ExperienceStateRecordingService)
