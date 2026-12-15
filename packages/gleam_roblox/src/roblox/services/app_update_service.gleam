import roblox/types.{type AppUpdateService, type ClassToken, type Instance}

/// Class token for narrowing values to `AppUpdateService`.
pub fn class() -> ClassToken(Instance(AppUpdateService)) {
  types.class_token("AppUpdateService")
}

/// Returns the `AppUpdateService` singleton service.
@external(javascript, "roblox:service", "AppUpdateService")
pub fn service() -> Instance(AppUpdateService)
