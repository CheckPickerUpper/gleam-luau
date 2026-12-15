import roblox/enums/adorn_shading
import roblox/types.{
  type ClassToken, type GuiBase3d, type HandleAdornment, type Instance,
  type PVAdornment, type PyramidHandleAdornment,
}

/// Class token for narrowing values to `PyramidHandleAdornment`.
pub fn class() -> ClassToken(
  Instance(GuiBase3d(PVAdornment(HandleAdornment(PyramidHandleAdornment)))),
) {
  types.class_token("PyramidHandleAdornment")
}

/// Creates a new `PyramidHandleAdornment` instance.
@external(javascript, "roblox:new", "PyramidHandleAdornment")
pub fn new() -> Instance(
  GuiBase3d(PVAdornment(HandleAdornment(PyramidHandleAdornment))),
)

/// Reads the `DoubleSided` property of `PyramidHandleAdornment`.
@external(javascript, "roblox:get", "DoubleSided")
pub fn double_sided(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(PyramidHandleAdornment))),
  ),
) -> Bool

/// Sets the `DoubleSided` property of `PyramidHandleAdornment`.
@external(javascript, "roblox:set", "DoubleSided")
pub fn set_double_sided(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(PyramidHandleAdornment))),
  ),
  value value: Bool,
) -> Nil

/// Reads the `Height` property of `PyramidHandleAdornment`.
@external(javascript, "roblox:get", "Height")
pub fn height(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(PyramidHandleAdornment))),
  ),
) -> Float

/// Sets the `Height` property of `PyramidHandleAdornment`.
@external(javascript, "roblox:set", "Height")
pub fn set_height(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(PyramidHandleAdornment))),
  ),
  value value: Float,
) -> Nil

/// Reads the `Shading` property of `PyramidHandleAdornment`.
@external(javascript, "roblox:get", "Shading")
pub fn shading(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(PyramidHandleAdornment))),
  ),
) -> adorn_shading.AdornShading

/// Sets the `Shading` property of `PyramidHandleAdornment`.
@external(javascript, "roblox:set", "Shading")
pub fn set_shading(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(PyramidHandleAdornment))),
  ),
  value value: adorn_shading.AdornShading,
) -> Nil

/// Reads the `Sides` property of `PyramidHandleAdornment`.
@external(javascript, "roblox:get", "Sides")
pub fn sides(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(PyramidHandleAdornment))),
  ),
) -> Int

/// Sets the `Sides` property of `PyramidHandleAdornment`.
@external(javascript, "roblox:set", "Sides")
pub fn set_sides(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(PyramidHandleAdornment))),
  ),
  value value: Int,
) -> Nil

/// Reads the `Size` property of `PyramidHandleAdornment`.
@external(javascript, "roblox:get", "Size")
pub fn size(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(PyramidHandleAdornment))),
  ),
) -> Float

/// Sets the `Size` property of `PyramidHandleAdornment`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(PyramidHandleAdornment))),
  ),
  value value: Float,
) -> Nil
