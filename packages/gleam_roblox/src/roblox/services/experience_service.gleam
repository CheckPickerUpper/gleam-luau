import roblox/types.{type ClassToken, type ExperienceService, type Instance}

/// Class token for narrowing values to `ExperienceService`.
pub fn class() -> ClassToken(Instance(ExperienceService)) {
  types.class_token("ExperienceService")
}

/// Returns the `ExperienceService` singleton service.
@external(javascript, "roblox:service", "ExperienceService")
pub fn service() -> Instance(ExperienceService)
