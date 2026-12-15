import roblox/types.{type AssetQualityService, type ClassToken, type Instance}

/// Class token for narrowing values to `AssetQualityService`.
pub fn class() -> ClassToken(Instance(AssetQualityService)) {
  types.class_token("AssetQualityService")
}

/// Returns the `AssetQualityService` singleton service.
@external(javascript, "roblox:service", "AssetQualityService")
pub fn service() -> Instance(AssetQualityService)
