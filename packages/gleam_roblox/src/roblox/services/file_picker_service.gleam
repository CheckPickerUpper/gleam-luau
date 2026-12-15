import roblox/types.{type ClassToken, type FilePickerService, type Instance}

/// Class token for narrowing values to `FilePickerService`.
pub fn class() -> ClassToken(Instance(FilePickerService)) {
  types.class_token("FilePickerService")
}

/// Returns the `FilePickerService` singleton service.
@external(javascript, "roblox:service", "FilePickerService")
pub fn service() -> Instance(FilePickerService)
