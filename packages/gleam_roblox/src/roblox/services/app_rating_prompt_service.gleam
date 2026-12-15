import roblox/types.{type AppRatingPromptService, type ClassToken, type Instance}

/// Class token for narrowing values to `AppRatingPromptService`.
pub fn class() -> ClassToken(Instance(AppRatingPromptService)) {
  types.class_token("AppRatingPromptService")
}

/// Returns the `AppRatingPromptService` singleton service.
@external(javascript, "roblox:service", "AppRatingPromptService")
pub fn service() -> Instance(AppRatingPromptService)
