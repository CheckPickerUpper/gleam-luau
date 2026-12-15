import roblox/types.{
  type ClassToken, type Content, type ContentId, type GuiBase3d,
  type HandleAdornment, type ImageHandleAdornment, type Instance,
  type PVAdornment, type Vector2,
}

/// Class token for narrowing values to `ImageHandleAdornment`.
pub fn class() -> ClassToken(
  Instance(GuiBase3d(PVAdornment(HandleAdornment(ImageHandleAdornment)))),
) {
  types.class_token("ImageHandleAdornment")
}

/// Creates a new `ImageHandleAdornment` instance.
@external(javascript, "roblox:new", "ImageHandleAdornment")
pub fn new() -> Instance(
  GuiBase3d(PVAdornment(HandleAdornment(ImageHandleAdornment))),
)

/// Reads the `DoubleSided` property of `ImageHandleAdornment`.
@external(javascript, "roblox:get", "DoubleSided")
pub fn double_sided(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ImageHandleAdornment)))),
) -> Bool

/// Sets the `DoubleSided` property of `ImageHandleAdornment`.
@external(javascript, "roblox:set", "DoubleSided")
pub fn set_double_sided(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ImageHandleAdornment)))),
  value value: Bool,
) -> Nil

/// Reads the `Image` property of `ImageHandleAdornment`.
@external(javascript, "roblox:get", "Image")
pub fn image(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ImageHandleAdornment)))),
) -> ContentId

/// Sets the `Image` property of `ImageHandleAdornment`.
@external(javascript, "roblox:set", "Image")
pub fn set_image(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ImageHandleAdornment)))),
  value value: ContentId,
) -> Nil

/// Reads the `ImageContent` property of `ImageHandleAdornment`.
@external(javascript, "roblox:get", "ImageContent")
pub fn image_content(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ImageHandleAdornment)))),
) -> Content

/// Sets the `ImageContent` property of `ImageHandleAdornment`.
@external(javascript, "roblox:set", "ImageContent")
pub fn set_image_content(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ImageHandleAdornment)))),
  value value: Content,
) -> Nil

/// Reads the `Size` property of `ImageHandleAdornment`.
@external(javascript, "roblox:get", "Size")
pub fn size(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ImageHandleAdornment)))),
) -> Vector2

/// Sets the `Size` property of `ImageHandleAdornment`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ImageHandleAdornment)))),
  value value: Vector2,
) -> Nil
