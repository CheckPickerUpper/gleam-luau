import roblox/types.{type ClassToken, type Instance, type StudioAssetService}

/// Class token for narrowing values to `StudioAssetService`.
pub fn class() -> ClassToken(Instance(StudioAssetService)) {
  types.class_token("StudioAssetService")
}

/// Returns the `StudioAssetService` singleton service.
@external(javascript, "roblox:service", "StudioAssetService")
pub fn service() -> Instance(StudioAssetService)
