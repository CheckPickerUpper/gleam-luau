import roblox/types.{type CalloutService, type ClassToken, type Instance}

/// Class token for narrowing values to `CalloutService`.
pub fn class() -> ClassToken(Instance(CalloutService)) {
  types.class_token("CalloutService")
}

/// Returns the `CalloutService` singleton service.
@external(javascript, "roblox:service", "CalloutService")
pub fn service() -> Instance(CalloutService)
