import roblox/types.{type ClassToken, type Instance, type NavigationGenerator}

/// Class token for narrowing values to `NavigationGenerator`.
pub fn class() -> ClassToken(Instance(NavigationGenerator)) {
  types.class_token("NavigationGenerator")
}

/// Creates a new `NavigationGenerator` instance.
@external(javascript, "roblox:new", "NavigationGenerator")
pub fn new() -> Instance(NavigationGenerator)
