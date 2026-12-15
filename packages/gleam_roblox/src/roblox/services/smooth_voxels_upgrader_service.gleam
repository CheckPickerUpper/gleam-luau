import roblox/types.{
  type ClassToken, type Instance, type SmoothVoxelsUpgraderService,
}

/// Class token for narrowing values to `SmoothVoxelsUpgraderService`.
pub fn class() -> ClassToken(Instance(SmoothVoxelsUpgraderService)) {
  types.class_token("SmoothVoxelsUpgraderService")
}

/// Returns the `SmoothVoxelsUpgraderService` singleton service.
@external(javascript, "roblox:service", "SmoothVoxelsUpgraderService")
pub fn service() -> Instance(SmoothVoxelsUpgraderService)
