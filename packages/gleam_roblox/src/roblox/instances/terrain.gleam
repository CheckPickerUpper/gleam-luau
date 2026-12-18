import gleam/option.{type Option}
import roblox/enums/material
import roblox/types.{
  type Array, type BasePart, type CFrame, type ClassToken, type Color3,
  type Instance, type PVInstance, type Region3, type Region3int16, type Terrain,
  type TerrainIterateOperation, type TerrainModifyOperation,
  type TerrainReadOperation, type TerrainRegion, type TerrainWriteOperation,
  type Variant, type Vector3, type Vector3int16,
}

/// Class token for narrowing values to `Terrain`.
pub fn class() -> ClassToken(Instance(PVInstance(BasePart(Terrain)))) {
  types.class_token("Terrain")
}

/// Reads the `Decoration` property of `Terrain`.
@external(javascript, "roblox:get", "Decoration")
pub fn decoration(self: Instance(PVInstance(BasePart(Terrain)))) -> Bool

/// Sets the `Decoration` property of `Terrain`.
@external(javascript, "roblox:set", "Decoration")
pub fn set_decoration(
  self: Instance(PVInstance(BasePart(Terrain))),
  value value: Bool,
) -> Nil

/// Reads the `GrassLength` property of `Terrain`.
@external(javascript, "roblox:get", "GrassLength")
pub fn grass_length(self: Instance(PVInstance(BasePart(Terrain)))) -> Float

/// Sets the `GrassLength` property of `Terrain`.
@external(javascript, "roblox:set", "GrassLength")
pub fn set_grass_length(
  self: Instance(PVInstance(BasePart(Terrain))),
  value value: Float,
) -> Nil

/// Reads the `MaxExtents` property of `Terrain`.
@external(javascript, "roblox:get", "MaxExtents")
pub fn max_extents(
  self: Instance(PVInstance(BasePart(Terrain))),
) -> Region3int16

/// Reads the `WaterColor` property of `Terrain`.
@external(javascript, "roblox:get", "WaterColor")
pub fn water_color(self: Instance(PVInstance(BasePart(Terrain)))) -> Color3

/// Sets the `WaterColor` property of `Terrain`.
@external(javascript, "roblox:set", "WaterColor")
pub fn set_water_color(
  self: Instance(PVInstance(BasePart(Terrain))),
  value value: Color3,
) -> Nil

/// Reads the `WaterReflectance` property of `Terrain`.
@external(javascript, "roblox:get", "WaterReflectance")
pub fn water_reflectance(self: Instance(PVInstance(BasePart(Terrain)))) -> Float

/// Sets the `WaterReflectance` property of `Terrain`.
@external(javascript, "roblox:set", "WaterReflectance")
pub fn set_water_reflectance(
  self: Instance(PVInstance(BasePart(Terrain))),
  value value: Float,
) -> Nil

/// Reads the `WaterTransparency` property of `Terrain`.
@external(javascript, "roblox:get", "WaterTransparency")
pub fn water_transparency(
  self: Instance(PVInstance(BasePart(Terrain))),
) -> Float

/// Sets the `WaterTransparency` property of `Terrain`.
@external(javascript, "roblox:set", "WaterTransparency")
pub fn set_water_transparency(
  self: Instance(PVInstance(BasePart(Terrain))),
  value value: Float,
) -> Nil

/// Reads the `WaterWaveSize` property of `Terrain`.
@external(javascript, "roblox:get", "WaterWaveSize")
pub fn water_wave_size(self: Instance(PVInstance(BasePart(Terrain)))) -> Float

/// Sets the `WaterWaveSize` property of `Terrain`.
@external(javascript, "roblox:set", "WaterWaveSize")
pub fn set_water_wave_size(
  self: Instance(PVInstance(BasePart(Terrain))),
  value value: Float,
) -> Nil

/// Reads the `WaterWaveSpeed` property of `Terrain`.
@external(javascript, "roblox:get", "WaterWaveSpeed")
pub fn water_wave_speed(self: Instance(PVInstance(BasePart(Terrain)))) -> Float

/// Sets the `WaterWaveSpeed` property of `Terrain`.
@external(javascript, "roblox:set", "WaterWaveSpeed")
pub fn set_water_wave_speed(
  self: Instance(PVInstance(BasePart(Terrain))),
  value value: Float,
) -> Nil

/// Calls `Terrain:CellCenterToWorld`.
@external(javascript, "roblox:method", "CellCenterToWorld")
pub fn cell_center_to_world(
  self: Instance(PVInstance(BasePart(Terrain))),
  x x: Int,
  y y: Int,
  z z: Int,
) -> Vector3

/// Calls `Terrain:CellCornerToWorld`.
@external(javascript, "roblox:method", "CellCornerToWorld")
pub fn cell_corner_to_world(
  self: Instance(PVInstance(BasePart(Terrain))),
  x x: Int,
  y y: Int,
  z z: Int,
) -> Vector3

/// Calls `Terrain:Clear`.
@external(javascript, "roblox:method", "Clear")
pub fn clear(self: Instance(PVInstance(BasePart(Terrain)))) -> Nil

/// Calls `Terrain:ClearVoxelsAsync_beta`.
@external(javascript, "roblox:method", "ClearVoxelsAsync_beta")
pub fn clear_voxels_async_beta(
  self: Instance(PVInstance(BasePart(Terrain))),
  region region: Region3,
  channel_ids channel_ids: Array(Variant),
) -> Nil

/// Calls `Terrain:CopyRegion`.
@external(javascript, "roblox:method_option", "CopyRegion")
pub fn copy_region(
  self: Instance(PVInstance(BasePart(Terrain))),
  region region: Region3int16,
) -> Option(Instance(TerrainRegion))

/// Calls `Terrain:CountCells`.
@external(javascript, "roblox:method", "CountCells")
pub fn count_cells(self: Instance(PVInstance(BasePart(Terrain)))) -> Int

/// Calls `Terrain:FillBall`.
@external(javascript, "roblox:method", "FillBall")
pub fn fill_ball(
  self: Instance(PVInstance(BasePart(Terrain))),
  center center: Vector3,
  radius radius: Float,
  material material: material.Material,
) -> Nil

/// Calls `Terrain:FillBlock`.
@external(javascript, "roblox:method", "FillBlock")
pub fn fill_block(
  self: Instance(PVInstance(BasePart(Terrain))),
  cframe cframe: CFrame,
  size size: Vector3,
  material material: material.Material,
) -> Nil

/// Calls `Terrain:FillCylinder`.
@external(javascript, "roblox:method", "FillCylinder")
pub fn fill_cylinder(
  self: Instance(PVInstance(BasePart(Terrain))),
  cframe cframe: CFrame,
  height height: Float,
  radius radius: Float,
  material material: material.Material,
) -> Nil

/// Calls `Terrain:FillRegion`.
@external(javascript, "roblox:method", "FillRegion")
pub fn fill_region(
  self: Instance(PVInstance(BasePart(Terrain))),
  region region: Region3,
  resolution resolution: Float,
  material material: material.Material,
) -> Nil

/// Calls `Terrain:FillWedge`.
@external(javascript, "roblox:method", "FillWedge")
pub fn fill_wedge(
  self: Instance(PVInstance(BasePart(Terrain))),
  cframe cframe: CFrame,
  size size: Vector3,
  material material: material.Material,
) -> Nil

/// Calls `Terrain:GetMaterialColor`.
@external(javascript, "roblox:method", "GetMaterialColor")
pub fn get_material_color(
  self: Instance(PVInstance(BasePart(Terrain))),
  material material: material.Material,
) -> Color3

/// Calls `Terrain:GetMaterialSlot`.
@external(javascript, "roblox:method", "GetMaterialSlot")
pub fn get_material_slot(
  self: Instance(PVInstance(BasePart(Terrain))),
  slot_index slot_index: Int,
) -> Variant

/// Calls `Terrain:IterateVoxelsAsync_beta`.
@external(javascript, "roblox:method_option", "IterateVoxelsAsync_beta")
pub fn iterate_voxels_async_beta(
  self: Instance(PVInstance(BasePart(Terrain))),
  region region: Region3,
  resolution resolution: Int,
  channel_ids channel_ids: Array(Variant),
) -> Option(TerrainIterateOperation)

/// Calls `Terrain:ModifyVoxelsAsync_beta`.
@external(javascript, "roblox:method_option", "ModifyVoxelsAsync_beta")
pub fn modify_voxels_async_beta(
  self: Instance(PVInstance(BasePart(Terrain))),
  region region: Region3,
  resolution resolution: Int,
  channel_ids channel_ids: Array(Variant),
) -> Option(TerrainModifyOperation)

/// Calls `Terrain:PasteRegion`.
@external(javascript, "roblox:method", "PasteRegion")
pub fn paste_region(
  self: Instance(PVInstance(BasePart(Terrain))),
  region region: Instance(TerrainRegion),
  corner corner: Vector3int16,
  paste_empty_cells paste_empty_cells: Bool,
) -> Nil

/// Calls `Terrain:ReadVoxelChannels`.
@external(javascript, "roblox:method", "ReadVoxelChannels")
pub fn read_voxel_channels(
  self: Instance(PVInstance(BasePart(Terrain))),
  region region: Region3,
  resolution resolution: Float,
  channel_ids channel_ids: Array(Variant),
) -> Variant

/// Calls `Terrain:ReadVoxels`.
@external(javascript, "roblox:method", "ReadVoxels")
pub fn read_voxels(
  self: Instance(PVInstance(BasePart(Terrain))),
  region region: Region3,
  resolution resolution: Float,
) -> Variant

/// Calls `Terrain:ReadVoxelsAsync_beta`.
@external(javascript, "roblox:method_option", "ReadVoxelsAsync_beta")
pub fn read_voxels_async_beta(
  self: Instance(PVInstance(BasePart(Terrain))),
  region region: Region3,
  resolution resolution: Int,
  channel_ids channel_ids: Array(Variant),
) -> Option(TerrainReadOperation)

/// Calls `Terrain:ReplaceMaterial`.
@external(javascript, "roblox:method", "ReplaceMaterial")
pub fn replace_material(
  self: Instance(PVInstance(BasePart(Terrain))),
  region region: Region3,
  resolution resolution: Float,
  source_material source_material: material.Material,
  target_material target_material: material.Material,
) -> Nil

/// Calls `Terrain:ResetMaterialSlot`.
@external(javascript, "roblox:method", "ResetMaterialSlot")
pub fn reset_material_slot(
  self: Instance(PVInstance(BasePart(Terrain))),
  slot_index slot_index: Int,
) -> Nil

/// Calls `Terrain:SetMaterialColor`.
@external(javascript, "roblox:method", "SetMaterialColor")
pub fn set_material_color(
  self: Instance(PVInstance(BasePart(Terrain))),
  material material: material.Material,
  value value: Color3,
) -> Nil

/// Calls `Terrain:SetMaterialSlot`.
@external(javascript, "roblox:method", "SetMaterialSlot")
pub fn set_material_slot(
  self: Instance(PVInstance(BasePart(Terrain))),
  slot_index slot_index: Int,
  base_material base_material: material.Material,
  material_variant material_variant: String,
  color color: Color3,
) -> Nil

/// Calls `Terrain:WorldToCell`.
@external(javascript, "roblox:method", "WorldToCell")
pub fn world_to_cell(
  self: Instance(PVInstance(BasePart(Terrain))),
  position position: Vector3,
) -> Vector3

/// Calls `Terrain:WorldToCellPreferEmpty`.
@external(javascript, "roblox:method", "WorldToCellPreferEmpty")
pub fn world_to_cell_prefer_empty(
  self: Instance(PVInstance(BasePart(Terrain))),
  position position: Vector3,
) -> Vector3

/// Calls `Terrain:WorldToCellPreferSolid`.
@external(javascript, "roblox:method", "WorldToCellPreferSolid")
pub fn world_to_cell_prefer_solid(
  self: Instance(PVInstance(BasePart(Terrain))),
  position position: Vector3,
) -> Vector3

/// Calls `Terrain:WriteVoxelChannels`.
@external(javascript, "roblox:method", "WriteVoxelChannels")
pub fn write_voxel_channels(
  self: Instance(PVInstance(BasePart(Terrain))),
  region region: Region3,
  resolution resolution: Float,
  channels channels: Variant,
) -> Nil

/// Calls `Terrain:WriteVoxels`.
@external(javascript, "roblox:method", "WriteVoxels")
pub fn write_voxels(
  self: Instance(PVInstance(BasePart(Terrain))),
  region region: Region3,
  resolution resolution: Float,
  materials materials: Array(Variant),
  occupancy occupancy: Array(Variant),
) -> Nil

/// Calls `Terrain:WriteVoxelsAsync_beta`.
@external(javascript, "roblox:method_option", "WriteVoxelsAsync_beta")
pub fn write_voxels_async_beta(
  self: Instance(PVInstance(BasePart(Terrain))),
  region region: Region3,
  resolution resolution: Int,
  channel_ids channel_ids: Array(Variant),
) -> Option(TerrainWriteOperation)
