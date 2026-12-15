import roblox/types.{
  type ClassToken, type Instance, type LocalStorageService,
  type UserStorageService,
}

/// Class token for narrowing values to `UserStorageService`.
pub fn class() -> ClassToken(Instance(LocalStorageService(UserStorageService))) {
  types.class_token("UserStorageService")
}

/// Returns the `UserStorageService` singleton service.
@external(javascript, "roblox:service", "UserStorageService")
pub fn service() -> Instance(LocalStorageService(UserStorageService))
