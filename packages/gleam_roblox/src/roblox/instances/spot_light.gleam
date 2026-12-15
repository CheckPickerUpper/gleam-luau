import roblox/enums/normal_id
import roblox/types.{type ClassToken, type Instance, type Light, type SpotLight}

/// Class token for narrowing values to `SpotLight`.
pub fn class() -> ClassToken(Instance(Light(SpotLight))) {
  types.class_token("SpotLight")
}

/// Creates a new `SpotLight` instance.
@external(javascript, "roblox:new", "SpotLight")
pub fn new() -> Instance(Light(SpotLight))

/// Reads the `Angle` property of `SpotLight`.
@external(javascript, "roblox:get", "Angle")
pub fn angle(self: Instance(Light(SpotLight))) -> Float

/// Sets the `Angle` property of `SpotLight`.
@external(javascript, "roblox:set", "Angle")
pub fn set_angle(self: Instance(Light(SpotLight)), value value: Float) -> Nil

/// Reads the `Face` property of `SpotLight`.
@external(javascript, "roblox:get", "Face")
pub fn face(self: Instance(Light(SpotLight))) -> normal_id.NormalId

/// Sets the `Face` property of `SpotLight`.
@external(javascript, "roblox:set", "Face")
pub fn set_face(
  self: Instance(Light(SpotLight)),
  value value: normal_id.NormalId,
) -> Nil

/// Reads the `Range` property of `SpotLight`.
@external(javascript, "roblox:get", "Range")
pub fn range(self: Instance(Light(SpotLight))) -> Float

/// Sets the `Range` property of `SpotLight`.
@external(javascript, "roblox:set", "Range")
pub fn set_range(self: Instance(Light(SpotLight)), value value: Float) -> Nil
