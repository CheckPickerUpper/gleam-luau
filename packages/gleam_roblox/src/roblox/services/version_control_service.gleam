import roblox/types.{type ClassToken, type Instance, type VersionControlService}

/// Class token for narrowing values to `VersionControlService`.
pub fn class() -> ClassToken(Instance(VersionControlService)) {
  types.class_token("VersionControlService")
}

/// Returns the `VersionControlService` singleton service.
@external(javascript, "roblox:service", "VersionControlService")
pub fn service() -> Instance(VersionControlService)
