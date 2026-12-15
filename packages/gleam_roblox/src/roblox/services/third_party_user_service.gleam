import roblox/types.{type ClassToken, type Instance, type ThirdPartyUserService}

/// Class token for narrowing values to `ThirdPartyUserService`.
pub fn class() -> ClassToken(Instance(ThirdPartyUserService)) {
  types.class_token("ThirdPartyUserService")
}

/// Returns the `ThirdPartyUserService` singleton service.
@external(javascript, "roblox:service", "ThirdPartyUserService")
pub fn service() -> Instance(ThirdPartyUserService)
