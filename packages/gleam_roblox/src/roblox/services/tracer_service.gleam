import roblox/types.{type ClassToken, type Instance, type TracerService}

/// Class token for narrowing values to `TracerService`.
pub fn class() -> ClassToken(Instance(TracerService)) {
  types.class_token("TracerService")
}

/// Returns the `TracerService` singleton service.
@external(javascript, "roblox:service", "TracerService")
pub fn service() -> Instance(TracerService)
