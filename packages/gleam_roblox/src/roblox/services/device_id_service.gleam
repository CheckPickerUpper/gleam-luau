import roblox/types.{type ClassToken, type DeviceIdService, type Instance}

/// Class token for narrowing values to `DeviceIdService`.
pub fn class() -> ClassToken(Instance(DeviceIdService)) {
  types.class_token("DeviceIdService")
}

/// Returns the `DeviceIdService` singleton service.
@external(javascript, "roblox:service", "DeviceIdService")
pub fn service() -> Instance(DeviceIdService)
