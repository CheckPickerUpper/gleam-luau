import roblox/types.{type AssetManagerService, type ClassToken, type Instance}

/// Class token for narrowing values to `AssetManagerService`.
pub fn class() -> ClassToken(Instance(AssetManagerService)) {
  types.class_token("AssetManagerService")
}

/// Returns the `AssetManagerService` singleton service.
@external(javascript, "roblox:service", "AssetManagerService")
pub fn service() -> Instance(AssetManagerService)
