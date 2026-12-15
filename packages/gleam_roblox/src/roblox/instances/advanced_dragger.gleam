import roblox/types.{type AdvancedDragger, type ClassToken, type Instance}

/// Class token for narrowing values to `AdvancedDragger`.
pub fn class() -> ClassToken(Instance(AdvancedDragger)) {
  types.class_token("AdvancedDragger")
}

/// Creates a new `AdvancedDragger` instance.
@external(javascript, "roblox:new", "AdvancedDragger")
pub fn new() -> Instance(AdvancedDragger)
