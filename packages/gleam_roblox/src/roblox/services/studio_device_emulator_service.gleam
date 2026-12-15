import roblox/types.{
  type ClassToken, type Instance, type StudioDeviceEmulatorService,
}

/// Class token for narrowing values to `StudioDeviceEmulatorService`.
pub fn class() -> ClassToken(Instance(StudioDeviceEmulatorService)) {
  types.class_token("StudioDeviceEmulatorService")
}

/// Returns the `StudioDeviceEmulatorService` singleton service.
@external(javascript, "roblox:service", "StudioDeviceEmulatorService")
pub fn service() -> Instance(StudioDeviceEmulatorService)
