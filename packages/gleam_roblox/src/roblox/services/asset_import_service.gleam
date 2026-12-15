import roblox/types.{type AssetImportService, type ClassToken, type Instance}

/// Class token for narrowing values to `AssetImportService`.
pub fn class() -> ClassToken(Instance(AssetImportService)) {
  types.class_token("AssetImportService")
}

/// Returns the `AssetImportService` singleton service.
@external(javascript, "roblox:service", "AssetImportService")
pub fn service() -> Instance(AssetImportService)
