import roblox/types.{type CallingService, type ClassToken, type Instance}

/// Class token for narrowing values to `CallingService`.
pub fn class() -> ClassToken(Instance(CallingService)) {
  types.class_token("CallingService")
}

/// Returns the `CallingService` singleton service.
@external(javascript, "roblox:service", "CallingService")
pub fn service() -> Instance(CallingService)
