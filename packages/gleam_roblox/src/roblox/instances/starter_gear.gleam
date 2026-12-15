import roblox/types.{type ClassToken, type Instance, type StarterGear}

/// Class token for narrowing values to `StarterGear`.
pub fn class() -> ClassToken(Instance(StarterGear)) {
  types.class_token("StarterGear")
}

/// Creates a new `StarterGear` instance.
@external(javascript, "roblox:new", "StarterGear")
pub fn new() -> Instance(StarterGear)

/// Reads the `Loaded` property of `StarterGear`.
@external(javascript, "roblox:get", "Loaded")
pub fn loaded(self: Instance(StarterGear)) -> Bool
