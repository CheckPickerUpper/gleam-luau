import roblox/types.{
  type ClassToken, type ExperienceStateCaptureService, type Instance,
}

/// Class token for narrowing values to `ExperienceStateCaptureService`.
pub fn class() -> ClassToken(Instance(ExperienceStateCaptureService)) {
  types.class_token("ExperienceStateCaptureService")
}

/// Returns the `ExperienceStateCaptureService` singleton service.
@external(javascript, "roblox:service", "ExperienceStateCaptureService")
pub fn service() -> Instance(ExperienceStateCaptureService)
