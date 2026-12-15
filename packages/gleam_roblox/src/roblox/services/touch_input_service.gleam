import roblox/types.{type ClassToken, type Instance, type TouchInputService}

/// Class token for narrowing values to `TouchInputService`.
pub fn class() -> ClassToken(Instance(TouchInputService)) {
  types.class_token("TouchInputService")
}

/// Returns the `TouchInputService` singleton service.
@external(javascript, "roblox:service", "TouchInputService")
pub fn service() -> Instance(TouchInputService)
