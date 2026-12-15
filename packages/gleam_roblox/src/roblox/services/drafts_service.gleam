import roblox/types.{type ClassToken, type DraftsService, type Instance}

/// Class token for narrowing values to `DraftsService`.
pub fn class() -> ClassToken(Instance(DraftsService)) {
  types.class_token("DraftsService")
}

/// Returns the `DraftsService` singleton service.
@external(javascript, "roblox:service", "DraftsService")
pub fn service() -> Instance(DraftsService)
