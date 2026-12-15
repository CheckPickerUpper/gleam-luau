import roblox/types.{type ClassToken, type DeviceDisplayService, type Instance}

/// Class token for narrowing values to `DeviceDisplayService`.
pub fn class() -> ClassToken(Instance(DeviceDisplayService)) {
  types.class_token("DeviceDisplayService")
}

/// Returns the `DeviceDisplayService` singleton service.
@external(javascript, "roblox:service", "DeviceDisplayService")
pub fn service() -> Instance(DeviceDisplayService)
