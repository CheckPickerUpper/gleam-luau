import roblox/types.{
  type BaseImportData, type ClassToken, type Instance, type MeshImportData,
  type Vector3,
}

/// Class token for narrowing values to `MeshImportData`.
pub fn class() -> ClassToken(Instance(BaseImportData(MeshImportData))) {
  types.class_token("MeshImportData")
}

/// Reads the `Anchored` property of `MeshImportData`.
@external(javascript, "roblox:get", "Anchored")
pub fn anchored(self: Instance(BaseImportData(MeshImportData))) -> Bool

/// Sets the `Anchored` property of `MeshImportData`.
@external(javascript, "roblox:set", "Anchored")
pub fn set_anchored(
  self: Instance(BaseImportData(MeshImportData)),
  value value: Bool,
) -> Nil

/// Reads the `CageManifold` property of `MeshImportData`.
@external(javascript, "roblox:get", "CageManifold")
pub fn cage_manifold(self: Instance(BaseImportData(MeshImportData))) -> Bool

/// Reads the `CageMeshIntersectedPreview` property of `MeshImportData`.
@external(javascript, "roblox:get", "CageMeshIntersectedPreview")
pub fn cage_mesh_intersected_preview(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Sets the `CageMeshIntersectedPreview` property of `MeshImportData`.
@external(javascript, "roblox:set", "CageMeshIntersectedPreview")
pub fn set_cage_mesh_intersected_preview(
  self: Instance(BaseImportData(MeshImportData)),
  value value: Bool,
) -> Nil

/// Reads the `CageMeshNotIntersected` property of `MeshImportData`.
@external(javascript, "roblox:get", "CageMeshNotIntersected")
pub fn cage_mesh_not_intersected(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Reads the `CageNoOverlappingVertices` property of `MeshImportData`.
@external(javascript, "roblox:get", "CageNoOverlappingVertices")
pub fn cage_no_overlapping_vertices(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Reads the `CageNonManifoldPreview` property of `MeshImportData`.
@external(javascript, "roblox:get", "CageNonManifoldPreview")
pub fn cage_non_manifold_preview(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Sets the `CageNonManifoldPreview` property of `MeshImportData`.
@external(javascript, "roblox:set", "CageNonManifoldPreview")
pub fn set_cage_non_manifold_preview(
  self: Instance(BaseImportData(MeshImportData)),
  value value: Bool,
) -> Nil

/// Reads the `CageOverlappingVerticesPreview` property of `MeshImportData`.
@external(javascript, "roblox:get", "CageOverlappingVerticesPreview")
pub fn cage_overlapping_vertices_preview(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Sets the `CageOverlappingVerticesPreview` property of `MeshImportData`.
@external(javascript, "roblox:set", "CageOverlappingVerticesPreview")
pub fn set_cage_overlapping_vertices_preview(
  self: Instance(BaseImportData(MeshImportData)),
  value value: Bool,
) -> Nil

/// Reads the `CageUVMatched` property of `MeshImportData`.
@external(javascript, "roblox:get", "CageUVMatched")
pub fn cage_uv_matched(self: Instance(BaseImportData(MeshImportData))) -> Bool

/// Reads the `CageUVMisMatchedPreview` property of `MeshImportData`.
@external(javascript, "roblox:get", "CageUVMisMatchedPreview")
pub fn cage_uv_mis_matched_preview(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Sets the `CageUVMisMatchedPreview` property of `MeshImportData`.
@external(javascript, "roblox:set", "CageUVMisMatchedPreview")
pub fn set_cage_uv_mis_matched_preview(
  self: Instance(BaseImportData(MeshImportData)),
  value value: Bool,
) -> Nil

/// Reads the `Dimensions` property of `MeshImportData`.
@external(javascript, "roblox:get", "Dimensions")
pub fn dimensions(self: Instance(BaseImportData(MeshImportData))) -> Vector3

/// Reads the `DoubleSided` property of `MeshImportData`.
@external(javascript, "roblox:get", "DoubleSided")
pub fn double_sided(self: Instance(BaseImportData(MeshImportData))) -> Bool

/// Sets the `DoubleSided` property of `MeshImportData`.
@external(javascript, "roblox:set", "DoubleSided")
pub fn set_double_sided(
  self: Instance(BaseImportData(MeshImportData)),
  value value: Bool,
) -> Nil

/// Reads the `IgnoreVertexColors` property of `MeshImportData`.
@external(javascript, "roblox:get", "IgnoreVertexColors")
pub fn ignore_vertex_colors(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Sets the `IgnoreVertexColors` property of `MeshImportData`.
@external(javascript, "roblox:set", "IgnoreVertexColors")
pub fn set_ignore_vertex_colors(
  self: Instance(BaseImportData(MeshImportData)),
  value value: Bool,
) -> Nil

/// Reads the `IrrelevantCageModifiedPreview` property of `MeshImportData`.
@external(javascript, "roblox:get", "IrrelevantCageModifiedPreview")
pub fn irrelevant_cage_modified_preview(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Sets the `IrrelevantCageModifiedPreview` property of `MeshImportData`.
@external(javascript, "roblox:set", "IrrelevantCageModifiedPreview")
pub fn set_irrelevant_cage_modified_preview(
  self: Instance(BaseImportData(MeshImportData)),
  value value: Bool,
) -> Nil

/// Reads the `MeshHoleDetectedPreview` property of `MeshImportData`.
@external(javascript, "roblox:get", "MeshHoleDetectedPreview")
pub fn mesh_hole_detected_preview(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Sets the `MeshHoleDetectedPreview` property of `MeshImportData`.
@external(javascript, "roblox:set", "MeshHoleDetectedPreview")
pub fn set_mesh_hole_detected_preview(
  self: Instance(BaseImportData(MeshImportData)),
  value value: Bool,
) -> Nil

/// Reads the `MeshNoHoleDetected` property of `MeshImportData`.
@external(javascript, "roblox:get", "MeshNoHoleDetected")
pub fn mesh_no_hole_detected(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Reads the `NoIrrelevantCageModified` property of `MeshImportData`.
@external(javascript, "roblox:get", "NoIrrelevantCageModified")
pub fn no_irrelevant_cage_modified(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Reads the `NoOuterCageFarExtendedFromMesh` property of `MeshImportData`.
@external(javascript, "roblox:get", "NoOuterCageFarExtendedFromMesh")
pub fn no_outer_cage_far_extended_from_mesh(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Reads the `OuterCageFarExtendedFromMeshPreview` property of `MeshImportData`.
@external(javascript, "roblox:get", "OuterCageFarExtendedFromMeshPreview")
pub fn outer_cage_far_extended_from_mesh_preview(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Sets the `OuterCageFarExtendedFromMeshPreview` property of `MeshImportData`.
@external(javascript, "roblox:set", "OuterCageFarExtendedFromMeshPreview")
pub fn set_outer_cage_far_extended_from_mesh_preview(
  self: Instance(BaseImportData(MeshImportData)),
  value value: Bool,
) -> Nil

/// Reads the `PolygonCount` property of `MeshImportData`.
@external(javascript, "roblox:get", "PolygonCount")
pub fn polygon_count(self: Instance(BaseImportData(MeshImportData))) -> Float

/// Reads the `UseImportedPivot` property of `MeshImportData`.
@external(javascript, "roblox:get", "UseImportedPivot")
pub fn use_imported_pivot(
  self: Instance(BaseImportData(MeshImportData)),
) -> Bool

/// Sets the `UseImportedPivot` property of `MeshImportData`.
@external(javascript, "roblox:set", "UseImportedPivot")
pub fn set_use_imported_pivot(
  self: Instance(BaseImportData(MeshImportData)),
  value value: Bool,
) -> Nil

/// Reads the `VersionedAssetId` property of `MeshImportData`.
@external(javascript, "roblox:get", "VersionedAssetId")
pub fn versioned_asset_id(self: Instance(BaseImportData(MeshImportData))) -> Int

/// Sets the `VersionedAssetId` property of `MeshImportData`.
@external(javascript, "roblox:set", "VersionedAssetId")
pub fn set_versioned_asset_id(
  self: Instance(BaseImportData(MeshImportData)),
  value value: Int,
) -> Nil
