import roblox/types.{type AssetCounterService, type ClassToken, type Instance}

/// Class token for narrowing values to `AssetCounterService`.
pub fn class() -> ClassToken(Instance(AssetCounterService)) {
  types.class_token("AssetCounterService")
}

/// Returns the `AssetCounterService` singleton service.
@external(javascript, "roblox:service", "AssetCounterService")
pub fn service() -> Instance(AssetCounterService)
