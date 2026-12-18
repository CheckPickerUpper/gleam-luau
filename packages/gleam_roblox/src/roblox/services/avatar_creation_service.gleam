import gleam/option.{type Option}
import roblox/enums/accessory_type
import roblox/enums/avatar_asset_type
import roblox/enums/body_part
import roblox/enums/moderation_status
import roblox/enums/outfit_type
import roblox/types.{
  type Array, type AvatarCreationService, type ClassToken, type Color3,
  type Connection, type EditableImage, type HumanoidDescription, type Instance,
  type LuauFunction, type Model, type PVInstance, type Player, type Variant,
  type Yield,
}

/// Class token for narrowing values to `AvatarCreationService`.
pub fn class() -> ClassToken(Instance(AvatarCreationService)) {
  types.class_token("AvatarCreationService")
}

/// Returns the `AvatarCreationService` singleton service.
@external(javascript, "roblox:service", "AvatarCreationService")
pub fn service() -> Instance(AvatarCreationService)

/// Calls `AvatarCreationService:ClearMockSelfieInput`.
@external(javascript, "roblox:method", "ClearMockSelfieInput")
pub fn clear_mock_selfie_input(self: Instance(AvatarCreationService)) -> Nil

/// Calls `AvatarCreationService:GetValidationRules`.
@external(javascript, "roblox:method", "GetValidationRules")
pub fn get_validation_rules(self: Instance(AvatarCreationService)) -> Variant

/// Calls `AvatarCreationService:SetMockSelfieInput`.
@external(javascript, "roblox:method", "SetMockSelfieInput")
pub fn set_mock_selfie_input(
  self: Instance(AvatarCreationService),
  mock_image mock_image: EditableImage,
) -> Nil

/// Calls `AvatarCreationService:AutoSetupAvatarAsync`.
@external(javascript, "roblox:yield_method", "AutoSetupAvatarAsync")
pub fn auto_setup_avatar_async(
  self: Instance(AvatarCreationService),
  player player: Instance(Player),
  auto_setup_params auto_setup_params: Variant,
  progress_callback progress_callback: Option(LuauFunction),
  yield yield: Yield,
) -> String

/// Calls `AvatarCreationService:GenerateAvatar2DPreviewAsync`.
@external(javascript, "roblox:yield_method", "GenerateAvatar2DPreviewAsync")
pub fn generate_avatar_2d_preview_async(
  self: Instance(AvatarCreationService),
  avatar_generation_2d_preview_params avatar_generation_2d_preview_params: Variant,
  progress_callback progress_callback: Option(LuauFunction),
  yield yield: Yield,
) -> String

/// Calls `AvatarCreationService:GenerateAvatarAsync`.
@external(javascript, "roblox:yield_method", "GenerateAvatarAsync")
pub fn generate_avatar_async(
  self: Instance(AvatarCreationService),
  avatar_generation_params avatar_generation_params: Variant,
  progress_callback progress_callback: Option(LuauFunction),
  yield yield: Yield,
) -> String

/// Calls `AvatarCreationService:GetBatchTokenDetailsAsync`.
@external(javascript, "roblox:yield_method_array", "GetBatchTokenDetailsAsync")
pub fn get_batch_token_details_async(
  self: Instance(AvatarCreationService),
  token_ids token_ids: Array(Variant),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `AvatarCreationService:LoadAvatar2DPreviewAsync`.
@external(javascript, "roblox:yield_method_option", "LoadAvatar2DPreviewAsync")
pub fn load_avatar_2d_preview_async(
  self: Instance(AvatarCreationService),
  preview_id preview_id: String,
  yield yield: Yield,
) -> Option(EditableImage)

/// Calls `AvatarCreationService:LoadGeneratedAvatarAsync`.
@external(javascript, "roblox:yield_method_option", "LoadGeneratedAvatarAsync")
pub fn load_generated_avatar_async(
  self: Instance(AvatarCreationService),
  generation_id generation_id: String,
  yield yield: Yield,
) -> Option(Instance(HumanoidDescription))

/// Calls `AvatarCreationService:PrepareAvatarForPreviewAsync`.
@external(javascript, "roblox:yield_method", "PrepareAvatarForPreviewAsync")
pub fn prepare_avatar_for_preview_async(
  self: Instance(AvatarCreationService),
  humanoid_model humanoid_model: Instance(PVInstance(Model(sub_1))),
  yield yield: Yield,
) -> Nil

/// Calls `AvatarCreationService:PromptCreateAvatarAssetAsync`.
@external(javascript, "roblox:yield_method", "PromptCreateAvatarAssetAsync")
pub fn prompt_create_avatar_asset_async(
  self: Instance(AvatarCreationService),
  token_id token_id: String,
  player player: Instance(Player),
  asset_instance asset_instance: Instance(sub_1),
  asset_type asset_type: avatar_asset_type.AvatarAssetType,
  yield yield: Yield,
) -> Variant

/// Calls `AvatarCreationService:PromptCreateAvatarAsync`.
@external(javascript, "roblox:yield_method", "PromptCreateAvatarAsync")
pub fn prompt_create_avatar_async(
  self: Instance(AvatarCreationService),
  token_id token_id: String,
  player player: Instance(Player),
  humanoid_description humanoid_description: Instance(HumanoidDescription),
  yield yield: Yield,
) -> Variant

/// Calls `AvatarCreationService:PromptCreateMakeupAsync`.
@external(javascript, "roblox:yield_method", "PromptCreateMakeupAsync")
pub fn prompt_create_makeup_async(
  self: Instance(AvatarCreationService),
  player player: Instance(Player),
  makeup_asset_entries makeup_asset_entries: Array(Variant),
  thumbnail_head_color thumbnail_head_color: Option(Color3),
  yield yield: Yield,
) -> Variant

/// Calls `AvatarCreationService:PromptSelectAvatarGenerationImageAsync`.
@external(javascript, "roblox:yield_method", "PromptSelectAvatarGenerationImageAsync")
pub fn prompt_select_avatar_generation_image_async(
  self: Instance(AvatarCreationService),
  player player: Instance(Player),
  yield yield: Yield,
) -> String

/// Calls `AvatarCreationService:RequestAvatarGenerationSessionAsync`.
@external(javascript, "roblox:yield_method", "RequestAvatarGenerationSessionAsync")
pub fn request_avatar_generation_session_async(
  self: Instance(AvatarCreationService),
  player player: Instance(Player),
  callback callback: LuauFunction,
  yield yield: Yield,
) -> Variant

/// Calls `AvatarCreationService:ValidateUGCAccessoryAsync`.
@external(javascript, "roblox:yield_method", "ValidateUGCAccessoryAsync")
pub fn validate_ugc_accessory_async(
  self: Instance(AvatarCreationService),
  player player: Instance(Player),
  accessory accessory: Instance(sub_1),
  accessory_type accessory_type: accessory_type.AccessoryType,
  yield yield: Yield,
) -> Variant

/// Calls `AvatarCreationService:ValidateUGCBodyPartAsync`.
@external(javascript, "roblox:yield_method", "ValidateUGCBodyPartAsync")
pub fn validate_ugc_body_part_async(
  self: Instance(AvatarCreationService),
  player player: Instance(Player),
  instance instance: Instance(sub_1),
  body_part body_part: body_part.BodyPart,
  yield yield: Yield,
) -> Variant

/// Calls `AvatarCreationService:ValidateUGCFullBodyAsync`.
@external(javascript, "roblox:yield_method", "ValidateUGCFullBodyAsync")
pub fn validate_ugc_full_body_async(
  self: Instance(AvatarCreationService),
  player player: Instance(Player),
  humanoid_description humanoid_description: Instance(HumanoidDescription),
  yield yield: Yield,
) -> Variant

/// Connects to the `AvatarCreationService.AvatarAssetModerationCompleted` event.
@external(javascript, "roblox:event_connect", "AvatarAssetModerationCompleted")
pub fn on_avatar_asset_moderation_completed(
  self: Instance(AvatarCreationService),
  notify: fn(Int, moderation_status.ModerationStatus) -> Nil,
) -> Connection

/// Connects once to the `AvatarCreationService.AvatarAssetModerationCompleted` event.
@external(javascript, "roblox:event_once", "AvatarAssetModerationCompleted")
pub fn once_avatar_asset_moderation_completed(
  self: Instance(AvatarCreationService),
  notify: fn(Int, moderation_status.ModerationStatus) -> Nil,
) -> Connection

/// Yields until `AvatarCreationService.AvatarAssetModerationCompleted` fires.
@external(javascript, "roblox:event_wait_tuple", "AvatarAssetModerationCompleted")
pub fn wait_avatar_asset_moderation_completed(
  self: Instance(AvatarCreationService),
  yield: Yield,
) -> #(Int, moderation_status.ModerationStatus)

/// Connects to the `AvatarCreationService.AvatarModerationCompleted` event.
@external(javascript, "roblox:event_connect", "AvatarModerationCompleted")
pub fn on_avatar_moderation_completed(
  self: Instance(AvatarCreationService),
  notify: fn(Int, moderation_status.ModerationStatus) -> Nil,
) -> Connection

/// Connects once to the `AvatarCreationService.AvatarModerationCompleted` event.
@external(javascript, "roblox:event_once", "AvatarModerationCompleted")
pub fn once_avatar_moderation_completed(
  self: Instance(AvatarCreationService),
  notify: fn(Int, moderation_status.ModerationStatus) -> Nil,
) -> Connection

/// Yields until `AvatarCreationService.AvatarModerationCompleted` fires.
@external(javascript, "roblox:event_wait_tuple", "AvatarModerationCompleted")
pub fn wait_avatar_moderation_completed(
  self: Instance(AvatarCreationService),
  yield: Yield,
) -> #(Int, moderation_status.ModerationStatus)

/// Connects to the `AvatarCreationService.AvatarOutfitModerationCompleted` event.
@external(javascript, "roblox:event_connect", "AvatarOutfitModerationCompleted")
pub fn on_avatar_outfit_moderation_completed(
  self: Instance(AvatarCreationService),
  notify: fn(Int, moderation_status.ModerationStatus, outfit_type.OutfitType) ->
    Nil,
) -> Connection

/// Connects once to the `AvatarCreationService.AvatarOutfitModerationCompleted` event.
@external(javascript, "roblox:event_once", "AvatarOutfitModerationCompleted")
pub fn once_avatar_outfit_moderation_completed(
  self: Instance(AvatarCreationService),
  notify: fn(Int, moderation_status.ModerationStatus, outfit_type.OutfitType) ->
    Nil,
) -> Connection

/// Yields until `AvatarCreationService.AvatarOutfitModerationCompleted` fires.
@external(javascript, "roblox:event_wait_tuple", "AvatarOutfitModerationCompleted")
pub fn wait_avatar_outfit_moderation_completed(
  self: Instance(AvatarCreationService),
  yield: Yield,
) -> #(Int, moderation_status.ModerationStatus, outfit_type.OutfitType)
