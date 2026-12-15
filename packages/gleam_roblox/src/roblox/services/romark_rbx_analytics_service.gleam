import roblox/types.{
  type ClassToken, type Instance, type RomarkRbxAnalyticsService,
}

/// Class token for narrowing values to `RomarkRbxAnalyticsService`.
pub fn class() -> ClassToken(Instance(RomarkRbxAnalyticsService)) {
  types.class_token("RomarkRbxAnalyticsService")
}

/// Returns the `RomarkRbxAnalyticsService` singleton service.
@external(javascript, "roblox:service", "RomarkRbxAnalyticsService")
pub fn service() -> Instance(RomarkRbxAnalyticsService)
