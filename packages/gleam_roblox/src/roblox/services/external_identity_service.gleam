import roblox/types.{
  type ClassToken, type ExternalIdentityService, type Instance,
}

/// Class token for narrowing values to `ExternalIdentityService`.
pub fn class() -> ClassToken(Instance(ExternalIdentityService)) {
  types.class_token("ExternalIdentityService")
}

/// Returns the `ExternalIdentityService` singleton service.
@external(javascript, "roblox:service", "ExternalIdentityService")
pub fn service() -> Instance(ExternalIdentityService)
