import roblox/types.{
  type ClassToken, type Color3, type GuiBase3d, type Instance, type PVAdornment,
  type SelectionSphere,
}

/// Class token for narrowing values to `SelectionSphere`.
pub fn class() -> ClassToken(Instance(GuiBase3d(PVAdornment(SelectionSphere)))) {
  types.class_token("SelectionSphere")
}

/// Creates a new `SelectionSphere` instance.
@external(javascript, "roblox:new", "SelectionSphere")
pub fn new() -> Instance(GuiBase3d(PVAdornment(SelectionSphere)))

/// Reads the `SurfaceColor3` property of `SelectionSphere`.
@external(javascript, "roblox:get", "SurfaceColor3")
pub fn surface_color3(
  self: Instance(GuiBase3d(PVAdornment(SelectionSphere))),
) -> Color3

/// Sets the `SurfaceColor3` property of `SelectionSphere`.
@external(javascript, "roblox:set", "SurfaceColor3")
pub fn set_surface_color3(
  self: Instance(GuiBase3d(PVAdornment(SelectionSphere))),
  value value: Color3,
) -> Nil

/// Reads the `SurfaceTransparency` property of `SelectionSphere`.
@external(javascript, "roblox:get", "SurfaceTransparency")
pub fn surface_transparency(
  self: Instance(GuiBase3d(PVAdornment(SelectionSphere))),
) -> Float

/// Sets the `SurfaceTransparency` property of `SelectionSphere`.
@external(javascript, "roblox:set", "SurfaceTransparency")
pub fn set_surface_transparency(
  self: Instance(GuiBase3d(PVAdornment(SelectionSphere))),
  value value: Float,
) -> Nil
