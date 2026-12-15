import roblox/types.{type AchievementService, type ClassToken, type Instance}

/// Class token for narrowing values to `AchievementService`.
pub fn class() -> ClassToken(Instance(AchievementService)) {
  types.class_token("AchievementService")
}

/// Returns the `AchievementService` singleton service.
@external(javascript, "roblox:service", "AchievementService")
pub fn service() -> Instance(AchievementService)
