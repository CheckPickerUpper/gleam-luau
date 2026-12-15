import roblox/types.{
  type ClassToken, type Instance, type VisibilityCheckDispatcher,
}

/// Class token for narrowing values to `VisibilityCheckDispatcher`.
pub fn class() -> ClassToken(Instance(VisibilityCheckDispatcher)) {
  types.class_token("VisibilityCheckDispatcher")
}

/// Returns the `VisibilityCheckDispatcher` singleton service.
@external(javascript, "roblox:service", "VisibilityCheckDispatcher")
pub fn service() -> Instance(VisibilityCheckDispatcher)
