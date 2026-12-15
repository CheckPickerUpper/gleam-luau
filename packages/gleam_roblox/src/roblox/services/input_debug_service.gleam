import roblox/types.{type ClassToken, type InputDebugService, type Instance}

/// Class token for narrowing values to `InputDebugService`.
pub fn class() -> ClassToken(Instance(InputDebugService)) {
  types.class_token("InputDebugService")
}

/// Returns the `InputDebugService` singleton service.
@external(javascript, "roblox:service", "InputDebugService")
pub fn service() -> Instance(InputDebugService)
