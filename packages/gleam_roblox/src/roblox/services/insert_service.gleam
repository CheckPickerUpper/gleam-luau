import gleam/option.{type Option}
import roblox/enums/collision_fidelity
import roblox/enums/render_fidelity
import roblox/types.{
  type Array, type BasePart, type ClassToken, type ContentId, type InsertService,
  type Instance, type MeshPart, type PVInstance, type TriangleMeshPart,
  type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `InsertService`.
pub fn class() -> ClassToken(Instance(InsertService)) {
  types.class_token("InsertService")
}

/// Returns the `InsertService` singleton service.
@external(javascript, "roblox:service", "InsertService")
pub fn service() -> Instance(InsertService)

/// Calls `InsertService:CreateMeshPartAsync`.
@external(javascript, "roblox:yield_method_option", "CreateMeshPartAsync")
pub fn create_mesh_part_async(
  self: Instance(InsertService),
  mesh_id mesh_id: ContentId,
  collision_fidelity collision_fidelity: collision_fidelity.CollisionFidelity,
  render_fidelity render_fidelity: render_fidelity.RenderFidelity,
  yield yield: Yield,
) -> Option(Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))))

/// Calls `InsertService:GetFreeDecalsAsync`.
@external(javascript, "roblox:yield_method_array", "GetFreeDecalsAsync")
pub fn get_free_decals_async(
  self: Instance(InsertService),
  search_text search_text: String,
  page_num page_num: Int,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `InsertService:GetFreeModelsAsync`.
@external(javascript, "roblox:yield_method_array", "GetFreeModelsAsync")
pub fn get_free_models_async(
  self: Instance(InsertService),
  search_text search_text: String,
  page_num page_num: Int,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `InsertService:GetLatestAssetVersionAsync`.
@external(javascript, "roblox:yield_method", "GetLatestAssetVersionAsync")
pub fn get_latest_asset_version_async(
  self: Instance(InsertService),
  asset_id asset_id: Int,
  yield yield: Yield,
) -> Int

/// Calls `InsertService:LoadAsset`.
@external(javascript, "roblox:yield_method_option", "LoadAsset")
pub fn load_asset(
  self: Instance(InsertService),
  asset_id asset_id: Int,
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Calls `InsertService:LoadAssetVersion`.
@external(javascript, "roblox:yield_method_option", "LoadAssetVersion")
pub fn load_asset_version(
  self: Instance(InsertService),
  asset_version_id asset_version_id: Int,
  yield yield: Yield,
) -> Option(Instance(Unknown))
