import roblox/enums/resampler_mode
import roblox/enums/scale_type
import roblox/types.{
  type ClassToken, type Color3, type Content, type ContentId, type GuiBase2d,
  type GuiObject, type ImageLabel, type Instance, type Rect, type UDim2,
  type Vector2,
}

/// Class token for narrowing values to `ImageLabel`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(ImageLabel)))) {
  types.class_token("ImageLabel")
}

/// Creates a new `ImageLabel` instance.
@external(javascript, "roblox:new", "ImageLabel")
pub fn new() -> Instance(GuiBase2d(GuiObject(ImageLabel)))

/// Reads the `Image` property of `ImageLabel`.
@external(javascript, "roblox:get", "Image")
pub fn image(self: Instance(GuiBase2d(GuiObject(ImageLabel)))) -> ContentId

/// Sets the `Image` property of `ImageLabel`.
@external(javascript, "roblox:set", "Image")
pub fn set_image(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
  value value: ContentId,
) -> Nil

/// Reads the `ImageColor3` property of `ImageLabel`.
@external(javascript, "roblox:get", "ImageColor3")
pub fn image_color3(self: Instance(GuiBase2d(GuiObject(ImageLabel)))) -> Color3

/// Sets the `ImageColor3` property of `ImageLabel`.
@external(javascript, "roblox:set", "ImageColor3")
pub fn set_image_color3(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
  value value: Color3,
) -> Nil

/// Reads the `ImageContent` property of `ImageLabel`.
@external(javascript, "roblox:get", "ImageContent")
pub fn image_content(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
) -> Content

/// Sets the `ImageContent` property of `ImageLabel`.
@external(javascript, "roblox:set", "ImageContent")
pub fn set_image_content(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
  value value: Content,
) -> Nil

/// Reads the `ImageRectOffset` property of `ImageLabel`.
@external(javascript, "roblox:get", "ImageRectOffset")
pub fn image_rect_offset(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
) -> Vector2

/// Sets the `ImageRectOffset` property of `ImageLabel`.
@external(javascript, "roblox:set", "ImageRectOffset")
pub fn set_image_rect_offset(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
  value value: Vector2,
) -> Nil

/// Reads the `ImageRectSize` property of `ImageLabel`.
@external(javascript, "roblox:get", "ImageRectSize")
pub fn image_rect_size(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
) -> Vector2

/// Sets the `ImageRectSize` property of `ImageLabel`.
@external(javascript, "roblox:set", "ImageRectSize")
pub fn set_image_rect_size(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
  value value: Vector2,
) -> Nil

/// Reads the `ImageTransparency` property of `ImageLabel`.
@external(javascript, "roblox:get", "ImageTransparency")
pub fn image_transparency(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
) -> Float

/// Sets the `ImageTransparency` property of `ImageLabel`.
@external(javascript, "roblox:set", "ImageTransparency")
pub fn set_image_transparency(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
  value value: Float,
) -> Nil

/// Reads the `IsLoaded` property of `ImageLabel`.
@external(javascript, "roblox:get", "IsLoaded")
pub fn is_loaded(self: Instance(GuiBase2d(GuiObject(ImageLabel)))) -> Bool

/// Reads the `ResampleMode` property of `ImageLabel`.
@external(javascript, "roblox:get", "ResampleMode")
pub fn resample_mode(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
) -> resampler_mode.ResamplerMode

/// Sets the `ResampleMode` property of `ImageLabel`.
@external(javascript, "roblox:set", "ResampleMode")
pub fn set_resample_mode(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
  value value: resampler_mode.ResamplerMode,
) -> Nil

/// Reads the `ScaleType` property of `ImageLabel`.
@external(javascript, "roblox:get", "ScaleType")
pub fn scale_type(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
) -> scale_type.ScaleType

/// Sets the `ScaleType` property of `ImageLabel`.
@external(javascript, "roblox:set", "ScaleType")
pub fn set_scale_type(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
  value value: scale_type.ScaleType,
) -> Nil

/// Reads the `SliceCenter` property of `ImageLabel`.
@external(javascript, "roblox:get", "SliceCenter")
pub fn slice_center(self: Instance(GuiBase2d(GuiObject(ImageLabel)))) -> Rect

/// Sets the `SliceCenter` property of `ImageLabel`.
@external(javascript, "roblox:set", "SliceCenter")
pub fn set_slice_center(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
  value value: Rect,
) -> Nil

/// Reads the `SliceScale` property of `ImageLabel`.
@external(javascript, "roblox:get", "SliceScale")
pub fn slice_scale(self: Instance(GuiBase2d(GuiObject(ImageLabel)))) -> Float

/// Sets the `SliceScale` property of `ImageLabel`.
@external(javascript, "roblox:set", "SliceScale")
pub fn set_slice_scale(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
  value value: Float,
) -> Nil

/// Reads the `TileSize` property of `ImageLabel`.
@external(javascript, "roblox:get", "TileSize")
pub fn tile_size(self: Instance(GuiBase2d(GuiObject(ImageLabel)))) -> UDim2

/// Sets the `TileSize` property of `ImageLabel`.
@external(javascript, "roblox:set", "TileSize")
pub fn set_tile_size(
  self: Instance(GuiBase2d(GuiObject(ImageLabel))),
  value value: UDim2,
) -> Nil
