import roblox/types.{type ClassToken, type Instance, type QDir, type Studio}

/// Class token for narrowing values to `Studio`.
pub fn class() -> ClassToken(Instance(Studio)) {
  types.class_token("Studio")
}

/// Returns the `Studio` singleton service.
@external(javascript, "roblox:service", "Studio")
pub fn service() -> Instance(Studio)

/// Reads the `LocalAssetsFolder` property of `Studio`.
@external(javascript, "roblox:get", "LocalAssetsFolder")
pub fn local_assets_folder(self: Instance(Studio)) -> QDir
