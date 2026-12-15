import roblox/types.{type ClassToken, type Instance, type StudioUserService}

/// Class token for narrowing values to `StudioUserService`.
pub fn class() -> ClassToken(Instance(StudioUserService)) {
  types.class_token("StudioUserService")
}

/// Returns the `StudioUserService` singleton service.
@external(javascript, "roblox:service", "StudioUserService")
pub fn service() -> Instance(StudioUserService)
