import roblox/types.{type ClassToken, type Instance, type RbxAnalyticsService}

/// Class token for narrowing values to `RbxAnalyticsService`.
pub fn class() -> ClassToken(Instance(RbxAnalyticsService)) {
  types.class_token("RbxAnalyticsService")
}

/// Returns the `RbxAnalyticsService` singleton service.
@external(javascript, "roblox:service", "RbxAnalyticsService")
pub fn service() -> Instance(RbxAnalyticsService)
