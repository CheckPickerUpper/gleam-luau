import roblox/enums/adorn_shading
import roblox/types.{
  type BoxHandleAdornment, type ClassToken, type GuiBase3d, type HandleAdornment,
  type Instance, type PVAdornment, type Vector3,
}

/// Class token for narrowing values to `BoxHandleAdornment`.
pub fn class() -> ClassToken(
  Instance(GuiBase3d(PVAdornment(HandleAdornment(BoxHandleAdornment)))),
) {
  types.class_token("BoxHandleAdornment")
}

/// Creates a new `BoxHandleAdornment` instance.
@external(javascript, "roblox:new", "BoxHandleAdornment")
pub fn new() -> Instance(
  GuiBase3d(PVAdornment(HandleAdornment(BoxHandleAdornment))),
)

/// Reads the `DoubleSided` property of `BoxHandleAdornment`.
@external(javascript, "roblox:get", "DoubleSided")
pub fn double_sided(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(BoxHandleAdornment)))),
) -> Bool

/// Sets the `DoubleSided` property of `BoxHandleAdornment`.
@external(javascript, "roblox:set", "DoubleSided")
pub fn set_double_sided(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(BoxHandleAdornment)))),
  value value: Bool,
) -> Nil

/// Reads the `Shading` property of `BoxHandleAdornment`.
@external(javascript, "roblox:get", "Shading")
pub fn shading(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(BoxHandleAdornment)))),
) -> adorn_shading.AdornShading

/// Sets the `Shading` property of `BoxHandleAdornment`.
@external(javascript, "roblox:set", "Shading")
pub fn set_shading(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(BoxHandleAdornment)))),
  value value: adorn_shading.AdornShading,
) -> Nil

/// Reads the `Size` property of `BoxHandleAdornment`.
@external(javascript, "roblox:get", "Size")
pub fn size(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(BoxHandleAdornment)))),
) -> Vector3

/// Sets the `Size` property of `BoxHandleAdornment`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(BoxHandleAdornment)))),
  value value: Vector3,
) -> Nil
