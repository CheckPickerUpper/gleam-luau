import roblox/types.{
  type ClassToken, type Color3, type GuiBase3d, type Instance,
  type InstanceAdornment, type SelectionBox,
}

/// Class token for narrowing values to `SelectionBox`.
pub fn class() -> ClassToken(
  Instance(GuiBase3d(InstanceAdornment(SelectionBox))),
) {
  types.class_token("SelectionBox")
}

/// Creates a new `SelectionBox` instance.
@external(javascript, "roblox:new", "SelectionBox")
pub fn new() -> Instance(GuiBase3d(InstanceAdornment(SelectionBox)))

/// Reads the `LineThickness` property of `SelectionBox`.
@external(javascript, "roblox:get", "LineThickness")
pub fn line_thickness(
  self: Instance(GuiBase3d(InstanceAdornment(SelectionBox))),
) -> Float

/// Sets the `LineThickness` property of `SelectionBox`.
@external(javascript, "roblox:set", "LineThickness")
pub fn set_line_thickness(
  self: Instance(GuiBase3d(InstanceAdornment(SelectionBox))),
  value value: Float,
) -> Nil

/// Reads the `SurfaceColor3` property of `SelectionBox`.
@external(javascript, "roblox:get", "SurfaceColor3")
pub fn surface_color3(
  self: Instance(GuiBase3d(InstanceAdornment(SelectionBox))),
) -> Color3

/// Sets the `SurfaceColor3` property of `SelectionBox`.
@external(javascript, "roblox:set", "SurfaceColor3")
pub fn set_surface_color3(
  self: Instance(GuiBase3d(InstanceAdornment(SelectionBox))),
  value value: Color3,
) -> Nil

/// Reads the `SurfaceTransparency` property of `SelectionBox`.
@external(javascript, "roblox:get", "SurfaceTransparency")
pub fn surface_transparency(
  self: Instance(GuiBase3d(InstanceAdornment(SelectionBox))),
) -> Float

/// Sets the `SurfaceTransparency` property of `SelectionBox`.
@external(javascript, "roblox:set", "SurfaceTransparency")
pub fn set_surface_transparency(
  self: Instance(GuiBase3d(InstanceAdornment(SelectionBox))),
  value value: Float,
) -> Nil
