import roblox/types.{
  type BasePart, type ClassToken, type CornerWedgePart, type Instance,
  type PVInstance,
}

/// Class token for narrowing values to `CornerWedgePart`.
pub fn class() -> ClassToken(Instance(PVInstance(BasePart(CornerWedgePart)))) {
  types.class_token("CornerWedgePart")
}

/// Creates a new `CornerWedgePart` instance.
@external(javascript, "roblox:new", "CornerWedgePart")
pub fn new() -> Instance(PVInstance(BasePart(CornerWedgePart)))
