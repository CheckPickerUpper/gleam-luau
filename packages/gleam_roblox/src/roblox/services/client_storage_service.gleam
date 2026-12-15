import roblox/types.{type ClassToken, type ClientStorageService, type Instance}

/// Class token for narrowing values to `ClientStorageService`.
pub fn class() -> ClassToken(Instance(ClientStorageService)) {
  types.class_token("ClientStorageService")
}

/// Returns the `ClientStorageService` singleton service.
@external(javascript, "roblox:service", "ClientStorageService")
pub fn service() -> Instance(ClientStorageService)
