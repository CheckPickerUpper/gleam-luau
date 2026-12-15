import roblox/types.{
  type CanvasGroup, type ClassToken, type Color3, type GuiBase2d, type GuiObject,
  type Instance,
}

/// Class token for narrowing values to `CanvasGroup`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(CanvasGroup)))) {
  types.class_token("CanvasGroup")
}

/// Creates a new `CanvasGroup` instance.
@external(javascript, "roblox:new", "CanvasGroup")
pub fn new() -> Instance(GuiBase2d(GuiObject(CanvasGroup)))

/// Reads the `GroupColor3` property of `CanvasGroup`.
@external(javascript, "roblox:get", "GroupColor3")
pub fn group_color3(self: Instance(GuiBase2d(GuiObject(CanvasGroup)))) -> Color3

/// Sets the `GroupColor3` property of `CanvasGroup`.
@external(javascript, "roblox:set", "GroupColor3")
pub fn set_group_color3(
  self: Instance(GuiBase2d(GuiObject(CanvasGroup))),
  value value: Color3,
) -> Nil

/// Reads the `GroupTransparency` property of `CanvasGroup`.
@external(javascript, "roblox:get", "GroupTransparency")
pub fn group_transparency(
  self: Instance(GuiBase2d(GuiObject(CanvasGroup))),
) -> Float

/// Sets the `GroupTransparency` property of `CanvasGroup`.
@external(javascript, "roblox:set", "GroupTransparency")
pub fn set_group_transparency(
  self: Instance(GuiBase2d(GuiObject(CanvasGroup))),
  value value: Float,
) -> Nil
