import roblox/types.{
  type ClassToken, type Exact, type Instance, type LocalStorageService,
  type Unknown,
}

/// Class token for narrowing values to `LocalStorageService`.
pub fn class() -> ClassToken(Instance(LocalStorageService(Unknown))) {
  types.class_token("LocalStorageService")
}

/// Returns the `LocalStorageService` singleton service.
@external(javascript, "roblox:service", "LocalStorageService")
pub fn service() -> Instance(LocalStorageService(Exact))
