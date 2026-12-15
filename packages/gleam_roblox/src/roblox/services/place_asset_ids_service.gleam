import roblox/types.{type ClassToken, type Instance, type PlaceAssetIdsService}

/// Class token for narrowing values to `PlaceAssetIdsService`.
pub fn class() -> ClassToken(Instance(PlaceAssetIdsService)) {
  types.class_token("PlaceAssetIdsService")
}

/// Returns the `PlaceAssetIdsService` singleton service.
@external(javascript, "roblox:service", "PlaceAssetIdsService")
pub fn service() -> Instance(PlaceAssetIdsService)
