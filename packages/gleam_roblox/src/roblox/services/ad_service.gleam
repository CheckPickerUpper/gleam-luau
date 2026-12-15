import gleam/option.{type Option}
import roblox/enums/ad_format
import roblox/enums/show_ad_result
import roblox/types.{
  type AdReward, type AdService, type ClassToken, type GuiBase2d, type GuiButton,
  type GuiObject, type Instance, type Player, type Variant, type Yield,
}

/// Class token for narrowing values to `AdService`.
pub fn class() -> ClassToken(Instance(AdService)) {
  types.class_token("AdService")
}

/// Returns the `AdService` singleton service.
@external(javascript, "roblox:service", "AdService")
pub fn service() -> Instance(AdService)

/// Calls `AdService:CreateAdRewardFromDevProductId`.
@external(javascript, "roblox:method", "CreateAdRewardFromDevProductId")
pub fn create_ad_reward_from_dev_product_id(
  self: Instance(AdService),
  dev_product_id dev_product_id: Int,
) -> AdReward

/// Calls `AdService:RegisterDisclosureButton`.
@external(javascript, "roblox:method", "RegisterDisclosureButton")
pub fn register_disclosure_button(
  self: Instance(AdService),
  disclosure_button disclosure_button: Instance(
    GuiBase2d(GuiObject(GuiButton(sub_1))),
  ),
  ad_integration_placement_id ad_integration_placement_id: String,
) -> Nil

/// Calls `AdService:RegisterImpressionSource`.
@external(javascript, "roblox:method", "RegisterImpressionSource")
pub fn register_impression_source(
  self: Instance(AdService),
  instance instance: Instance(sub_1),
  ad_integration_placement_id ad_integration_placement_id: String,
) -> Nil

/// Calls `AdService:UnregisterAdOpportunity`.
@external(javascript, "roblox:method", "UnregisterAdOpportunity")
pub fn unregister_ad_opportunity(
  self: Instance(AdService),
  instance instance: Instance(sub_1),
) -> Nil

/// Calls `AdService:GetAdAvailabilityNowAsync`.
@external(javascript, "roblox:yield_method", "GetAdAvailabilityNowAsync")
pub fn get_ad_availability_now_async(
  self: Instance(AdService),
  ad_format ad_format: ad_format.AdFormat,
  yield yield: Yield,
) -> Variant

/// Calls `AdService:GetCampaignEligibilityAsync`.
@external(javascript, "roblox:yield_method", "GetCampaignEligibilityAsync")
pub fn get_campaign_eligibility_async(
  self: Instance(AdService),
  campaign_id campaign_id: String,
  player player: Instance(Player),
  yield yield: Yield,
) -> Variant

/// Calls `AdService:RegisterAdOpportunityAsync`.
@external(javascript, "roblox:yield_method", "RegisterAdOpportunityAsync")
pub fn register_ad_opportunity_async(
  self: Instance(AdService),
  instance instance: Instance(sub_1),
  placement_id placement_id: Option(Int),
  yield yield: Yield,
) -> Nil

/// Calls `AdService:ShowRewardedVideoAdAsync`.
@external(javascript, "roblox:yield_method", "ShowRewardedVideoAdAsync")
pub fn show_rewarded_video_ad_async(
  self: Instance(AdService),
  player player: Instance(Player),
  reward reward: AdReward,
  placement_id placement_id: Option(Int),
  yield yield: Yield,
) -> show_ad_result.ShowAdResult
