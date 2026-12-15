import roblox/types.{type ClassToken, type Configuration, type Instance}

/// Class token for narrowing values to `Configuration`.
pub fn class() -> ClassToken(Instance(Configuration)) {
  types.class_token("Configuration")
}

/// Creates a new `Configuration` instance.
@external(javascript, "roblox:new", "Configuration")
pub fn new() -> Instance(Configuration)
