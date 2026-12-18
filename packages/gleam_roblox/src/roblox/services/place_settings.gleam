import roblox/enums/avatar_settings_animation_clips_mode
import roblox/enums/avatar_settings_appearance_mode
import roblox/enums/avatar_settings_custom_accessory_mode
import roblox/enums/avatar_settings_custom_clothing_mode
import roblox/enums/avatar_settings_hit_and_touch_detection_mode
import roblox/enums/game_avatar_type
import roblox/types.{
  type Array, type ClassToken, type Instance, type NumberRange,
  type PlaceSettings, type Variant,
}

/// Class token for narrowing values to `PlaceSettings`.
pub fn class() -> ClassToken(Instance(PlaceSettings)) {
  types.class_token("PlaceSettings")
}

/// Returns the `PlaceSettings` singleton service.
@external(javascript, "roblox:service", "PlaceSettings")
pub fn service() -> Instance(PlaceSettings)

/// Calls `PlaceSettings:GetActiveRollouts`.
@external(javascript, "roblox:method_array", "GetActiveRollouts")
pub fn get_active_rollouts(self: Instance(PlaceSettings)) -> Array(Variant)

/// Calls `PlaceSettings:GetAnimationClipsMode`.
@external(javascript, "roblox:method", "GetAnimationClipsMode")
pub fn get_animation_clips_mode(
  self: Instance(PlaceSettings),
) -> avatar_settings_animation_clips_mode.AvatarSettingsAnimationClipsMode

/// Calls `PlaceSettings:GetAppearanceMode`.
@external(javascript, "roblox:method", "GetAppearanceMode")
pub fn get_appearance_mode(
  self: Instance(PlaceSettings),
) -> avatar_settings_appearance_mode.AvatarSettingsAppearanceMode

/// Calls `PlaceSettings:GetAvatarType`.
@external(javascript, "roblox:method", "GetAvatarType")
pub fn get_avatar_type(
  self: Instance(PlaceSettings),
) -> game_avatar_type.GameAvatarType

/// Calls `PlaceSettings:GetCustomAccessoryMode`.
@external(javascript, "roblox:method", "GetCustomAccessoryMode")
pub fn get_custom_accessory_mode(
  self: Instance(PlaceSettings),
) -> avatar_settings_custom_accessory_mode.AvatarSettingsCustomAccessoryMode

/// Calls `PlaceSettings:GetCustomBackAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomBackAccessoryEnabled")
pub fn get_custom_back_accessory_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomBackAccessoryId`.
@external(javascript, "roblox:method", "GetCustomBackAccessoryId")
pub fn get_custom_back_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomBodyTypeScale`.
@external(javascript, "roblox:method", "GetCustomBodyTypeScale")
pub fn get_custom_body_type_scale(self: Instance(PlaceSettings)) -> NumberRange

/// Calls `PlaceSettings:GetCustomClassicPantsAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomClassicPantsAccessoryEnabled")
pub fn get_custom_classic_pants_accessory_enabled(
  self: Instance(PlaceSettings),
) -> Bool

/// Calls `PlaceSettings:GetCustomClassicPantsAccessoryId`.
@external(javascript, "roblox:method", "GetCustomClassicPantsAccessoryId")
pub fn get_custom_classic_pants_accessory_id(
  self: Instance(PlaceSettings),
) -> Int

/// Calls `PlaceSettings:GetCustomClassicShirtsAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomClassicShirtsAccessoryEnabled")
pub fn get_custom_classic_shirts_accessory_enabled(
  self: Instance(PlaceSettings),
) -> Bool

/// Calls `PlaceSettings:GetCustomClassicShirtsAccessoryId`.
@external(javascript, "roblox:method", "GetCustomClassicShirtsAccessoryId")
pub fn get_custom_classic_shirts_accessory_id(
  self: Instance(PlaceSettings),
) -> Int

/// Calls `PlaceSettings:GetCustomClassicTShirtsAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomClassicTShirtsAccessoryEnabled")
pub fn get_custom_classic_t_shirts_accessory_enabled(
  self: Instance(PlaceSettings),
) -> Bool

/// Calls `PlaceSettings:GetCustomClassicTShirtsAccessoryId`.
@external(javascript, "roblox:method", "GetCustomClassicTShirtsAccessoryId")
pub fn get_custom_classic_t_shirts_accessory_id(
  self: Instance(PlaceSettings),
) -> Int

/// Calls `PlaceSettings:GetCustomClimbAnimationEnabled`.
@external(javascript, "roblox:method", "GetCustomClimbAnimationEnabled")
pub fn get_custom_climb_animation_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomClimbAnimationId`.
@external(javascript, "roblox:method", "GetCustomClimbAnimationId")
pub fn get_custom_climb_animation_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomClothingMode`.
@external(javascript, "roblox:method", "GetCustomClothingMode")
pub fn get_custom_clothing_mode(
  self: Instance(PlaceSettings),
) -> avatar_settings_custom_clothing_mode.AvatarSettingsCustomClothingMode

/// Calls `PlaceSettings:GetCustomDressSkirtAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomDressSkirtAccessoryEnabled")
pub fn get_custom_dress_skirt_accessory_enabled(
  self: Instance(PlaceSettings),
) -> Bool

/// Calls `PlaceSettings:GetCustomDressSkirtAccessoryId`.
@external(javascript, "roblox:method", "GetCustomDressSkirtAccessoryId")
pub fn get_custom_dress_skirt_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomEyebrowEnabled`.
@external(javascript, "roblox:method", "GetCustomEyebrowEnabled")
pub fn get_custom_eyebrow_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomEyebrowId`.
@external(javascript, "roblox:method", "GetCustomEyebrowId")
pub fn get_custom_eyebrow_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomEyelashEnabled`.
@external(javascript, "roblox:method", "GetCustomEyelashEnabled")
pub fn get_custom_eyelash_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomEyelashId`.
@external(javascript, "roblox:method", "GetCustomEyelashId")
pub fn get_custom_eyelash_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomFaceAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomFaceAccessoryEnabled")
pub fn get_custom_face_accessory_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomFaceAccessoryId`.
@external(javascript, "roblox:method", "GetCustomFaceAccessoryId")
pub fn get_custom_face_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomFaceEnabled`.
@external(javascript, "roblox:method", "GetCustomFaceEnabled")
pub fn get_custom_face_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomFaceId`.
@external(javascript, "roblox:method", "GetCustomFaceId")
pub fn get_custom_face_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomFallAnimationEnabled`.
@external(javascript, "roblox:method", "GetCustomFallAnimationEnabled")
pub fn get_custom_fall_animation_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomFallAnimationId`.
@external(javascript, "roblox:method", "GetCustomFallAnimationId")
pub fn get_custom_fall_animation_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomFrontAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomFrontAccessoryEnabled")
pub fn get_custom_front_accessory_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomFrontAccessoryId`.
@external(javascript, "roblox:method", "GetCustomFrontAccessoryId")
pub fn get_custom_front_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomHairAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomHairAccessoryEnabled")
pub fn get_custom_hair_accessory_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomHairAccessoryId`.
@external(javascript, "roblox:method", "GetCustomHairAccessoryId")
pub fn get_custom_hair_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomHeadAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomHeadAccessoryEnabled")
pub fn get_custom_head_accessory_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomHeadAccessoryId`.
@external(javascript, "roblox:method", "GetCustomHeadAccessoryId")
pub fn get_custom_head_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomHeadEnabled`.
@external(javascript, "roblox:method", "GetCustomHeadEnabled")
pub fn get_custom_head_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomHeadId`.
@external(javascript, "roblox:method", "GetCustomHeadId")
pub fn get_custom_head_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomHeadScale`.
@external(javascript, "roblox:method", "GetCustomHeadScale")
pub fn get_custom_head_scale(self: Instance(PlaceSettings)) -> NumberRange

/// Calls `PlaceSettings:GetCustomHeight`.
@external(javascript, "roblox:method", "GetCustomHeight")
pub fn get_custom_height(self: Instance(PlaceSettings)) -> NumberRange

/// Calls `PlaceSettings:GetCustomHeightScale`.
@external(javascript, "roblox:method", "GetCustomHeightScale")
pub fn get_custom_height_scale(self: Instance(PlaceSettings)) -> NumberRange

/// Calls `PlaceSettings:GetCustomIdleAlt1AnimationEnabled`.
@external(javascript, "roblox:method", "GetCustomIdleAlt1AnimationEnabled")
pub fn get_custom_idle_alt1_animation_enabled(
  self: Instance(PlaceSettings),
) -> Bool

/// Calls `PlaceSettings:GetCustomIdleAlt1AnimationId`.
@external(javascript, "roblox:method", "GetCustomIdleAlt1AnimationId")
pub fn get_custom_idle_alt1_animation_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomIdleAnimationEnabled`.
@external(javascript, "roblox:method", "GetCustomIdleAnimationEnabled")
pub fn get_custom_idle_animation_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomIdleAnimationId`.
@external(javascript, "roblox:method", "GetCustomIdleAnimationId")
pub fn get_custom_idle_animation_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomJacketAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomJacketAccessoryEnabled")
pub fn get_custom_jacket_accessory_enabled(
  self: Instance(PlaceSettings),
) -> Bool

/// Calls `PlaceSettings:GetCustomJacketAccessoryId`.
@external(javascript, "roblox:method", "GetCustomJacketAccessoryId")
pub fn get_custom_jacket_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomJumpAnimationEnabled`.
@external(javascript, "roblox:method", "GetCustomJumpAnimationEnabled")
pub fn get_custom_jump_animation_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomJumpAnimationId`.
@external(javascript, "roblox:method", "GetCustomJumpAnimationId")
pub fn get_custom_jump_animation_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomLeftArmEnabled`.
@external(javascript, "roblox:method", "GetCustomLeftArmEnabled")
pub fn get_custom_left_arm_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomLeftArmId`.
@external(javascript, "roblox:method", "GetCustomLeftArmId")
pub fn get_custom_left_arm_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomLeftLegEnabled`.
@external(javascript, "roblox:method", "GetCustomLeftLegEnabled")
pub fn get_custom_left_leg_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomLeftLegId`.
@external(javascript, "roblox:method", "GetCustomLeftLegId")
pub fn get_custom_left_leg_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomLeftShoesAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomLeftShoesAccessoryEnabled")
pub fn get_custom_left_shoes_accessory_enabled(
  self: Instance(PlaceSettings),
) -> Bool

/// Calls `PlaceSettings:GetCustomLeftShoesAccessoryId`.
@external(javascript, "roblox:method", "GetCustomLeftShoesAccessoryId")
pub fn get_custom_left_shoes_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomMoodEnabled`.
@external(javascript, "roblox:method", "GetCustomMoodEnabled")
pub fn get_custom_mood_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomMoodId`.
@external(javascript, "roblox:method", "GetCustomMoodId")
pub fn get_custom_mood_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomNeckAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomNeckAccessoryEnabled")
pub fn get_custom_neck_accessory_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomNeckAccessoryId`.
@external(javascript, "roblox:method", "GetCustomNeckAccessoryId")
pub fn get_custom_neck_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomPantsAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomPantsAccessoryEnabled")
pub fn get_custom_pants_accessory_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomPantsAccessoryId`.
@external(javascript, "roblox:method", "GetCustomPantsAccessoryId")
pub fn get_custom_pants_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomProportionsScale`.
@external(javascript, "roblox:method", "GetCustomProportionsScale")
pub fn get_custom_proportions_scale(
  self: Instance(PlaceSettings),
) -> NumberRange

/// Calls `PlaceSettings:GetCustomRightArmEnabled`.
@external(javascript, "roblox:method", "GetCustomRightArmEnabled")
pub fn get_custom_right_arm_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomRightArmId`.
@external(javascript, "roblox:method", "GetCustomRightArmId")
pub fn get_custom_right_arm_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomRightLegEnabled`.
@external(javascript, "roblox:method", "GetCustomRightLegEnabled")
pub fn get_custom_right_leg_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomRightLegId`.
@external(javascript, "roblox:method", "GetCustomRightLegId")
pub fn get_custom_right_leg_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomRightShoesAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomRightShoesAccessoryEnabled")
pub fn get_custom_right_shoes_accessory_enabled(
  self: Instance(PlaceSettings),
) -> Bool

/// Calls `PlaceSettings:GetCustomRightShoesAccessoryId`.
@external(javascript, "roblox:method", "GetCustomRightShoesAccessoryId")
pub fn get_custom_right_shoes_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomRunAnimationEnabled`.
@external(javascript, "roblox:method", "GetCustomRunAnimationEnabled")
pub fn get_custom_run_animation_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomRunAnimationId`.
@external(javascript, "roblox:method", "GetCustomRunAnimationId")
pub fn get_custom_run_animation_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomShirtAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomShirtAccessoryEnabled")
pub fn get_custom_shirt_accessory_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomShirtAccessoryId`.
@external(javascript, "roblox:method", "GetCustomShirtAccessoryId")
pub fn get_custom_shirt_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomShortsAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomShortsAccessoryEnabled")
pub fn get_custom_shorts_accessory_enabled(
  self: Instance(PlaceSettings),
) -> Bool

/// Calls `PlaceSettings:GetCustomShortsAccessoryId`.
@external(javascript, "roblox:method", "GetCustomShortsAccessoryId")
pub fn get_custom_shorts_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomShoulderAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomShoulderAccessoryEnabled")
pub fn get_custom_shoulder_accessory_enabled(
  self: Instance(PlaceSettings),
) -> Bool

/// Calls `PlaceSettings:GetCustomShoulderAccessoryId`.
@external(javascript, "roblox:method", "GetCustomShoulderAccessoryId")
pub fn get_custom_shoulder_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomSweaterAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomSweaterAccessoryEnabled")
pub fn get_custom_sweater_accessory_enabled(
  self: Instance(PlaceSettings),
) -> Bool

/// Calls `PlaceSettings:GetCustomSweaterAccessoryId`.
@external(javascript, "roblox:method", "GetCustomSweaterAccessoryId")
pub fn get_custom_sweater_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomSwimAnimationEnabled`.
@external(javascript, "roblox:method", "GetCustomSwimAnimationEnabled")
pub fn get_custom_swim_animation_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomSwimAnimationId`.
@external(javascript, "roblox:method", "GetCustomSwimAnimationId")
pub fn get_custom_swim_animation_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomSwimIdleAnimationEnabled`.
@external(javascript, "roblox:method", "GetCustomSwimIdleAnimationEnabled")
pub fn get_custom_swim_idle_animation_enabled(
  self: Instance(PlaceSettings),
) -> Bool

/// Calls `PlaceSettings:GetCustomSwimIdleAnimationId`.
@external(javascript, "roblox:method", "GetCustomSwimIdleAnimationId")
pub fn get_custom_swim_idle_animation_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomTShirtAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomTShirtAccessoryEnabled")
pub fn get_custom_t_shirt_accessory_enabled(
  self: Instance(PlaceSettings),
) -> Bool

/// Calls `PlaceSettings:GetCustomTShirtAccessoryId`.
@external(javascript, "roblox:method", "GetCustomTShirtAccessoryId")
pub fn get_custom_t_shirt_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomTorsoEnabled`.
@external(javascript, "roblox:method", "GetCustomTorsoEnabled")
pub fn get_custom_torso_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomTorsoId`.
@external(javascript, "roblox:method", "GetCustomTorsoId")
pub fn get_custom_torso_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomWaistAccessoryEnabled`.
@external(javascript, "roblox:method", "GetCustomWaistAccessoryEnabled")
pub fn get_custom_waist_accessory_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomWaistAccessoryId`.
@external(javascript, "roblox:method", "GetCustomWaistAccessoryId")
pub fn get_custom_waist_accessory_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomWalkAnimationEnabled`.
@external(javascript, "roblox:method", "GetCustomWalkAnimationEnabled")
pub fn get_custom_walk_animation_enabled(self: Instance(PlaceSettings)) -> Bool

/// Calls `PlaceSettings:GetCustomWalkAnimationId`.
@external(javascript, "roblox:method", "GetCustomWalkAnimationId")
pub fn get_custom_walk_animation_id(self: Instance(PlaceSettings)) -> Int

/// Calls `PlaceSettings:GetCustomWidthScale`.
@external(javascript, "roblox:method", "GetCustomWidthScale")
pub fn get_custom_width_scale(self: Instance(PlaceSettings)) -> NumberRange

/// Calls `PlaceSettings:GetHitAndTouchDetectionMode`.
@external(javascript, "roblox:method", "GetHitAndTouchDetectionMode")
pub fn get_hit_and_touch_detection_mode(
  self: Instance(PlaceSettings),
) -> avatar_settings_hit_and_touch_detection_mode.AvatarSettingsHitAndTouchDetectionMode

/// Calls `PlaceSettings:GetRolloutState`.
@external(javascript, "roblox:method", "GetRolloutState")
pub fn get_rollout_state(
  self: Instance(PlaceSettings),
  rollout_name rollout_name: String,
) -> Variant

/// Calls `PlaceSettings:PublishToExperience`.
@external(javascript, "roblox:method", "PublishToExperience")
pub fn publish_to_experience(self: Instance(PlaceSettings)) -> Nil

/// Calls `PlaceSettings:SetAnimationClipsMode`.
@external(javascript, "roblox:method", "SetAnimationClipsMode")
pub fn set_animation_clips_mode(
  self: Instance(PlaceSettings),
  animation_clips_mode animation_clips_mode: avatar_settings_animation_clips_mode.AvatarSettingsAnimationClipsMode,
) -> Nil

/// Calls `PlaceSettings:SetAppearanceMode`.
@external(javascript, "roblox:method", "SetAppearanceMode")
pub fn set_appearance_mode(
  self: Instance(PlaceSettings),
  appearance_mode appearance_mode: avatar_settings_appearance_mode.AvatarSettingsAppearanceMode,
) -> Nil

/// Calls `PlaceSettings:SetAvatarType`.
@external(javascript, "roblox:method", "SetAvatarType")
pub fn set_avatar_type(
  self: Instance(PlaceSettings),
  avatar_type avatar_type: game_avatar_type.GameAvatarType,
) -> Nil

/// Calls `PlaceSettings:SetCustomAccessoryMode`.
@external(javascript, "roblox:method", "SetCustomAccessoryMode")
pub fn set_custom_accessory_mode(
  self: Instance(PlaceSettings),
  custom_accessory_mode custom_accessory_mode: avatar_settings_custom_accessory_mode.AvatarSettingsCustomAccessoryMode,
) -> Nil

/// Calls `PlaceSettings:SetCustomBackAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomBackAccessoryEnabled")
pub fn set_custom_back_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomBackAccessoryId`.
@external(javascript, "roblox:method", "SetCustomBackAccessoryId")
pub fn set_custom_back_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomBodyTypeScale`.
@external(javascript, "roblox:method", "SetCustomBodyTypeScale")
pub fn set_custom_body_type_scale(
  self: Instance(PlaceSettings),
  value value: NumberRange,
) -> Nil

/// Calls `PlaceSettings:SetCustomClassicPantsAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomClassicPantsAccessoryEnabled")
pub fn set_custom_classic_pants_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomClassicPantsAccessoryId`.
@external(javascript, "roblox:method", "SetCustomClassicPantsAccessoryId")
pub fn set_custom_classic_pants_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomClassicShirtsAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomClassicShirtsAccessoryEnabled")
pub fn set_custom_classic_shirts_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomClassicShirtsAccessoryId`.
@external(javascript, "roblox:method", "SetCustomClassicShirtsAccessoryId")
pub fn set_custom_classic_shirts_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomClassicTShirtsAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomClassicTShirtsAccessoryEnabled")
pub fn set_custom_classic_t_shirts_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomClassicTShirtsAccessoryId`.
@external(javascript, "roblox:method", "SetCustomClassicTShirtsAccessoryId")
pub fn set_custom_classic_t_shirts_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomClimbAnimationEnabled`.
@external(javascript, "roblox:method", "SetCustomClimbAnimationEnabled")
pub fn set_custom_climb_animation_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomClimbAnimationId`.
@external(javascript, "roblox:method", "SetCustomClimbAnimationId")
pub fn set_custom_climb_animation_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomClothingMode`.
@external(javascript, "roblox:method", "SetCustomClothingMode")
pub fn set_custom_clothing_mode(
  self: Instance(PlaceSettings),
  custom_clothing_mode custom_clothing_mode: avatar_settings_custom_clothing_mode.AvatarSettingsCustomClothingMode,
) -> Nil

/// Calls `PlaceSettings:SetCustomDressSkirtAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomDressSkirtAccessoryEnabled")
pub fn set_custom_dress_skirt_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomDressSkirtAccessoryId`.
@external(javascript, "roblox:method", "SetCustomDressSkirtAccessoryId")
pub fn set_custom_dress_skirt_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomEyebrowEnabled`.
@external(javascript, "roblox:method", "SetCustomEyebrowEnabled")
pub fn set_custom_eyebrow_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomEyebrowId`.
@external(javascript, "roblox:method", "SetCustomEyebrowId")
pub fn set_custom_eyebrow_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomEyelashEnabled`.
@external(javascript, "roblox:method", "SetCustomEyelashEnabled")
pub fn set_custom_eyelash_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomEyelashId`.
@external(javascript, "roblox:method", "SetCustomEyelashId")
pub fn set_custom_eyelash_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomFaceAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomFaceAccessoryEnabled")
pub fn set_custom_face_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomFaceAccessoryId`.
@external(javascript, "roblox:method", "SetCustomFaceAccessoryId")
pub fn set_custom_face_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomFaceEnabled`.
@external(javascript, "roblox:method", "SetCustomFaceEnabled")
pub fn set_custom_face_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomFaceId`.
@external(javascript, "roblox:method", "SetCustomFaceId")
pub fn set_custom_face_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomFallAnimationEnabled`.
@external(javascript, "roblox:method", "SetCustomFallAnimationEnabled")
pub fn set_custom_fall_animation_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomFallAnimationId`.
@external(javascript, "roblox:method", "SetCustomFallAnimationId")
pub fn set_custom_fall_animation_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomFrontAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomFrontAccessoryEnabled")
pub fn set_custom_front_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomFrontAccessoryId`.
@external(javascript, "roblox:method", "SetCustomFrontAccessoryId")
pub fn set_custom_front_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomHairAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomHairAccessoryEnabled")
pub fn set_custom_hair_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomHairAccessoryId`.
@external(javascript, "roblox:method", "SetCustomHairAccessoryId")
pub fn set_custom_hair_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomHeadAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomHeadAccessoryEnabled")
pub fn set_custom_head_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomHeadAccessoryId`.
@external(javascript, "roblox:method", "SetCustomHeadAccessoryId")
pub fn set_custom_head_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomHeadEnabled`.
@external(javascript, "roblox:method", "SetCustomHeadEnabled")
pub fn set_custom_head_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomHeadId`.
@external(javascript, "roblox:method", "SetCustomHeadId")
pub fn set_custom_head_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomHeadScale`.
@external(javascript, "roblox:method", "SetCustomHeadScale")
pub fn set_custom_head_scale(
  self: Instance(PlaceSettings),
  value value: NumberRange,
) -> Nil

/// Calls `PlaceSettings:SetCustomHeight`.
@external(javascript, "roblox:method", "SetCustomHeight")
pub fn set_custom_height(
  self: Instance(PlaceSettings),
  value value: NumberRange,
) -> Nil

/// Calls `PlaceSettings:SetCustomHeightScale`.
@external(javascript, "roblox:method", "SetCustomHeightScale")
pub fn set_custom_height_scale(
  self: Instance(PlaceSettings),
  value value: NumberRange,
) -> Nil

/// Calls `PlaceSettings:SetCustomIdleAlt1AnimationEnabled`.
@external(javascript, "roblox:method", "SetCustomIdleAlt1AnimationEnabled")
pub fn set_custom_idle_alt1_animation_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomIdleAlt1AnimationId`.
@external(javascript, "roblox:method", "SetCustomIdleAlt1AnimationId")
pub fn set_custom_idle_alt1_animation_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomIdleAnimationEnabled`.
@external(javascript, "roblox:method", "SetCustomIdleAnimationEnabled")
pub fn set_custom_idle_animation_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomIdleAnimationId`.
@external(javascript, "roblox:method", "SetCustomIdleAnimationId")
pub fn set_custom_idle_animation_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomJacketAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomJacketAccessoryEnabled")
pub fn set_custom_jacket_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomJacketAccessoryId`.
@external(javascript, "roblox:method", "SetCustomJacketAccessoryId")
pub fn set_custom_jacket_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomJumpAnimationEnabled`.
@external(javascript, "roblox:method", "SetCustomJumpAnimationEnabled")
pub fn set_custom_jump_animation_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomJumpAnimationId`.
@external(javascript, "roblox:method", "SetCustomJumpAnimationId")
pub fn set_custom_jump_animation_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomLeftArmEnabled`.
@external(javascript, "roblox:method", "SetCustomLeftArmEnabled")
pub fn set_custom_left_arm_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomLeftArmId`.
@external(javascript, "roblox:method", "SetCustomLeftArmId")
pub fn set_custom_left_arm_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomLeftLegEnabled`.
@external(javascript, "roblox:method", "SetCustomLeftLegEnabled")
pub fn set_custom_left_leg_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomLeftLegId`.
@external(javascript, "roblox:method", "SetCustomLeftLegId")
pub fn set_custom_left_leg_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomLeftShoesAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomLeftShoesAccessoryEnabled")
pub fn set_custom_left_shoes_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomLeftShoesAccessoryId`.
@external(javascript, "roblox:method", "SetCustomLeftShoesAccessoryId")
pub fn set_custom_left_shoes_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomMoodEnabled`.
@external(javascript, "roblox:method", "SetCustomMoodEnabled")
pub fn set_custom_mood_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomMoodId`.
@external(javascript, "roblox:method", "SetCustomMoodId")
pub fn set_custom_mood_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomNeckAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomNeckAccessoryEnabled")
pub fn set_custom_neck_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomNeckAccessoryId`.
@external(javascript, "roblox:method", "SetCustomNeckAccessoryId")
pub fn set_custom_neck_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomPantsAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomPantsAccessoryEnabled")
pub fn set_custom_pants_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomPantsAccessoryId`.
@external(javascript, "roblox:method", "SetCustomPantsAccessoryId")
pub fn set_custom_pants_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomProportionsScale`.
@external(javascript, "roblox:method", "SetCustomProportionsScale")
pub fn set_custom_proportions_scale(
  self: Instance(PlaceSettings),
  value value: NumberRange,
) -> Nil

/// Calls `PlaceSettings:SetCustomRightArmEnabled`.
@external(javascript, "roblox:method", "SetCustomRightArmEnabled")
pub fn set_custom_right_arm_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomRightArmId`.
@external(javascript, "roblox:method", "SetCustomRightArmId")
pub fn set_custom_right_arm_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomRightLegEnabled`.
@external(javascript, "roblox:method", "SetCustomRightLegEnabled")
pub fn set_custom_right_leg_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomRightLegId`.
@external(javascript, "roblox:method", "SetCustomRightLegId")
pub fn set_custom_right_leg_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomRightShoesAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomRightShoesAccessoryEnabled")
pub fn set_custom_right_shoes_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomRightShoesAccessoryId`.
@external(javascript, "roblox:method", "SetCustomRightShoesAccessoryId")
pub fn set_custom_right_shoes_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomRunAnimationEnabled`.
@external(javascript, "roblox:method", "SetCustomRunAnimationEnabled")
pub fn set_custom_run_animation_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomRunAnimationId`.
@external(javascript, "roblox:method", "SetCustomRunAnimationId")
pub fn set_custom_run_animation_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomShirtAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomShirtAccessoryEnabled")
pub fn set_custom_shirt_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomShirtAccessoryId`.
@external(javascript, "roblox:method", "SetCustomShirtAccessoryId")
pub fn set_custom_shirt_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomShortsAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomShortsAccessoryEnabled")
pub fn set_custom_shorts_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomShortsAccessoryId`.
@external(javascript, "roblox:method", "SetCustomShortsAccessoryId")
pub fn set_custom_shorts_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomShoulderAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomShoulderAccessoryEnabled")
pub fn set_custom_shoulder_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomShoulderAccessoryId`.
@external(javascript, "roblox:method", "SetCustomShoulderAccessoryId")
pub fn set_custom_shoulder_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomSweaterAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomSweaterAccessoryEnabled")
pub fn set_custom_sweater_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomSweaterAccessoryId`.
@external(javascript, "roblox:method", "SetCustomSweaterAccessoryId")
pub fn set_custom_sweater_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomSwimAnimationEnabled`.
@external(javascript, "roblox:method", "SetCustomSwimAnimationEnabled")
pub fn set_custom_swim_animation_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomSwimAnimationId`.
@external(javascript, "roblox:method", "SetCustomSwimAnimationId")
pub fn set_custom_swim_animation_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomSwimIdleAnimationEnabled`.
@external(javascript, "roblox:method", "SetCustomSwimIdleAnimationEnabled")
pub fn set_custom_swim_idle_animation_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomSwimIdleAnimationId`.
@external(javascript, "roblox:method", "SetCustomSwimIdleAnimationId")
pub fn set_custom_swim_idle_animation_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomTShirtAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomTShirtAccessoryEnabled")
pub fn set_custom_t_shirt_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomTShirtAccessoryId`.
@external(javascript, "roblox:method", "SetCustomTShirtAccessoryId")
pub fn set_custom_t_shirt_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomTorsoEnabled`.
@external(javascript, "roblox:method", "SetCustomTorsoEnabled")
pub fn set_custom_torso_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomTorsoId`.
@external(javascript, "roblox:method", "SetCustomTorsoId")
pub fn set_custom_torso_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomWaistAccessoryEnabled`.
@external(javascript, "roblox:method", "SetCustomWaistAccessoryEnabled")
pub fn set_custom_waist_accessory_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomWaistAccessoryId`.
@external(javascript, "roblox:method", "SetCustomWaistAccessoryId")
pub fn set_custom_waist_accessory_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomWalkAnimationEnabled`.
@external(javascript, "roblox:method", "SetCustomWalkAnimationEnabled")
pub fn set_custom_walk_animation_enabled(
  self: Instance(PlaceSettings),
  enabled enabled: Bool,
) -> Nil

/// Calls `PlaceSettings:SetCustomWalkAnimationId`.
@external(javascript, "roblox:method", "SetCustomWalkAnimationId")
pub fn set_custom_walk_animation_id(
  self: Instance(PlaceSettings),
  asset_id asset_id: Int,
) -> Nil

/// Calls `PlaceSettings:SetCustomWidthScale`.
@external(javascript, "roblox:method", "SetCustomWidthScale")
pub fn set_custom_width_scale(
  self: Instance(PlaceSettings),
  value value: NumberRange,
) -> Nil

/// Calls `PlaceSettings:SetHitAndTouchDetectionMode`.
@external(javascript, "roblox:method", "SetHitAndTouchDetectionMode")
pub fn set_hit_and_touch_detection_mode(
  self: Instance(PlaceSettings),
  hit_and_touch_detection_mode hit_and_touch_detection_mode: avatar_settings_hit_and_touch_detection_mode.AvatarSettingsHitAndTouchDetectionMode,
) -> Nil

/// Calls `PlaceSettings:SetRolloutState`.
@external(javascript, "roblox:method", "SetRolloutState")
pub fn set_rollout_state(
  self: Instance(PlaceSettings),
  rollout_name rollout_name: String,
  state state: Variant,
) -> Nil
