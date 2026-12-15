import roblox/types.{type Backpack, type ClassToken, type Instance}

/// Class token for narrowing values to `Backpack`.
pub fn class() -> ClassToken(Instance(Backpack)) {
  types.class_token("Backpack")
}

/// Creates a new `Backpack` instance.
@external(javascript, "roblox:new", "Backpack")
pub fn new() -> Instance(Backpack)
