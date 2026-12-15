import roblox/types.{type ClassToken, type GuidRegistryService, type Instance}

/// Class token for narrowing values to `GuidRegistryService`.
pub fn class() -> ClassToken(Instance(GuidRegistryService)) {
  types.class_token("GuidRegistryService")
}

/// Returns the `GuidRegistryService` singleton service.
@external(javascript, "roblox:service", "GuidRegistryService")
pub fn service() -> Instance(GuidRegistryService)
