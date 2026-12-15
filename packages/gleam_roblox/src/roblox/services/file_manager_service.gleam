import roblox/types.{type ClassToken, type FileManagerService, type Instance}

/// Class token for narrowing values to `FileManagerService`.
pub fn class() -> ClassToken(Instance(FileManagerService)) {
  types.class_token("FileManagerService")
}

/// Returns the `FileManagerService` singleton service.
@external(javascript, "roblox:service", "FileManagerService")
pub fn service() -> Instance(FileManagerService)
