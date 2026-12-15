import roblox/enums/style
import roblox/types.{
  type BasePart, type ClassToken, type Instance, type PVInstance, type TrussPart,
}

/// Class token for narrowing values to `TrussPart`.
pub fn class() -> ClassToken(Instance(PVInstance(BasePart(TrussPart)))) {
  types.class_token("TrussPart")
}

/// Creates a new `TrussPart` instance.
@external(javascript, "roblox:new", "TrussPart")
pub fn new() -> Instance(PVInstance(BasePart(TrussPart)))

/// Reads the `Style` property of `TrussPart`.
@external(javascript, "roblox:get", "Style")
pub fn style(self: Instance(PVInstance(BasePart(TrussPart)))) -> style.Style

/// Sets the `Style` property of `TrussPart`.
@external(javascript, "roblox:set", "Style")
pub fn set_style(
  self: Instance(PVInstance(BasePart(TrussPart))),
  value value: style.Style,
) -> Nil
