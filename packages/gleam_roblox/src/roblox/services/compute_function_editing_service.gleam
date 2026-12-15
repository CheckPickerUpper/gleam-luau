import roblox/types.{
  type ClassToken, type ComputeFunctionEditingService, type Instance,
}

/// Class token for narrowing values to `ComputeFunctionEditingService`.
pub fn class() -> ClassToken(Instance(ComputeFunctionEditingService)) {
  types.class_token("ComputeFunctionEditingService")
}

/// Returns the `ComputeFunctionEditingService` singleton service.
@external(javascript, "roblox:service", "ComputeFunctionEditingService")
pub fn service() -> Instance(ComputeFunctionEditingService)
