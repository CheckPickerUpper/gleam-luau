import roblox/types.{type AppAgeSignalsService, type ClassToken, type Instance}

/// Class token for narrowing values to `AppAgeSignalsService`.
pub fn class() -> ClassToken(Instance(AppAgeSignalsService)) {
  types.class_token("AppAgeSignalsService")
}

/// Returns the `AppAgeSignalsService` singleton service.
@external(javascript, "roblox:service", "AppAgeSignalsService")
pub fn service() -> Instance(AppAgeSignalsService)
