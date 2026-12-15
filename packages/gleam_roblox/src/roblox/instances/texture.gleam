import roblox/types.{
  type ClassToken, type Decal, type FaceInstance, type Instance, type Texture,
}

/// Class token for narrowing values to `Texture`.
pub fn class() -> ClassToken(Instance(FaceInstance(Decal(Texture)))) {
  types.class_token("Texture")
}

/// Creates a new `Texture` instance.
@external(javascript, "roblox:new", "Texture")
pub fn new() -> Instance(FaceInstance(Decal(Texture)))

/// Reads the `OffsetStudsU` property of `Texture`.
@external(javascript, "roblox:get", "OffsetStudsU")
pub fn offset_studs_u(self: Instance(FaceInstance(Decal(Texture)))) -> Float

/// Sets the `OffsetStudsU` property of `Texture`.
@external(javascript, "roblox:set", "OffsetStudsU")
pub fn set_offset_studs_u(
  self: Instance(FaceInstance(Decal(Texture))),
  value value: Float,
) -> Nil

/// Reads the `OffsetStudsV` property of `Texture`.
@external(javascript, "roblox:get", "OffsetStudsV")
pub fn offset_studs_v(self: Instance(FaceInstance(Decal(Texture)))) -> Float

/// Sets the `OffsetStudsV` property of `Texture`.
@external(javascript, "roblox:set", "OffsetStudsV")
pub fn set_offset_studs_v(
  self: Instance(FaceInstance(Decal(Texture))),
  value value: Float,
) -> Nil

/// Reads the `StudsPerTileU` property of `Texture`.
@external(javascript, "roblox:get", "StudsPerTileU")
pub fn studs_per_tile_u(self: Instance(FaceInstance(Decal(Texture)))) -> Float

/// Sets the `StudsPerTileU` property of `Texture`.
@external(javascript, "roblox:set", "StudsPerTileU")
pub fn set_studs_per_tile_u(
  self: Instance(FaceInstance(Decal(Texture))),
  value value: Float,
) -> Nil

/// Reads the `StudsPerTileV` property of `Texture`.
@external(javascript, "roblox:get", "StudsPerTileV")
pub fn studs_per_tile_v(self: Instance(FaceInstance(Decal(Texture)))) -> Float

/// Sets the `StudsPerTileV` property of `Texture`.
@external(javascript, "roblox:set", "StudsPerTileV")
pub fn set_studs_per_tile_v(
  self: Instance(FaceInstance(Decal(Texture))),
  value value: Float,
) -> Nil
