import roblox/types.{type ClassToken, type CorePackages, type Instance}

/// Class token for narrowing values to `CorePackages`.
pub fn class() -> ClassToken(Instance(CorePackages)) {
  types.class_token("CorePackages")
}

/// Returns the `CorePackages` singleton service.
@external(javascript, "roblox:service", "CorePackages")
pub fn service() -> Instance(CorePackages)
