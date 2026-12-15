import roblox/types.{type ClassToken, type Instance, type SafetyService}

/// Class token for narrowing values to `SafetyService`.
pub fn class() -> ClassToken(Instance(SafetyService)) {
  types.class_token("SafetyService")
}

/// Returns the `SafetyService` singleton service.
@external(javascript, "roblox:service", "SafetyService")
pub fn service() -> Instance(SafetyService)
