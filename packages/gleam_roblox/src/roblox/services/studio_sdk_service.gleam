import roblox/types.{type ClassToken, type Instance, type StudioSdkService}

/// Class token for narrowing values to `StudioSdkService`.
pub fn class() -> ClassToken(Instance(StudioSdkService)) {
  types.class_token("StudioSdkService")
}

/// Returns the `StudioSdkService` singleton service.
@external(javascript, "roblox:service", "StudioSdkService")
pub fn service() -> Instance(StudioSdkService)
