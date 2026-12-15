import roblox/types.{type ClassToken, type Instance, type NavigationService}

/// Class token for narrowing values to `NavigationService`.
pub fn class() -> ClassToken(Instance(NavigationService)) {
  types.class_token("NavigationService")
}

/// Returns the `NavigationService` singleton service.
@external(javascript, "roblox:service", "NavigationService")
pub fn service() -> Instance(NavigationService)
