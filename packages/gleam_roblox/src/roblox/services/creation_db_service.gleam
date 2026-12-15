import roblox/types.{type ClassToken, type CreationDBService, type Instance}

/// Class token for narrowing values to `CreationDBService`.
pub fn class() -> ClassToken(Instance(CreationDBService)) {
  types.class_token("CreationDBService")
}

/// Returns the `CreationDBService` singleton service.
@external(javascript, "roblox:service", "CreationDBService")
pub fn service() -> Instance(CreationDBService)
