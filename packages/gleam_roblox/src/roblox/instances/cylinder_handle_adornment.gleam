import roblox/enums/adorn_shading
import roblox/types.{
  type ClassToken, type CylinderHandleAdornment, type GuiBase3d,
  type HandleAdornment, type Instance, type PVAdornment,
}

/// Class token for narrowing values to `CylinderHandleAdornment`.
pub fn class() -> ClassToken(
  Instance(GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment)))),
) {
  types.class_token("CylinderHandleAdornment")
}

/// Creates a new `CylinderHandleAdornment` instance.
@external(javascript, "roblox:new", "CylinderHandleAdornment")
pub fn new() -> Instance(
  GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment))),
)

/// Reads the `Angle` property of `CylinderHandleAdornment`.
@external(javascript, "roblox:get", "Angle")
pub fn angle(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment))),
  ),
) -> Float

/// Sets the `Angle` property of `CylinderHandleAdornment`.
@external(javascript, "roblox:set", "Angle")
pub fn set_angle(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment))),
  ),
  value value: Float,
) -> Nil

/// Reads the `DoubleSided` property of `CylinderHandleAdornment`.
@external(javascript, "roblox:get", "DoubleSided")
pub fn double_sided(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment))),
  ),
) -> Bool

/// Sets the `DoubleSided` property of `CylinderHandleAdornment`.
@external(javascript, "roblox:set", "DoubleSided")
pub fn set_double_sided(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment))),
  ),
  value value: Bool,
) -> Nil

/// Reads the `Height` property of `CylinderHandleAdornment`.
@external(javascript, "roblox:get", "Height")
pub fn height(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment))),
  ),
) -> Float

/// Sets the `Height` property of `CylinderHandleAdornment`.
@external(javascript, "roblox:set", "Height")
pub fn set_height(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment))),
  ),
  value value: Float,
) -> Nil

/// Reads the `InnerRadius` property of `CylinderHandleAdornment`.
@external(javascript, "roblox:get", "InnerRadius")
pub fn inner_radius(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment))),
  ),
) -> Float

/// Sets the `InnerRadius` property of `CylinderHandleAdornment`.
@external(javascript, "roblox:set", "InnerRadius")
pub fn set_inner_radius(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment))),
  ),
  value value: Float,
) -> Nil

/// Reads the `Radius` property of `CylinderHandleAdornment`.
@external(javascript, "roblox:get", "Radius")
pub fn radius(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment))),
  ),
) -> Float

/// Sets the `Radius` property of `CylinderHandleAdornment`.
@external(javascript, "roblox:set", "Radius")
pub fn set_radius(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment))),
  ),
  value value: Float,
) -> Nil

/// Reads the `Shading` property of `CylinderHandleAdornment`.
@external(javascript, "roblox:get", "Shading")
pub fn shading(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment))),
  ),
) -> adorn_shading.AdornShading

/// Sets the `Shading` property of `CylinderHandleAdornment`.
@external(javascript, "roblox:set", "Shading")
pub fn set_shading(
  self: Instance(
    GuiBase3d(PVAdornment(HandleAdornment(CylinderHandleAdornment))),
  ),
  value value: adorn_shading.AdornShading,
) -> Nil
