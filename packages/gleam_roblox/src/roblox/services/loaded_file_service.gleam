import roblox/types.{type ClassToken, type Instance, type LoadedFileService}

/// Class token for narrowing values to `LoadedFileService`.
pub fn class() -> ClassToken(Instance(LoadedFileService)) {
  types.class_token("LoadedFileService")
}

/// Returns the `LoadedFileService` singleton service.
@external(javascript, "roblox:service", "LoadedFileService")
pub fn service() -> Instance(LoadedFileService)
