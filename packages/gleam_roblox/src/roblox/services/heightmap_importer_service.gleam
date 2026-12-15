import roblox/types.{
  type ClassToken, type HeightmapImporterService, type Instance,
}

/// Class token for narrowing values to `HeightmapImporterService`.
pub fn class() -> ClassToken(Instance(HeightmapImporterService)) {
  types.class_token("HeightmapImporterService")
}

/// Creates a new `HeightmapImporterService` instance.
@external(javascript, "roblox:new", "HeightmapImporterService")
pub fn new() -> Instance(HeightmapImporterService)

/// Returns the `HeightmapImporterService` singleton service.
@external(javascript, "roblox:service", "HeightmapImporterService")
pub fn service() -> Instance(HeightmapImporterService)
