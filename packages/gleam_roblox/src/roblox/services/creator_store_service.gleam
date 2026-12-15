import roblox/types.{type ClassToken, type CreatorStoreService, type Instance}

/// Class token for narrowing values to `CreatorStoreService`.
pub fn class() -> ClassToken(Instance(CreatorStoreService)) {
  types.class_token("CreatorStoreService")
}

/// Returns the `CreatorStoreService` singleton service.
@external(javascript, "roblox:service", "CreatorStoreService")
pub fn service() -> Instance(CreatorStoreService)
