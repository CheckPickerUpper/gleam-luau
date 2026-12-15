import roblox/types.{type ClassToken, type Instance, type MouseService}

/// Class token for narrowing values to `MouseService`.
pub fn class() -> ClassToken(Instance(MouseService)) {
  types.class_token("MouseService")
}

/// Returns the `MouseService` singleton service.
@external(javascript, "roblox:service", "MouseService")
pub fn service() -> Instance(MouseService)
