import roblox/types.{type ClassToken, type Instance, type WindowProtocolService}

/// Class token for narrowing values to `WindowProtocolService`.
pub fn class() -> ClassToken(Instance(WindowProtocolService)) {
  types.class_token("WindowProtocolService")
}

/// Returns the `WindowProtocolService` singleton service.
@external(javascript, "roblox:service", "WindowProtocolService")
pub fn service() -> Instance(WindowProtocolService)
