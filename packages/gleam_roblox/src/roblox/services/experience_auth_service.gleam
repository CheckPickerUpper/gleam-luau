import roblox/types.{type ClassToken, type ExperienceAuthService, type Instance}

/// Class token for narrowing values to `ExperienceAuthService`.
pub fn class() -> ClassToken(Instance(ExperienceAuthService)) {
  types.class_token("ExperienceAuthService")
}

/// Returns the `ExperienceAuthService` singleton service.
@external(javascript, "roblox:service", "ExperienceAuthService")
pub fn service() -> Instance(ExperienceAuthService)
