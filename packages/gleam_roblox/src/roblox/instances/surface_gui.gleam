import roblox/enums/surface_gui_sizing_mode
import roblox/types.{
  type ClassToken, type GuiBase2d, type Instance, type LayerCollector,
  type SurfaceGui, type SurfaceGuiBase, type Vector2,
}

/// Class token for narrowing values to `SurfaceGui`.
pub fn class() -> ClassToken(
  Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
) {
  types.class_token("SurfaceGui")
}

/// Creates a new `SurfaceGui` instance.
@external(javascript, "roblox:new", "SurfaceGui")
pub fn new() -> Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui))))

/// Reads the `AlwaysOnTop` property of `SurfaceGui`.
@external(javascript, "roblox:get", "AlwaysOnTop")
pub fn always_on_top(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
) -> Bool

/// Sets the `AlwaysOnTop` property of `SurfaceGui`.
@external(javascript, "roblox:set", "AlwaysOnTop")
pub fn set_always_on_top(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
  value value: Bool,
) -> Nil

/// Reads the `Brightness` property of `SurfaceGui`.
@external(javascript, "roblox:get", "Brightness")
pub fn brightness(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
) -> Float

/// Sets the `Brightness` property of `SurfaceGui`.
@external(javascript, "roblox:set", "Brightness")
pub fn set_brightness(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
  value value: Float,
) -> Nil

/// Reads the `CanvasSize` property of `SurfaceGui`.
@external(javascript, "roblox:get", "CanvasSize")
pub fn canvas_size(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
) -> Vector2

/// Sets the `CanvasSize` property of `SurfaceGui`.
@external(javascript, "roblox:set", "CanvasSize")
pub fn set_canvas_size(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
  value value: Vector2,
) -> Nil

/// Reads the `ClipsDescendants` property of `SurfaceGui`.
@external(javascript, "roblox:get", "ClipsDescendants")
pub fn clips_descendants(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
) -> Bool

/// Sets the `ClipsDescendants` property of `SurfaceGui`.
@external(javascript, "roblox:set", "ClipsDescendants")
pub fn set_clips_descendants(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
  value value: Bool,
) -> Nil

/// Reads the `LightInfluence` property of `SurfaceGui`.
@external(javascript, "roblox:get", "LightInfluence")
pub fn light_influence(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
) -> Float

/// Sets the `LightInfluence` property of `SurfaceGui`.
@external(javascript, "roblox:set", "LightInfluence")
pub fn set_light_influence(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
  value value: Float,
) -> Nil

/// Reads the `MaxDistance` property of `SurfaceGui`.
@external(javascript, "roblox:get", "MaxDistance")
pub fn max_distance(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
) -> Float

/// Sets the `MaxDistance` property of `SurfaceGui`.
@external(javascript, "roblox:set", "MaxDistance")
pub fn set_max_distance(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
  value value: Float,
) -> Nil

/// Reads the `PixelsPerStud` property of `SurfaceGui`.
@external(javascript, "roblox:get", "PixelsPerStud")
pub fn pixels_per_stud(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
) -> Float

/// Sets the `PixelsPerStud` property of `SurfaceGui`.
@external(javascript, "roblox:set", "PixelsPerStud")
pub fn set_pixels_per_stud(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
  value value: Float,
) -> Nil

/// Reads the `SizingMode` property of `SurfaceGui`.
@external(javascript, "roblox:get", "SizingMode")
pub fn sizing_mode(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
) -> surface_gui_sizing_mode.SurfaceGuiSizingMode

/// Sets the `SizingMode` property of `SurfaceGui`.
@external(javascript, "roblox:set", "SizingMode")
pub fn set_sizing_mode(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
  value value: surface_gui_sizing_mode.SurfaceGuiSizingMode,
) -> Nil

/// Reads the `ToolPunchThroughDistance` property of `SurfaceGui`.
@external(javascript, "roblox:get", "ToolPunchThroughDistance")
pub fn tool_punch_through_distance(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
) -> Float

/// Sets the `ToolPunchThroughDistance` property of `SurfaceGui`.
@external(javascript, "roblox:set", "ToolPunchThroughDistance")
pub fn set_tool_punch_through_distance(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
  value value: Float,
) -> Nil

/// Reads the `ZOffset` property of `SurfaceGui`.
@external(javascript, "roblox:get", "ZOffset")
pub fn z_offset(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
) -> Float

/// Sets the `ZOffset` property of `SurfaceGui`.
@external(javascript, "roblox:set", "ZOffset")
pub fn set_z_offset(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(SurfaceGui)))),
  value value: Float,
) -> Nil
