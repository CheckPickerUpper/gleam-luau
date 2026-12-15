import roblox/types.{type ClassToken, type Instance, type SlimService}

/// Class token for narrowing values to `SlimService`.
pub fn class() -> ClassToken(Instance(SlimService)) {
  types.class_token("SlimService")
}

/// Returns the `SlimService` singleton service.
@external(javascript, "roblox:service", "SlimService")
pub fn service() -> Instance(SlimService)
