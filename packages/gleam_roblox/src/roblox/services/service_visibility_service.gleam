import roblox/types.{
  type ClassToken, type Instance, type ServiceVisibilityService,
}

/// Class token for narrowing values to `ServiceVisibilityService`.
pub fn class() -> ClassToken(Instance(ServiceVisibilityService)) {
  types.class_token("ServiceVisibilityService")
}

/// Returns the `ServiceVisibilityService` singleton service.
@external(javascript, "roblox:service", "ServiceVisibilityService")
pub fn service() -> Instance(ServiceVisibilityService)
