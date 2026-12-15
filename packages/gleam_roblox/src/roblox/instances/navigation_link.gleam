import roblox/types.{type ClassToken, type Instance, type NavigationLink}

/// Class token for narrowing values to `NavigationLink`.
pub fn class() -> ClassToken(Instance(NavigationLink)) {
  types.class_token("NavigationLink")
}

/// Creates a new `NavigationLink` instance.
@external(javascript, "roblox:new", "NavigationLink")
pub fn new() -> Instance(NavigationLink)
