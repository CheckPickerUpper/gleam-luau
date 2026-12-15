import roblox/types.{
  type AppStorageService, type ClassToken, type Instance,
  type LocalStorageService,
}

/// Class token for narrowing values to `AppStorageService`.
pub fn class() -> ClassToken(Instance(LocalStorageService(AppStorageService))) {
  types.class_token("AppStorageService")
}

/// Returns the `AppStorageService` singleton service.
@external(javascript, "roblox:service", "AppStorageService")
pub fn service() -> Instance(LocalStorageService(AppStorageService))
