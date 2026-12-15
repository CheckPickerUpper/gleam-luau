import roblox/types.{type ClassToken, type Instance, type StylingService}

/// Class token for narrowing values to `StylingService`.
pub fn class() -> ClassToken(Instance(StylingService)) {
  types.class_token("StylingService")
}

/// Returns the `StylingService` singleton service.
@external(javascript, "roblox:service", "StylingService")
pub fn service() -> Instance(StylingService)
