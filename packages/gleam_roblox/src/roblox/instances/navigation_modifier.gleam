import roblox/types.{type ClassToken, type Instance, type NavigationModifier}

/// Class token for narrowing values to `NavigationModifier`.
pub fn class() -> ClassToken(Instance(NavigationModifier)) {
  types.class_token("NavigationModifier")
}

/// Creates a new `NavigationModifier` instance.
@external(javascript, "roblox:new", "NavigationModifier")
pub fn new() -> Instance(NavigationModifier)
