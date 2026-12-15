import roblox/enums/adorn_shading
import roblox/types.{
  type ClassToken, type ConeHandleAdornment, type GuiBase3d,
  type HandleAdornment, type Instance, type PVAdornment,
}

/// Class token for narrowing values to `ConeHandleAdornment`.
pub fn class() -> ClassToken(
  Instance(GuiBase3d(PVAdornment(HandleAdornment(ConeHandleAdornment)))),
) {
  types.class_token("ConeHandleAdornment")
}

/// Creates a new `ConeHandleAdornment` instance.
@external(javascript, "roblox:new", "ConeHandleAdornment")
pub fn new() -> Instance(
  GuiBase3d(PVAdornment(HandleAdornment(ConeHandleAdornment))),
)

/// Reads the `DoubleSided` property of `ConeHandleAdornment`.
@external(javascript, "roblox:get", "DoubleSided")
pub fn double_sided(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ConeHandleAdornment)))),
) -> Bool

/// Sets the `DoubleSided` property of `ConeHandleAdornment`.
@external(javascript, "roblox:set", "DoubleSided")
pub fn set_double_sided(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ConeHandleAdornment)))),
  value value: Bool,
) -> Nil

/// Reads the `Height` property of `ConeHandleAdornment`.
@external(javascript, "roblox:get", "Height")
pub fn height(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ConeHandleAdornment)))),
) -> Float

/// Sets the `Height` property of `ConeHandleAdornment`.
@external(javascript, "roblox:set", "Height")
pub fn set_height(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ConeHandleAdornment)))),
  value value: Float,
) -> Nil

/// Reads the `Hollow` property of `ConeHandleAdornment`.
@external(javascript, "roblox:get", "Hollow")
pub fn hollow(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ConeHandleAdornment)))),
) -> Bool

/// Sets the `Hollow` property of `ConeHandleAdornment`.
@external(javascript, "roblox:set", "Hollow")
pub fn set_hollow(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ConeHandleAdornment)))),
  value value: Bool,
) -> Nil

/// Reads the `Radius` property of `ConeHandleAdornment`.
@external(javascript, "roblox:get", "Radius")
pub fn radius(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ConeHandleAdornment)))),
) -> Float

/// Sets the `Radius` property of `ConeHandleAdornment`.
@external(javascript, "roblox:set", "Radius")
pub fn set_radius(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ConeHandleAdornment)))),
  value value: Float,
) -> Nil

/// Reads the `Shading` property of `ConeHandleAdornment`.
@external(javascript, "roblox:get", "Shading")
pub fn shading(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ConeHandleAdornment)))),
) -> adorn_shading.AdornShading

/// Sets the `Shading` property of `ConeHandleAdornment`.
@external(javascript, "roblox:set", "Shading")
pub fn set_shading(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(ConeHandleAdornment)))),
  value value: adorn_shading.AdornShading,
) -> Nil
