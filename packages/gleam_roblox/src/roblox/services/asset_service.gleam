import gleam/option.{type Option}
import roblox/enums/asset_type
import roblox/types.{
  type Array, type AssetService, type AudioPages, type AudioSearchParams,
  type BasePart, type ClassToken, type Content, type Decal, type EditableImage,
  type EditableMesh, type FaceInstance, type Instance, type LuauFunction,
  type MeshPart, type Object, type PVInstance, type Pages, type Player,
  type SurfaceAppearance, type Texture, type TriangleMeshPart, type Unknown,
  type Variant, type Yield,
}

/// Class token for narrowing values to `AssetService`.
pub fn class() -> ClassToken(Instance(AssetService)) {
  types.class_token("AssetService")
}

/// Returns the `AssetService` singleton service.
@external(javascript, "roblox:service", "AssetService")
pub fn service() -> Instance(AssetService)

/// Calls `AssetService:CreateEditableImage`.
@external(javascript, "roblox:method_option", "CreateEditableImage")
pub fn create_editable_image(
  self: Instance(AssetService),
  editable_image_options editable_image_options: Option(Variant),
) -> Option(EditableImage)

/// Calls `AssetService:CreateEditableMesh`.
@external(javascript, "roblox:method_option", "CreateEditableMesh")
pub fn create_editable_mesh(
  self: Instance(AssetService),
  editable_mesh_options editable_mesh_options: Option(Variant),
) -> Option(EditableMesh)

/// Calls `AssetService:GetComposedDecalLayers`.
@external(javascript, "roblox:method_array", "GetComposedDecalLayers")
pub fn get_composed_decal_layers(
  self: Instance(AssetService),
  decal decal: Instance(FaceInstance(Decal(sub_1))),
) -> Array(Variant)

/// Calls `AssetService:ComposeDecalAsync`.
@external(javascript, "roblox:yield_method", "ComposeDecalAsync")
pub fn compose_decal_async(
  self: Instance(AssetService),
  decal decal: Instance(FaceInstance(Decal(sub_1))),
  layers layers: Array(Variant),
  yield yield: Yield,
) -> Nil

/// Calls `AssetService:CreateAssetAsync`.
@external(javascript, "roblox:yield_method", "CreateAssetAsync")
pub fn create_asset_async(
  self: Instance(AssetService),
  object object: Object,
  asset_type asset_type: asset_type.AssetType,
  request_parameters request_parameters: Variant,
  yield yield: Yield,
) -> Variant

/// Calls `AssetService:CreateAssetVersionAsync`.
@external(javascript, "roblox:yield_method", "CreateAssetVersionAsync")
pub fn create_asset_version_async(
  self: Instance(AssetService),
  object object: Object,
  asset_type asset_type: asset_type.AssetType,
  asset_id asset_id: Int,
  request_parameters request_parameters: Variant,
  yield yield: Yield,
) -> Variant

/// Calls `AssetService:CreateDataModelContentAsync`.
@external(javascript, "roblox:yield_method", "CreateDataModelContentAsync")
pub fn create_data_model_content_async(
  self: Instance(AssetService),
  content content: Content,
  options options: Option(Variant),
  yield yield: Yield,
) -> Variant

/// Calls `AssetService:CreateDecalAsync`.
@external(javascript, "roblox:yield_method_option", "CreateDecalAsync")
pub fn create_decal_async(
  self: Instance(AssetService),
  content content: Variant,
  yield yield: Yield,
) -> Option(Instance(FaceInstance(Decal(Unknown))))

/// Calls `AssetService:CreateEditableImageAsync`.
@external(javascript, "roblox:yield_method_option", "CreateEditableImageAsync")
pub fn create_editable_image_async(
  self: Instance(AssetService),
  content content: Content,
  editable_image_options editable_image_options: Option(Variant),
  yield yield: Yield,
) -> Option(EditableImage)

/// Calls `AssetService:CreateEditableMeshAsync`.
@external(javascript, "roblox:yield_method_option", "CreateEditableMeshAsync")
pub fn create_editable_mesh_async(
  self: Instance(AssetService),
  content content: Content,
  editable_mesh_options editable_mesh_options: Option(Variant),
  yield yield: Yield,
) -> Option(EditableMesh)

/// Calls `AssetService:CreateMeshPartAsync`.
@external(javascript, "roblox:yield_method_option", "CreateMeshPartAsync")
pub fn create_mesh_part_async(
  self: Instance(AssetService),
  mesh_content mesh_content: Content,
  options options: Variant,
  yield yield: Yield,
) -> Option(Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))))

/// Calls `AssetService:CreatePlaceAsync`.
@external(javascript, "roblox:yield_method", "CreatePlaceAsync")
pub fn create_place_async(
  self: Instance(AssetService),
  place_name place_name: String,
  template_place_id template_place_id: Int,
  description description: String,
  yield yield: Yield,
) -> Int

/// Calls `AssetService:CreatePlaceInPlayerInventoryAsync`.
@external(javascript, "roblox:yield_method", "CreatePlaceInPlayerInventoryAsync")
pub fn create_place_in_player_inventory_async(
  self: Instance(AssetService),
  player player: Instance(sub_1),
  place_name place_name: String,
  template_place_id template_place_id: Int,
  description description: String,
  yield yield: Yield,
) -> Int

/// Calls `AssetService:CreateSurfaceAppearanceAsync`.
@external(javascript, "roblox:yield_method_option", "CreateSurfaceAppearanceAsync")
pub fn create_surface_appearance_async(
  self: Instance(AssetService),
  content content: Variant,
  yield yield: Yield,
) -> Option(Instance(SurfaceAppearance))

/// Calls `AssetService:CreateTextureAsync`.
@external(javascript, "roblox:yield_method_option", "CreateTextureAsync")
pub fn create_texture_async(
  self: Instance(AssetService),
  content content: Variant,
  yield yield: Yield,
) -> Option(Instance(FaceInstance(Decal(Texture))))

/// Calls `AssetService:GetAssetIdsForPackageAsync`.
@external(javascript, "roblox:yield_method_array", "GetAssetIdsForPackageAsync")
pub fn get_asset_ids_for_package_async(
  self: Instance(AssetService),
  package_asset_id package_asset_id: Int,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `AssetService:GetAudioMetadataAsync`.
@external(javascript, "roblox:yield_method_array", "GetAudioMetadataAsync")
pub fn get_audio_metadata_async(
  self: Instance(AssetService),
  id_list id_list: Array(Variant),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `AssetService:GetBundleDetailsAsync`.
@external(javascript, "roblox:yield_method", "GetBundleDetailsAsync")
pub fn get_bundle_details_async(
  self: Instance(AssetService),
  bundle_id bundle_id: Int,
  yield yield: Yield,
) -> Variant

/// Calls `AssetService:GetGamePlacesAsync`.
@external(javascript, "roblox:yield_method_option", "GetGamePlacesAsync")
pub fn get_game_places_async(
  self: Instance(AssetService),
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Calls `AssetService:GetLatestVersionUriAsync`.
@external(javascript, "roblox:yield_method", "GetLatestVersionUriAsync")
pub fn get_latest_version_uri_async(
  self: Instance(AssetService),
  asset asset: Content,
  yield yield: Yield,
) -> Content

/// Calls `AssetService:LoadAssetAsync`.
@external(javascript, "roblox:yield_method_option", "LoadAssetAsync")
pub fn load_asset_async(
  self: Instance(AssetService),
  asset_id asset_id: Int,
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Calls `AssetService:PromptCreatePlatformContentAsync`.
@external(javascript, "roblox:yield_method", "PromptCreatePlatformContentAsync")
pub fn prompt_create_platform_content_async(
  self: Instance(AssetService),
  player player: Instance(Player),
  object object: Object,
  asset_type asset_type: asset_type.AssetType,
  yield yield: Yield,
) -> Variant

/// Calls `AssetService:PromptImportAnimationClipFromVideoAsync`.
@external(javascript, "roblox:yield_method", "PromptImportAnimationClipFromVideoAsync")
pub fn prompt_import_animation_clip_from_video_async(
  self: Instance(AssetService),
  player player: Instance(Player),
  progress_callback progress_callback: LuauFunction,
  yield yield: Yield,
) -> Variant

/// Calls `AssetService:SavePlaceAsync`.
@external(javascript, "roblox:yield_method", "SavePlaceAsync")
pub fn save_place_async(
  self: Instance(AssetService),
  request_parameters request_parameters: Option(Variant),
  yield yield: Yield,
) -> Nil

/// Calls `AssetService:SearchAudioAsync`.
@external(javascript, "roblox:yield_method_option", "SearchAudioAsync")
pub fn search_audio_async(
  self: Instance(AssetService),
  search_parameters search_parameters: Instance(AudioSearchParams),
  yield yield: Yield,
) -> Option(Instance(Pages(AudioPages)))
