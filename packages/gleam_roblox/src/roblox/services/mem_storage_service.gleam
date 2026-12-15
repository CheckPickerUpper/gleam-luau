import roblox/types.{type ClassToken, type Instance, type MemStorageService}

/// Class token for narrowing values to `MemStorageService`.
pub fn class() -> ClassToken(Instance(MemStorageService)) {
  types.class_token("MemStorageService")
}

/// Returns the `MemStorageService` singleton service.
@external(javascript, "roblox:service", "MemStorageService")
pub fn service() -> Instance(MemStorageService)
