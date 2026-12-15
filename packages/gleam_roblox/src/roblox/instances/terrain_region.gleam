import roblox/types.{
  type ClassToken, type Instance, type TerrainRegion, type Vector3,
}

/// Class token for narrowing values to `TerrainRegion`.
pub fn class() -> ClassToken(Instance(TerrainRegion)) {
  types.class_token("TerrainRegion")
}

/// Creates a new `TerrainRegion` instance.
@external(javascript, "roblox:new", "TerrainRegion")
pub fn new() -> Instance(TerrainRegion)

/// Reads the `SizeInCells` property of `TerrainRegion`.
@external(javascript, "roblox:get", "SizeInCells")
pub fn size_in_cells(self: Instance(TerrainRegion)) -> Vector3
