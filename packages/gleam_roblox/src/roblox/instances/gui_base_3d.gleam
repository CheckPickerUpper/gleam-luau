import roblox/types.{
  type ClassToken, type Color3, type GuiBase3d, type Instance, type Unknown,
}

/// Class token for narrowing values to `GuiBase3d`.
pub fn class() -> ClassToken(Instance(GuiBase3d(Unknown))) {
  types.class_token("GuiBase3d")
}

/// Reads the `Color3` property of `GuiBase3d`.
@external(javascript, "roblox:get", "Color3")
pub fn color3(self: Instance(GuiBase3d(sub))) -> Color3

/// Sets the `Color3` property of `GuiBase3d`.
@external(javascript, "roblox:set", "Color3")
pub fn set_color3(self: Instance(GuiBase3d(sub)), value value: Color3) -> Nil

/// Reads the `Transparency` property of `GuiBase3d`.
@external(javascript, "roblox:get", "Transparency")
pub fn transparency(self: Instance(GuiBase3d(sub))) -> Float

/// Sets the `Transparency` property of `GuiBase3d`.
@external(javascript, "roblox:set", "Transparency")
pub fn set_transparency(
  self: Instance(GuiBase3d(sub)),
  value value: Float,
) -> Nil

/// Reads the `Visible` property of `GuiBase3d`.
@external(javascript, "roblox:get", "Visible")
pub fn visible(self: Instance(GuiBase3d(sub))) -> Bool

/// Sets the `Visible` property of `GuiBase3d`.
@external(javascript, "roblox:set", "Visible")
pub fn set_visible(self: Instance(GuiBase3d(sub)), value value: Bool) -> Nil
