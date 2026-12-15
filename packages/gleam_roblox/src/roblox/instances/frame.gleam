import roblox/enums/frame_style
import roblox/types.{
  type ClassToken, type Frame, type GuiBase2d, type GuiObject, type Instance,
}

/// Class token for narrowing values to `Frame`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(Frame)))) {
  types.class_token("Frame")
}

/// Creates a new `Frame` instance.
@external(javascript, "roblox:new", "Frame")
pub fn new() -> Instance(GuiBase2d(GuiObject(Frame)))

/// Reads the `Style` property of `Frame`.
@external(javascript, "roblox:get", "Style")
pub fn style(
  self: Instance(GuiBase2d(GuiObject(Frame))),
) -> frame_style.FrameStyle

/// Sets the `Style` property of `Frame`.
@external(javascript, "roblox:set", "Style")
pub fn set_style(
  self: Instance(GuiBase2d(GuiObject(Frame))),
  value value: frame_style.FrameStyle,
) -> Nil
