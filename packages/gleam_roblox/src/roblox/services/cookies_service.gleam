import roblox/types.{type ClassToken, type CookiesService, type Instance}

/// Class token for narrowing values to `CookiesService`.
pub fn class() -> ClassToken(Instance(CookiesService)) {
  types.class_token("CookiesService")
}

/// Returns the `CookiesService` singleton service.
@external(javascript, "roblox:service", "CookiesService")
pub fn service() -> Instance(CookiesService)
