import roblox/types.{
  type ClassToken, type GuiBase2d, type GuiObject, type Instance,
  type RelativeGui,
}

/// Class token for narrowing values to `RelativeGui`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(RelativeGui)))) {
  types.class_token("RelativeGui")
}

/// Creates a new `RelativeGui` instance.
@external(javascript, "roblox:new", "RelativeGui")
pub fn new() -> Instance(GuiBase2d(GuiObject(RelativeGui)))
