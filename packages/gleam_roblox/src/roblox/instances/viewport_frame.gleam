import gleam/option.{type Option}
import roblox/types.{
  type Camera, type ClassToken, type Color3, type GuiBase2d, type GuiObject,
  type Instance, type PVInstance, type Unknown, type Vector3, type ViewportFrame,
}

/// Class token for narrowing values to `ViewportFrame`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(ViewportFrame)))) {
  types.class_token("ViewportFrame")
}

/// Creates a new `ViewportFrame` instance.
@external(javascript, "roblox:new", "ViewportFrame")
pub fn new() -> Instance(GuiBase2d(GuiObject(ViewportFrame)))

/// Reads the `Ambient` property of `ViewportFrame`.
@external(javascript, "roblox:get", "Ambient")
pub fn ambient(self: Instance(GuiBase2d(GuiObject(ViewportFrame)))) -> Color3

/// Sets the `Ambient` property of `ViewportFrame`.
@external(javascript, "roblox:set", "Ambient")
pub fn set_ambient(
  self: Instance(GuiBase2d(GuiObject(ViewportFrame))),
  value value: Color3,
) -> Nil

/// Reads the `CurrentCamera` property of `ViewportFrame`.
@external(javascript, "roblox:get_option", "CurrentCamera")
pub fn current_camera(
  self: Instance(GuiBase2d(GuiObject(ViewportFrame))),
) -> Option(Instance(PVInstance(Camera(Unknown))))

/// Sets the `CurrentCamera` property of `ViewportFrame`.
@external(javascript, "roblox:set_option", "CurrentCamera")
pub fn set_current_camera(
  self: Instance(GuiBase2d(GuiObject(ViewportFrame))),
  value value: Option(Instance(PVInstance(Camera(sub_1)))),
) -> Nil

/// Reads the `ImageColor3` property of `ViewportFrame`.
@external(javascript, "roblox:get", "ImageColor3")
pub fn image_color3(
  self: Instance(GuiBase2d(GuiObject(ViewportFrame))),
) -> Color3

/// Sets the `ImageColor3` property of `ViewportFrame`.
@external(javascript, "roblox:set", "ImageColor3")
pub fn set_image_color3(
  self: Instance(GuiBase2d(GuiObject(ViewportFrame))),
  value value: Color3,
) -> Nil

/// Reads the `ImageTransparency` property of `ViewportFrame`.
@external(javascript, "roblox:get", "ImageTransparency")
pub fn image_transparency(
  self: Instance(GuiBase2d(GuiObject(ViewportFrame))),
) -> Float

/// Sets the `ImageTransparency` property of `ViewportFrame`.
@external(javascript, "roblox:set", "ImageTransparency")
pub fn set_image_transparency(
  self: Instance(GuiBase2d(GuiObject(ViewportFrame))),
  value value: Float,
) -> Nil

/// Reads the `LightColor` property of `ViewportFrame`.
@external(javascript, "roblox:get", "LightColor")
pub fn light_color(
  self: Instance(GuiBase2d(GuiObject(ViewportFrame))),
) -> Color3

/// Sets the `LightColor` property of `ViewportFrame`.
@external(javascript, "roblox:set", "LightColor")
pub fn set_light_color(
  self: Instance(GuiBase2d(GuiObject(ViewportFrame))),
  value value: Color3,
) -> Nil

/// Reads the `LightDirection` property of `ViewportFrame`.
@external(javascript, "roblox:get", "LightDirection")
pub fn light_direction(
  self: Instance(GuiBase2d(GuiObject(ViewportFrame))),
) -> Vector3

/// Sets the `LightDirection` property of `ViewportFrame`.
@external(javascript, "roblox:set", "LightDirection")
pub fn set_light_direction(
  self: Instance(GuiBase2d(GuiObject(ViewportFrame))),
  value value: Vector3,
) -> Nil
