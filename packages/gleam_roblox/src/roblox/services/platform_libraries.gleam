import roblox/types.{type ClassToken, type Instance, type PlatformLibraries}

/// Class token for narrowing values to `PlatformLibraries`.
pub fn class() -> ClassToken(Instance(PlatformLibraries)) {
  types.class_token("PlatformLibraries")
}

/// Returns the `PlatformLibraries` singleton service.
@external(javascript, "roblox:service", "PlatformLibraries")
pub fn service() -> Instance(PlatformLibraries)
