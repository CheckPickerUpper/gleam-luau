import roblox/types.{type ClassToken, type Instance, type IntentService}

/// Class token for narrowing values to `IntentService`.
pub fn class() -> ClassToken(Instance(IntentService)) {
  types.class_token("IntentService")
}

/// Returns the `IntentService` singleton service.
@external(javascript, "roblox:service", "IntentService")
pub fn service() -> Instance(IntentService)
