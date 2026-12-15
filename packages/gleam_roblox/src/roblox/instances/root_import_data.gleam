import roblox/enums/mesh_scale_unit
import roblox/enums/normal_id
import roblox/enums/physical_constraint_type
import roblox/enums/rest_pose
import roblox/enums/rig_scale
import roblox/enums/rig_type
import roblox/types.{
  type BaseImportData, type ClassToken, type Instance, type RootImportData,
  type Vector3,
}

/// Class token for narrowing values to `RootImportData`.
pub fn class() -> ClassToken(Instance(BaseImportData(RootImportData))) {
  types.class_token("RootImportData")
}

/// Reads the `AddModelToInventory` property of `RootImportData`.
@external(javascript, "roblox:get", "AddModelToInventory")
pub fn add_model_to_inventory(
  self: Instance(BaseImportData(RootImportData)),
) -> Bool

/// Sets the `AddModelToInventory` property of `RootImportData`.
@external(javascript, "roblox:set", "AddModelToInventory")
pub fn set_add_model_to_inventory(
  self: Instance(BaseImportData(RootImportData)),
  value value: Bool,
) -> Nil

/// Reads the `Anchored` property of `RootImportData`.
@external(javascript, "roblox:get", "Anchored")
pub fn anchored(self: Instance(BaseImportData(RootImportData))) -> Bool

/// Sets the `Anchored` property of `RootImportData`.
@external(javascript, "roblox:set", "Anchored")
pub fn set_anchored(
  self: Instance(BaseImportData(RootImportData)),
  value value: Bool,
) -> Nil

/// Reads the `AnimationIdForRestPose` property of `RootImportData`.
@external(javascript, "roblox:get", "AnimationIdForRestPose")
pub fn animation_id_for_rest_pose(
  self: Instance(BaseImportData(RootImportData)),
) -> Float

/// Sets the `AnimationIdForRestPose` property of `RootImportData`.
@external(javascript, "roblox:set", "AnimationIdForRestPose")
pub fn set_animation_id_for_rest_pose(
  self: Instance(BaseImportData(RootImportData)),
  value value: Float,
) -> Nil

/// Reads the `ExistingPackageId` property of `RootImportData`.
@external(javascript, "roblox:get", "ExistingPackageId")
pub fn existing_package_id(
  self: Instance(BaseImportData(RootImportData)),
) -> String

/// Sets the `ExistingPackageId` property of `RootImportData`.
@external(javascript, "roblox:set", "ExistingPackageId")
pub fn set_existing_package_id(
  self: Instance(BaseImportData(RootImportData)),
  value value: String,
) -> Nil

/// Reads the `FileDimensions` property of `RootImportData`.
@external(javascript, "roblox:get", "FileDimensions")
pub fn file_dimensions(
  self: Instance(BaseImportData(RootImportData)),
) -> Vector3

/// Reads the `ImportAsModelAsset` property of `RootImportData`.
@external(javascript, "roblox:get", "ImportAsModelAsset")
pub fn import_as_model_asset(
  self: Instance(BaseImportData(RootImportData)),
) -> Bool

/// Sets the `ImportAsModelAsset` property of `RootImportData`.
@external(javascript, "roblox:set", "ImportAsModelAsset")
pub fn set_import_as_model_asset(
  self: Instance(BaseImportData(RootImportData)),
  value value: Bool,
) -> Nil

/// Reads the `ImportAsPackage` property of `RootImportData`.
@external(javascript, "roblox:get", "ImportAsPackage")
pub fn import_as_package(self: Instance(BaseImportData(RootImportData))) -> Bool

/// Sets the `ImportAsPackage` property of `RootImportData`.
@external(javascript, "roblox:set", "ImportAsPackage")
pub fn set_import_as_package(
  self: Instance(BaseImportData(RootImportData)),
  value value: Bool,
) -> Nil

/// Reads the `InsertInWorkspace` property of `RootImportData`.
@external(javascript, "roblox:get", "InsertInWorkspace")
pub fn insert_in_workspace(
  self: Instance(BaseImportData(RootImportData)),
) -> Bool

/// Sets the `InsertInWorkspace` property of `RootImportData`.
@external(javascript, "roblox:set", "InsertInWorkspace")
pub fn set_insert_in_workspace(
  self: Instance(BaseImportData(RootImportData)),
  value value: Bool,
) -> Nil

/// Reads the `InsertWithScenePosition` property of `RootImportData`.
@external(javascript, "roblox:get", "InsertWithScenePosition")
pub fn insert_with_scene_position(
  self: Instance(BaseImportData(RootImportData)),
) -> Bool

/// Sets the `InsertWithScenePosition` property of `RootImportData`.
@external(javascript, "roblox:set", "InsertWithScenePosition")
pub fn set_insert_with_scene_position(
  self: Instance(BaseImportData(RootImportData)),
  value value: Bool,
) -> Nil

/// Reads the `InvertNegativeFaces` property of `RootImportData`.
@external(javascript, "roblox:get", "InvertNegativeFaces")
pub fn invert_negative_faces(
  self: Instance(BaseImportData(RootImportData)),
) -> Bool

/// Sets the `InvertNegativeFaces` property of `RootImportData`.
@external(javascript, "roblox:set", "InvertNegativeFaces")
pub fn set_invert_negative_faces(
  self: Instance(BaseImportData(RootImportData)),
  value value: Bool,
) -> Nil

/// Reads the `KeepZeroInfluenceBones` property of `RootImportData`.
@external(javascript, "roblox:get", "KeepZeroInfluenceBones")
pub fn keep_zero_influence_bones(
  self: Instance(BaseImportData(RootImportData)),
) -> Bool

/// Sets the `KeepZeroInfluenceBones` property of `RootImportData`.
@external(javascript, "roblox:set", "KeepZeroInfluenceBones")
pub fn set_keep_zero_influence_bones(
  self: Instance(BaseImportData(RootImportData)),
  value value: Bool,
) -> Nil

/// Reads the `MergeMeshes` property of `RootImportData`.
@external(javascript, "roblox:get", "MergeMeshes")
pub fn merge_meshes(self: Instance(BaseImportData(RootImportData))) -> Bool

/// Sets the `MergeMeshes` property of `RootImportData`.
@external(javascript, "roblox:set", "MergeMeshes")
pub fn set_merge_meshes(
  self: Instance(BaseImportData(RootImportData)),
  value value: Bool,
) -> Nil

/// Reads the `PhysicalConstraintType` property of `RootImportData`.
@external(javascript, "roblox:get", "PhysicalConstraintType")
pub fn physical_constraint_type(
  self: Instance(BaseImportData(RootImportData)),
) -> physical_constraint_type.PhysicalConstraintType

/// Sets the `PhysicalConstraintType` property of `RootImportData`.
@external(javascript, "roblox:set", "PhysicalConstraintType")
pub fn set_physical_constraint_type(
  self: Instance(BaseImportData(RootImportData)),
  value value: physical_constraint_type.PhysicalConstraintType,
) -> Nil

/// Reads the `PolygonCount` property of `RootImportData`.
@external(javascript, "roblox:get", "PolygonCount")
pub fn polygon_count(self: Instance(BaseImportData(RootImportData))) -> Float

/// Reads the `PreferredUploadId` property of `RootImportData`.
@external(javascript, "roblox:get", "PreferredUploadId")
pub fn preferred_upload_id(
  self: Instance(BaseImportData(RootImportData)),
) -> Int

/// Sets the `PreferredUploadId` property of `RootImportData`.
@external(javascript, "roblox:set", "PreferredUploadId")
pub fn set_preferred_upload_id(
  self: Instance(BaseImportData(RootImportData)),
  value value: Int,
) -> Nil

/// Reads the `RestPose` property of `RootImportData`.
@external(javascript, "roblox:get", "RestPose")
pub fn rest_pose(
  self: Instance(BaseImportData(RootImportData)),
) -> rest_pose.RestPose

/// Sets the `RestPose` property of `RootImportData`.
@external(javascript, "roblox:set", "RestPose")
pub fn set_rest_pose(
  self: Instance(BaseImportData(RootImportData)),
  value value: rest_pose.RestPose,
) -> Nil

/// Reads the `RigScale` property of `RootImportData`.
@external(javascript, "roblox:get", "RigScale")
pub fn rig_scale(
  self: Instance(BaseImportData(RootImportData)),
) -> rig_scale.RigScale

/// Sets the `RigScale` property of `RootImportData`.
@external(javascript, "roblox:set", "RigScale")
pub fn set_rig_scale(
  self: Instance(BaseImportData(RootImportData)),
  value value: rig_scale.RigScale,
) -> Nil

/// Reads the `RigType` property of `RootImportData`.
@external(javascript, "roblox:get", "RigType")
pub fn rig_type(
  self: Instance(BaseImportData(RootImportData)),
) -> rig_type.RigType

/// Sets the `RigType` property of `RootImportData`.
@external(javascript, "roblox:set", "RigType")
pub fn set_rig_type(
  self: Instance(BaseImportData(RootImportData)),
  value value: rig_type.RigType,
) -> Nil

/// Reads the `RigVisualization` property of `RootImportData`.
@external(javascript, "roblox:get", "RigVisualization")
pub fn rig_visualization(self: Instance(BaseImportData(RootImportData))) -> Bool

/// Sets the `RigVisualization` property of `RootImportData`.
@external(javascript, "roblox:set", "RigVisualization")
pub fn set_rig_visualization(
  self: Instance(BaseImportData(RootImportData)),
  value value: Bool,
) -> Nil

/// Reads the `ScaleFactor` property of `RootImportData`.
@external(javascript, "roblox:get", "ScaleFactor")
pub fn scale_factor(self: Instance(BaseImportData(RootImportData))) -> Float

/// Sets the `ScaleFactor` property of `RootImportData`.
@external(javascript, "roblox:set", "ScaleFactor")
pub fn set_scale_factor(
  self: Instance(BaseImportData(RootImportData)),
  value value: Float,
) -> Nil

/// Reads the `ScaleUnit` property of `RootImportData`.
@external(javascript, "roblox:get", "ScaleUnit")
pub fn scale_unit(
  self: Instance(BaseImportData(RootImportData)),
) -> mesh_scale_unit.MeshScaleUnit

/// Sets the `ScaleUnit` property of `RootImportData`.
@external(javascript, "roblox:set", "ScaleUnit")
pub fn set_scale_unit(
  self: Instance(BaseImportData(RootImportData)),
  value value: mesh_scale_unit.MeshScaleUnit,
) -> Nil

/// Reads the `UseSceneOriginAsPivot` property of `RootImportData`.
@external(javascript, "roblox:get", "UseSceneOriginAsPivot")
pub fn use_scene_origin_as_pivot(
  self: Instance(BaseImportData(RootImportData)),
) -> Bool

/// Sets the `UseSceneOriginAsPivot` property of `RootImportData`.
@external(javascript, "roblox:set", "UseSceneOriginAsPivot")
pub fn set_use_scene_origin_as_pivot(
  self: Instance(BaseImportData(RootImportData)),
  value value: Bool,
) -> Nil

/// Reads the `UsesCages` property of `RootImportData`.
@external(javascript, "roblox:get", "UsesCages")
pub fn uses_cages(self: Instance(BaseImportData(RootImportData))) -> Bool

/// Sets the `UsesCages` property of `RootImportData`.
@external(javascript, "roblox:set", "UsesCages")
pub fn set_uses_cages(
  self: Instance(BaseImportData(RootImportData)),
  value value: Bool,
) -> Nil

/// Reads the `VersionedAssetId` property of `RootImportData`.
@external(javascript, "roblox:get", "VersionedAssetId")
pub fn versioned_asset_id(self: Instance(BaseImportData(RootImportData))) -> Int

/// Sets the `VersionedAssetId` property of `RootImportData`.
@external(javascript, "roblox:set", "VersionedAssetId")
pub fn set_versioned_asset_id(
  self: Instance(BaseImportData(RootImportData)),
  value value: Int,
) -> Nil

/// Reads the `WorldForward` property of `RootImportData`.
@external(javascript, "roblox:get", "WorldForward")
pub fn world_forward(
  self: Instance(BaseImportData(RootImportData)),
) -> normal_id.NormalId

/// Sets the `WorldForward` property of `RootImportData`.
@external(javascript, "roblox:set", "WorldForward")
pub fn set_world_forward(
  self: Instance(BaseImportData(RootImportData)),
  value value: normal_id.NormalId,
) -> Nil

/// Reads the `WorldUp` property of `RootImportData`.
@external(javascript, "roblox:get", "WorldUp")
pub fn world_up(
  self: Instance(BaseImportData(RootImportData)),
) -> normal_id.NormalId

/// Sets the `WorldUp` property of `RootImportData`.
@external(javascript, "roblox:set", "WorldUp")
pub fn set_world_up(
  self: Instance(BaseImportData(RootImportData)),
  value value: normal_id.NormalId,
) -> Nil
