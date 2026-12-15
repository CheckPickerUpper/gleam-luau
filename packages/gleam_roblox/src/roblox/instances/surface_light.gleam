import roblox/enums/normal_id
import roblox/types.{
  type ClassToken, type Instance, type Light, type SurfaceLight,
}

/// Class token for narrowing values to `SurfaceLight`.
pub fn class() -> ClassToken(Instance(Light(SurfaceLight))) {
  types.class_token("SurfaceLight")
}

/// Creates a new `SurfaceLight` instance.
@external(javascript, "roblox:new", "SurfaceLight")
pub fn new() -> Instance(Light(SurfaceLight))

/// Reads the `Angle` property of `SurfaceLight`.
@external(javascript, "roblox:get", "Angle")
pub fn angle(self: Instance(Light(SurfaceLight))) -> Float

/// Sets the `Angle` property of `SurfaceLight`.
@external(javascript, "roblox:set", "Angle")
pub fn set_angle(self: Instance(Light(SurfaceLight)), value value: Float) -> Nil

/// Reads the `Face` property of `SurfaceLight`.
@external(javascript, "roblox:get", "Face")
pub fn face(self: Instance(Light(SurfaceLight))) -> normal_id.NormalId

/// Sets the `Face` property of `SurfaceLight`.
@external(javascript, "roblox:set", "Face")
pub fn set_face(
  self: Instance(Light(SurfaceLight)),
  value value: normal_id.NormalId,
) -> Nil

/// Reads the `Range` property of `SurfaceLight`.
@external(javascript, "roblox:get", "Range")
pub fn range(self: Instance(Light(SurfaceLight))) -> Float

/// Sets the `Range` property of `SurfaceLight`.
@external(javascript, "roblox:set", "Range")
pub fn set_range(self: Instance(Light(SurfaceLight)), value value: Float) -> Nil
