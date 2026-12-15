import roblox/types.{type ClassToken, type Instance, type LodDataService}

/// Class token for narrowing values to `LodDataService`.
pub fn class() -> ClassToken(Instance(LodDataService)) {
  types.class_token("LodDataService")
}

/// Returns the `LodDataService` singleton service.
@external(javascript, "roblox:service", "LodDataService")
pub fn service() -> Instance(LodDataService)
