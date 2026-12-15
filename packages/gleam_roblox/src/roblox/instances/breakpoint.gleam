import roblox/types.{type Breakpoint, type ClassToken, type Instance}

/// Class token for narrowing values to `Breakpoint`.
pub fn class() -> ClassToken(Instance(Breakpoint)) {
  types.class_token("Breakpoint")
}

/// Creates a new `Breakpoint` instance.
@external(javascript, "roblox:new", "Breakpoint")
pub fn new() -> Instance(Breakpoint)
