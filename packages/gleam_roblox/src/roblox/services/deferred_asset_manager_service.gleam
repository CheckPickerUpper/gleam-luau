import roblox/types.{
  type ClassToken, type DeferredAssetManagerService, type Instance,
}

/// Class token for narrowing values to `DeferredAssetManagerService`.
pub fn class() -> ClassToken(Instance(DeferredAssetManagerService)) {
  types.class_token("DeferredAssetManagerService")
}

/// Returns the `DeferredAssetManagerService` singleton service.
@external(javascript, "roblox:service", "DeferredAssetManagerService")
pub fn service() -> Instance(DeferredAssetManagerService)
