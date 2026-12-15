import roblox/types.{type AvatarImportService, type ClassToken, type Instance}

/// Class token for narrowing values to `AvatarImportService`.
pub fn class() -> ClassToken(Instance(AvatarImportService)) {
  types.class_token("AvatarImportService")
}

/// Returns the `AvatarImportService` singleton service.
@external(javascript, "roblox:service", "AvatarImportService")
pub fn service() -> Instance(AvatarImportService)
