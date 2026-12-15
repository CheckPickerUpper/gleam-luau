import roblox/enums/material_pattern
import roblox/enums/terrain_face
import roblox/types.{
  type ClassToken, type Color3, type Instance, type TerrainDetail,
}

/// Class token for narrowing values to `TerrainDetail`.
pub fn class() -> ClassToken(Instance(TerrainDetail)) {
  types.class_token("TerrainDetail")
}

/// Creates a new `TerrainDetail` instance.
@external(javascript, "roblox:new", "TerrainDetail")
pub fn new() -> Instance(TerrainDetail)

/// Reads the `EmissiveStrength` property of `TerrainDetail`.
@external(javascript, "roblox:get", "EmissiveStrength")
pub fn emissive_strength(self: Instance(TerrainDetail)) -> Float

/// Sets the `EmissiveStrength` property of `TerrainDetail`.
@external(javascript, "roblox:set", "EmissiveStrength")
pub fn set_emissive_strength(
  self: Instance(TerrainDetail),
  value value: Float,
) -> Nil

/// Reads the `EmissiveTint` property of `TerrainDetail`.
@external(javascript, "roblox:get", "EmissiveTint")
pub fn emissive_tint(self: Instance(TerrainDetail)) -> Color3

/// Sets the `EmissiveTint` property of `TerrainDetail`.
@external(javascript, "roblox:set", "EmissiveTint")
pub fn set_emissive_tint(
  self: Instance(TerrainDetail),
  value value: Color3,
) -> Nil

/// Reads the `Face` property of `TerrainDetail`.
@external(javascript, "roblox:get", "Face")
pub fn face(self: Instance(TerrainDetail)) -> terrain_face.TerrainFace

/// Sets the `Face` property of `TerrainDetail`.
@external(javascript, "roblox:set", "Face")
pub fn set_face(
  self: Instance(TerrainDetail),
  value value: terrain_face.TerrainFace,
) -> Nil

/// Reads the `MaterialPattern` property of `TerrainDetail`.
@external(javascript, "roblox:get", "MaterialPattern")
pub fn material_pattern(
  self: Instance(TerrainDetail),
) -> material_pattern.MaterialPattern

/// Sets the `MaterialPattern` property of `TerrainDetail`.
@external(javascript, "roblox:set", "MaterialPattern")
pub fn set_material_pattern(
  self: Instance(TerrainDetail),
  value value: material_pattern.MaterialPattern,
) -> Nil

/// Reads the `StudsPerTile` property of `TerrainDetail`.
@external(javascript, "roblox:get", "StudsPerTile")
pub fn studs_per_tile(self: Instance(TerrainDetail)) -> Float

/// Sets the `StudsPerTile` property of `TerrainDetail`.
@external(javascript, "roblox:set", "StudsPerTile")
pub fn set_studs_per_tile(
  self: Instance(TerrainDetail),
  value value: Float,
) -> Nil
