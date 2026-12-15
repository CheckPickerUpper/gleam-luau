import roblox/types.{type ClassToken, type Instance, type KeyboardService}

/// Class token for narrowing values to `KeyboardService`.
pub fn class() -> ClassToken(Instance(KeyboardService)) {
  types.class_token("KeyboardService")
}

/// Returns the `KeyboardService` singleton service.
@external(javascript, "roblox:service", "KeyboardService")
pub fn service() -> Instance(KeyboardService)
