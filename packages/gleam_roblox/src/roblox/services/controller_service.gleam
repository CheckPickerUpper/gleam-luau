import roblox/types.{type ClassToken, type ControllerService, type Instance}

/// Class token for narrowing values to `ControllerService`.
pub fn class() -> ClassToken(Instance(ControllerService)) {
  types.class_token("ControllerService")
}

/// Returns the `ControllerService` singleton service.
@external(javascript, "roblox:service", "ControllerService")
pub fn service() -> Instance(ControllerService)
