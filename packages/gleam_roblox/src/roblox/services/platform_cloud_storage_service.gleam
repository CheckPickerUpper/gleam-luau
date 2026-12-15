import roblox/types.{
  type ClassToken, type Instance, type PlatformCloudStorageService,
}

/// Class token for narrowing values to `PlatformCloudStorageService`.
pub fn class() -> ClassToken(Instance(PlatformCloudStorageService)) {
  types.class_token("PlatformCloudStorageService")
}

/// Returns the `PlatformCloudStorageService` singleton service.
@external(javascript, "roblox:service", "PlatformCloudStorageService")
pub fn service() -> Instance(PlatformCloudStorageService)
