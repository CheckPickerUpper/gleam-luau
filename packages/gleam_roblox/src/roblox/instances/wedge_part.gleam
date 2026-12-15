import roblox/types.{
  type BasePart, type ClassToken, type Instance, type PVInstance, type WedgePart,
}

/// Class token for narrowing values to `WedgePart`.
pub fn class() -> ClassToken(Instance(PVInstance(BasePart(WedgePart)))) {
  types.class_token("WedgePart")
}

/// Creates a new `WedgePart` instance.
@external(javascript, "roblox:new", "WedgePart")
pub fn new() -> Instance(PVInstance(BasePart(WedgePart)))
