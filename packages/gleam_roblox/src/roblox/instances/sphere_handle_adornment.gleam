import roblox/enums/adorn_shading
import roblox/types.{
  type ClassToken, type GuiBase3d, type HandleAdornment, type Instance,
  type PVAdornment, type SphereHandleAdornment,
}

/// Class token for narrowing values to `SphereHandleAdornment`.
pub fn class() -> ClassToken(
  Instance(GuiBase3d(PVAdornment(HandleAdornment(SphereHandleAdornment)))),
) {
  types.class_token("SphereHandleAdornment")
}

/// Creates a new `SphereHandleAdornment` instance.
@external(javascript, "roblox:new", "SphereHandleAdornment")
pub fn new() -> Instance(
  GuiBase3d(PVAdornment(HandleAdornment(SphereHandleAdornment))),
)

/// Reads the `DoubleSided` property of `SphereHandleAdornment`.
@external(javascript, "roblox:get", "DoubleSided")
pub fn double_sided(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(SphereHandleAdornment)))),
) -> Bool

/// Sets the `DoubleSided` property of `SphereHandleAdornment`.
@external(javascript, "roblox:set", "DoubleSided")
pub fn set_double_sided(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(SphereHandleAdornment)))),
  value value: Bool,
) -> Nil

/// Reads the `Radius` property of `SphereHandleAdornment`.
@external(javascript, "roblox:get", "Radius")
pub fn radius(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(SphereHandleAdornment)))),
) -> Float

/// Sets the `Radius` property of `SphereHandleAdornment`.
@external(javascript, "roblox:set", "Radius")
pub fn set_radius(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(SphereHandleAdornment)))),
  value value: Float,
) -> Nil

/// Reads the `Shading` property of `SphereHandleAdornment`.
@external(javascript, "roblox:get", "Shading")
pub fn shading(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(SphereHandleAdornment)))),
) -> adorn_shading.AdornShading

/// Sets the `Shading` property of `SphereHandleAdornment`.
@external(javascript, "roblox:set", "Shading")
pub fn set_shading(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(SphereHandleAdornment)))),
  value value: adorn_shading.AdornShading,
) -> Nil
