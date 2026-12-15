import roblox/enums/resampler_mode
import roblox/enums/scale_type
import roblox/types.{
  type ClassToken, type Color3, type Content, type ContentId, type GuiBase2d,
  type GuiButton, type GuiObject, type ImageButton, type Instance, type Rect,
  type UDim2, type Vector2,
}

/// Class token for narrowing values to `ImageButton`.
pub fn class() -> ClassToken(
  Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) {
  types.class_token("ImageButton")
}

/// Creates a new `ImageButton` instance.
@external(javascript, "roblox:new", "ImageButton")
pub fn new() -> Instance(GuiBase2d(GuiObject(GuiButton(ImageButton))))

/// Reads the `HoverImage` property of `ImageButton`.
@external(javascript, "roblox:get", "HoverImage")
pub fn hover_image(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> ContentId

/// Sets the `HoverImage` property of `ImageButton`.
@external(javascript, "roblox:set", "HoverImage")
pub fn set_hover_image(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: ContentId,
) -> Nil

/// Reads the `HoverImageContent` property of `ImageButton`.
@external(javascript, "roblox:get", "HoverImageContent")
pub fn hover_image_content(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> Content

/// Sets the `HoverImageContent` property of `ImageButton`.
@external(javascript, "roblox:set", "HoverImageContent")
pub fn set_hover_image_content(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: Content,
) -> Nil

/// Reads the `Image` property of `ImageButton`.
@external(javascript, "roblox:get", "Image")
pub fn image(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> ContentId

/// Sets the `Image` property of `ImageButton`.
@external(javascript, "roblox:set", "Image")
pub fn set_image(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: ContentId,
) -> Nil

/// Reads the `ImageColor3` property of `ImageButton`.
@external(javascript, "roblox:get", "ImageColor3")
pub fn image_color3(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> Color3

/// Sets the `ImageColor3` property of `ImageButton`.
@external(javascript, "roblox:set", "ImageColor3")
pub fn set_image_color3(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: Color3,
) -> Nil

/// Reads the `ImageContent` property of `ImageButton`.
@external(javascript, "roblox:get", "ImageContent")
pub fn image_content(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> Content

/// Sets the `ImageContent` property of `ImageButton`.
@external(javascript, "roblox:set", "ImageContent")
pub fn set_image_content(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: Content,
) -> Nil

/// Reads the `ImageRectOffset` property of `ImageButton`.
@external(javascript, "roblox:get", "ImageRectOffset")
pub fn image_rect_offset(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> Vector2

/// Sets the `ImageRectOffset` property of `ImageButton`.
@external(javascript, "roblox:set", "ImageRectOffset")
pub fn set_image_rect_offset(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: Vector2,
) -> Nil

/// Reads the `ImageRectSize` property of `ImageButton`.
@external(javascript, "roblox:get", "ImageRectSize")
pub fn image_rect_size(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> Vector2

/// Sets the `ImageRectSize` property of `ImageButton`.
@external(javascript, "roblox:set", "ImageRectSize")
pub fn set_image_rect_size(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: Vector2,
) -> Nil

/// Reads the `ImageTransparency` property of `ImageButton`.
@external(javascript, "roblox:get", "ImageTransparency")
pub fn image_transparency(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> Float

/// Sets the `ImageTransparency` property of `ImageButton`.
@external(javascript, "roblox:set", "ImageTransparency")
pub fn set_image_transparency(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: Float,
) -> Nil

/// Reads the `IsLoaded` property of `ImageButton`.
@external(javascript, "roblox:get", "IsLoaded")
pub fn is_loaded(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> Bool

/// Reads the `PressedImage` property of `ImageButton`.
@external(javascript, "roblox:get", "PressedImage")
pub fn pressed_image(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> ContentId

/// Sets the `PressedImage` property of `ImageButton`.
@external(javascript, "roblox:set", "PressedImage")
pub fn set_pressed_image(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: ContentId,
) -> Nil

/// Reads the `PressedImageContent` property of `ImageButton`.
@external(javascript, "roblox:get", "PressedImageContent")
pub fn pressed_image_content(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> Content

/// Sets the `PressedImageContent` property of `ImageButton`.
@external(javascript, "roblox:set", "PressedImageContent")
pub fn set_pressed_image_content(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: Content,
) -> Nil

/// Reads the `ResampleMode` property of `ImageButton`.
@external(javascript, "roblox:get", "ResampleMode")
pub fn resample_mode(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> resampler_mode.ResamplerMode

/// Sets the `ResampleMode` property of `ImageButton`.
@external(javascript, "roblox:set", "ResampleMode")
pub fn set_resample_mode(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: resampler_mode.ResamplerMode,
) -> Nil

/// Reads the `ScaleType` property of `ImageButton`.
@external(javascript, "roblox:get", "ScaleType")
pub fn scale_type(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> scale_type.ScaleType

/// Sets the `ScaleType` property of `ImageButton`.
@external(javascript, "roblox:set", "ScaleType")
pub fn set_scale_type(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: scale_type.ScaleType,
) -> Nil

/// Reads the `SliceCenter` property of `ImageButton`.
@external(javascript, "roblox:get", "SliceCenter")
pub fn slice_center(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> Rect

/// Sets the `SliceCenter` property of `ImageButton`.
@external(javascript, "roblox:set", "SliceCenter")
pub fn set_slice_center(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: Rect,
) -> Nil

/// Reads the `SliceScale` property of `ImageButton`.
@external(javascript, "roblox:get", "SliceScale")
pub fn slice_scale(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> Float

/// Sets the `SliceScale` property of `ImageButton`.
@external(javascript, "roblox:set", "SliceScale")
pub fn set_slice_scale(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: Float,
) -> Nil

/// Reads the `TileSize` property of `ImageButton`.
@external(javascript, "roblox:get", "TileSize")
pub fn tile_size(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
) -> UDim2

/// Sets the `TileSize` property of `ImageButton`.
@external(javascript, "roblox:set", "TileSize")
pub fn set_tile_size(
  self: Instance(GuiBase2d(GuiObject(GuiButton(ImageButton)))),
  value value: UDim2,
) -> Nil
