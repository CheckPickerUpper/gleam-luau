import gleam/option.{type Option}
import roblox/enums/accessory_type
import roblox/enums/avatar_asset_type
import roblox/enums/avatar_item_type
import roblox/enums/avatar_prompt_result
import roblox/enums/humanoid_rig_type
import roblox/enums/outfit_source
import roblox/enums/outfit_type
import roblox/types.{
  type Array, type AvatarEditorService, type CatalogPages,
  type CatalogSearchParams, type ClassToken, type Connection,
  type HumanoidDescription, type Instance, type InventoryPages, type OutfitPages,
  type Pages, type Variant, type Yield,
}

/// Class token for narrowing values to `AvatarEditorService`.
pub fn class() -> ClassToken(Instance(AvatarEditorService)) {
  types.class_token("AvatarEditorService")
}

/// Returns the `AvatarEditorService` singleton service.
@external(javascript, "roblox:service", "AvatarEditorService")
pub fn service() -> Instance(AvatarEditorService)

/// Calls `AvatarEditorService:GetAccessoryType`.
@external(javascript, "roblox:method", "GetAccessoryType")
pub fn get_accessory_type(
  self: Instance(AvatarEditorService),
  avatar_asset_type avatar_asset_type: avatar_asset_type.AvatarAssetType,
) -> accessory_type.AccessoryType

/// Calls `AvatarEditorService:PromptAllowInventoryReadAccess`.
@external(javascript, "roblox:method", "PromptAllowInventoryReadAccess")
pub fn prompt_allow_inventory_read_access(
  self: Instance(AvatarEditorService),
) -> Nil

/// Calls `AvatarEditorService:PromptCreateOutfit`.
@external(javascript, "roblox:method", "PromptCreateOutfit")
pub fn prompt_create_outfit(
  self: Instance(AvatarEditorService),
  outfit outfit: Instance(HumanoidDescription),
  rig_type rig_type: humanoid_rig_type.HumanoidRigType,
  outfit_options outfit_options: Variant,
  outfit_type outfit_type: Variant,
) -> Nil

/// Calls `AvatarEditorService:PromptDeleteOutfit`.
@external(javascript, "roblox:method", "PromptDeleteOutfit")
pub fn prompt_delete_outfit(
  self: Instance(AvatarEditorService),
  outfit_id outfit_id: Int,
) -> Nil

/// Calls `AvatarEditorService:PromptRenameOutfit`.
@external(javascript, "roblox:method", "PromptRenameOutfit")
pub fn prompt_rename_outfit(
  self: Instance(AvatarEditorService),
  outfit_id outfit_id: Int,
) -> Nil

/// Calls `AvatarEditorService:PromptSaveAvatar`.
@external(javascript, "roblox:method", "PromptSaveAvatar")
pub fn prompt_save_avatar(
  self: Instance(AvatarEditorService),
  humanoid_description humanoid_description: Instance(HumanoidDescription),
  rig_type rig_type: humanoid_rig_type.HumanoidRigType,
) -> Nil

/// Calls `AvatarEditorService:PromptSetFavorite`.
@external(javascript, "roblox:method", "PromptSetFavorite")
pub fn prompt_set_favorite(
  self: Instance(AvatarEditorService),
  item_id item_id: Int,
  item_type item_type: avatar_item_type.AvatarItemType,
  should_favorite should_favorite: Bool,
) -> Nil

/// Calls `AvatarEditorService:PromptUpdateOutfit`.
@external(javascript, "roblox:method", "PromptUpdateOutfit")
pub fn prompt_update_outfit(
  self: Instance(AvatarEditorService),
  outfit_id outfit_id: Int,
  updated_outfit updated_outfit: Instance(HumanoidDescription),
  rig_type rig_type: humanoid_rig_type.HumanoidRigType,
) -> Nil

/// Calls `AvatarEditorService:CheckApplyDefaultClothingAsync`.
@external(javascript, "roblox:yield_method_option", "CheckApplyDefaultClothingAsync")
pub fn check_apply_default_clothing_async(
  self: Instance(AvatarEditorService),
  humanoid_description humanoid_description: Instance(HumanoidDescription),
  yield yield: Yield,
) -> Option(Instance(HumanoidDescription))

/// Calls `AvatarEditorService:ConformToAvatarRulesAsync`.
@external(javascript, "roblox:yield_method_option", "ConformToAvatarRulesAsync")
pub fn conform_to_avatar_rules_async(
  self: Instance(AvatarEditorService),
  humanoid_description humanoid_description: Instance(HumanoidDescription),
  yield yield: Yield,
) -> Option(Instance(HumanoidDescription))

/// Calls `AvatarEditorService:GetAvatarRulesAsync`.
@external(javascript, "roblox:yield_method", "GetAvatarRulesAsync")
pub fn get_avatar_rules_async(
  self: Instance(AvatarEditorService),
  yield yield: Yield,
) -> Variant

/// Calls `AvatarEditorService:GetBatchItemDetailsAsync`.
@external(javascript, "roblox:yield_method_array", "GetBatchItemDetailsAsync")
pub fn get_batch_item_details_async(
  self: Instance(AvatarEditorService),
  item_ids item_ids: Array(Variant),
  item_type item_type: avatar_item_type.AvatarItemType,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `AvatarEditorService:GetBundlesByAssetIdAsync`.
@external(javascript, "roblox:yield_method_option", "GetBundlesByAssetIdAsync")
pub fn get_bundles_by_asset_id_async(
  self: Instance(AvatarEditorService),
  asset_id asset_id: Int,
  limit limit: Int,
  yield yield: Yield,
) -> Option(Instance(Pages(CatalogPages)))

/// Calls `AvatarEditorService:GetFavoriteAsync`.
@external(javascript, "roblox:yield_method", "GetFavoriteAsync")
pub fn get_favorite_async(
  self: Instance(AvatarEditorService),
  item_id item_id: Int,
  item_type item_type: avatar_item_type.AvatarItemType,
  yield yield: Yield,
) -> Bool

/// Calls `AvatarEditorService:GetHeadShapesAsync`.
@external(javascript, "roblox:yield_method_array", "GetHeadShapesAsync")
pub fn get_head_shapes_async(
  self: Instance(AvatarEditorService),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `AvatarEditorService:GetInventoryAsync`.
@external(javascript, "roblox:yield_method_option", "GetInventoryAsync")
pub fn get_inventory_async(
  self: Instance(AvatarEditorService),
  asset_types asset_types: Array(Variant),
  yield yield: Yield,
) -> Option(Instance(Pages(InventoryPages)))

/// Calls `AvatarEditorService:GetItemDetailsAsync`.
@external(javascript, "roblox:yield_method", "GetItemDetailsAsync")
pub fn get_item_details_async(
  self: Instance(AvatarEditorService),
  item_id item_id: Int,
  item_type item_type: avatar_item_type.AvatarItemType,
  yield yield: Yield,
) -> Variant

/// Calls `AvatarEditorService:GetOutfitDetailsAsync`.
@external(javascript, "roblox:yield_method", "GetOutfitDetailsAsync")
pub fn get_outfit_details_async(
  self: Instance(AvatarEditorService),
  outfit_id outfit_id: Int,
  yield yield: Yield,
) -> Variant

/// Calls `AvatarEditorService:GetOutfitsAsync`.
@external(javascript, "roblox:yield_method_option", "GetOutfitsAsync")
pub fn get_outfits_async(
  self: Instance(AvatarEditorService),
  outfit_source outfit_source: outfit_source.OutfitSource,
  outfit_type outfit_type: outfit_type.OutfitType,
  yield yield: Yield,
) -> Option(Instance(Pages(OutfitPages)))

/// Calls `AvatarEditorService:GetRecommendedAssetsAsync`.
@external(javascript, "roblox:yield_method_array", "GetRecommendedAssetsAsync")
pub fn get_recommended_assets_async(
  self: Instance(AvatarEditorService),
  asset_type asset_type: avatar_asset_type.AvatarAssetType,
  context_asset_id context_asset_id: Int,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `AvatarEditorService:GetRecommendedBundlesAsync`.
@external(javascript, "roblox:yield_method_array", "GetRecommendedBundlesAsync")
pub fn get_recommended_bundles_async(
  self: Instance(AvatarEditorService),
  bundle_id bundle_id: Int,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `AvatarEditorService:SearchCatalogAsync`.
@external(javascript, "roblox:yield_method_option", "SearchCatalogAsync")
pub fn search_catalog_async(
  self: Instance(AvatarEditorService),
  search_parameters search_parameters: CatalogSearchParams,
  yield yield: Yield,
) -> Option(Instance(Pages(CatalogPages)))

/// Connects to the `AvatarEditorService.PromptAllowInventoryReadAccessCompleted` event.
@external(javascript, "roblox:event_connect", "PromptAllowInventoryReadAccessCompleted")
pub fn on_prompt_allow_inventory_read_access_completed(
  self: Instance(AvatarEditorService),
  notify: fn(avatar_prompt_result.AvatarPromptResult) -> Nil,
) -> Connection

/// Connects once to the `AvatarEditorService.PromptAllowInventoryReadAccessCompleted` event.
@external(javascript, "roblox:event_once", "PromptAllowInventoryReadAccessCompleted")
pub fn once_prompt_allow_inventory_read_access_completed(
  self: Instance(AvatarEditorService),
  notify: fn(avatar_prompt_result.AvatarPromptResult) -> Nil,
) -> Connection

/// Yields until `AvatarEditorService.PromptAllowInventoryReadAccessCompleted` fires.
@external(javascript, "roblox:event_wait", "PromptAllowInventoryReadAccessCompleted")
pub fn wait_prompt_allow_inventory_read_access_completed(
  self: Instance(AvatarEditorService),
  yield: Yield,
) -> avatar_prompt_result.AvatarPromptResult

/// Connects to the `AvatarEditorService.PromptCreateOutfitCompleted` event.
@external(javascript, "roblox:event_connect", "PromptCreateOutfitCompleted")
pub fn on_prompt_create_outfit_completed(
  self: Instance(AvatarEditorService),
  notify: fn(avatar_prompt_result.AvatarPromptResult, Variant) -> Nil,
) -> Connection

/// Connects once to the `AvatarEditorService.PromptCreateOutfitCompleted` event.
@external(javascript, "roblox:event_once", "PromptCreateOutfitCompleted")
pub fn once_prompt_create_outfit_completed(
  self: Instance(AvatarEditorService),
  notify: fn(avatar_prompt_result.AvatarPromptResult, Variant) -> Nil,
) -> Connection

/// Yields until `AvatarEditorService.PromptCreateOutfitCompleted` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptCreateOutfitCompleted")
pub fn wait_prompt_create_outfit_completed(
  self: Instance(AvatarEditorService),
  yield: Yield,
) -> #(avatar_prompt_result.AvatarPromptResult, Variant)

/// Connects to the `AvatarEditorService.PromptDeleteOutfitCompleted` event.
@external(javascript, "roblox:event_connect", "PromptDeleteOutfitCompleted")
pub fn on_prompt_delete_outfit_completed(
  self: Instance(AvatarEditorService),
  notify: fn(avatar_prompt_result.AvatarPromptResult) -> Nil,
) -> Connection

/// Connects once to the `AvatarEditorService.PromptDeleteOutfitCompleted` event.
@external(javascript, "roblox:event_once", "PromptDeleteOutfitCompleted")
pub fn once_prompt_delete_outfit_completed(
  self: Instance(AvatarEditorService),
  notify: fn(avatar_prompt_result.AvatarPromptResult) -> Nil,
) -> Connection

/// Yields until `AvatarEditorService.PromptDeleteOutfitCompleted` fires.
@external(javascript, "roblox:event_wait", "PromptDeleteOutfitCompleted")
pub fn wait_prompt_delete_outfit_completed(
  self: Instance(AvatarEditorService),
  yield: Yield,
) -> avatar_prompt_result.AvatarPromptResult

/// Connects to the `AvatarEditorService.PromptRenameOutfitCompleted` event.
@external(javascript, "roblox:event_connect", "PromptRenameOutfitCompleted")
pub fn on_prompt_rename_outfit_completed(
  self: Instance(AvatarEditorService),
  notify: fn(avatar_prompt_result.AvatarPromptResult) -> Nil,
) -> Connection

/// Connects once to the `AvatarEditorService.PromptRenameOutfitCompleted` event.
@external(javascript, "roblox:event_once", "PromptRenameOutfitCompleted")
pub fn once_prompt_rename_outfit_completed(
  self: Instance(AvatarEditorService),
  notify: fn(avatar_prompt_result.AvatarPromptResult) -> Nil,
) -> Connection

/// Yields until `AvatarEditorService.PromptRenameOutfitCompleted` fires.
@external(javascript, "roblox:event_wait", "PromptRenameOutfitCompleted")
pub fn wait_prompt_rename_outfit_completed(
  self: Instance(AvatarEditorService),
  yield: Yield,
) -> avatar_prompt_result.AvatarPromptResult

/// Connects to the `AvatarEditorService.PromptSaveAvatarCompleted` event.
@external(javascript, "roblox:event_connect", "PromptSaveAvatarCompleted")
pub fn on_prompt_save_avatar_completed(
  self: Instance(AvatarEditorService),
  notify: fn(
    avatar_prompt_result.AvatarPromptResult,
    Instance(HumanoidDescription),
  ) -> Nil,
) -> Connection

/// Connects once to the `AvatarEditorService.PromptSaveAvatarCompleted` event.
@external(javascript, "roblox:event_once", "PromptSaveAvatarCompleted")
pub fn once_prompt_save_avatar_completed(
  self: Instance(AvatarEditorService),
  notify: fn(
    avatar_prompt_result.AvatarPromptResult,
    Instance(HumanoidDescription),
  ) -> Nil,
) -> Connection

/// Yields until `AvatarEditorService.PromptSaveAvatarCompleted` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptSaveAvatarCompleted")
pub fn wait_prompt_save_avatar_completed(
  self: Instance(AvatarEditorService),
  yield: Yield,
) -> #(avatar_prompt_result.AvatarPromptResult, Instance(HumanoidDescription))

/// Connects to the `AvatarEditorService.PromptSetFavoriteCompleted` event.
@external(javascript, "roblox:event_connect", "PromptSetFavoriteCompleted")
pub fn on_prompt_set_favorite_completed(
  self: Instance(AvatarEditorService),
  notify: fn(avatar_prompt_result.AvatarPromptResult) -> Nil,
) -> Connection

/// Connects once to the `AvatarEditorService.PromptSetFavoriteCompleted` event.
@external(javascript, "roblox:event_once", "PromptSetFavoriteCompleted")
pub fn once_prompt_set_favorite_completed(
  self: Instance(AvatarEditorService),
  notify: fn(avatar_prompt_result.AvatarPromptResult) -> Nil,
) -> Connection

/// Yields until `AvatarEditorService.PromptSetFavoriteCompleted` fires.
@external(javascript, "roblox:event_wait", "PromptSetFavoriteCompleted")
pub fn wait_prompt_set_favorite_completed(
  self: Instance(AvatarEditorService),
  yield: Yield,
) -> avatar_prompt_result.AvatarPromptResult

/// Connects to the `AvatarEditorService.PromptUpdateOutfitCompleted` event.
@external(javascript, "roblox:event_connect", "PromptUpdateOutfitCompleted")
pub fn on_prompt_update_outfit_completed(
  self: Instance(AvatarEditorService),
  notify: fn(avatar_prompt_result.AvatarPromptResult) -> Nil,
) -> Connection

/// Connects once to the `AvatarEditorService.PromptUpdateOutfitCompleted` event.
@external(javascript, "roblox:event_once", "PromptUpdateOutfitCompleted")
pub fn once_prompt_update_outfit_completed(
  self: Instance(AvatarEditorService),
  notify: fn(avatar_prompt_result.AvatarPromptResult) -> Nil,
) -> Connection

/// Yields until `AvatarEditorService.PromptUpdateOutfitCompleted` fires.
@external(javascript, "roblox:event_wait", "PromptUpdateOutfitCompleted")
pub fn wait_prompt_update_outfit_completed(
  self: Instance(AvatarEditorService),
  yield: Yield,
) -> avatar_prompt_result.AvatarPromptResult
