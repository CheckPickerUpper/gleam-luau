import roblox/types.{type ClassToken, type ComputeFunctionService, type Instance}

/// Class token for narrowing values to `ComputeFunctionService`.
pub fn class() -> ClassToken(Instance(ComputeFunctionService)) {
  types.class_token("ComputeFunctionService")
}

/// Returns the `ComputeFunctionService` singleton service.
@external(javascript, "roblox:service", "ComputeFunctionService")
pub fn service() -> Instance(ComputeFunctionService)
