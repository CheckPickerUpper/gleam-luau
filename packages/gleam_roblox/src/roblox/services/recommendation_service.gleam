import gleam/option.{type Option}
import roblox/enums/recommendation_action_type
import roblox/enums/recommendation_impression_type
import roblox/enums/recommendation_preference_target_type
import roblox/enums/recommendation_preference_type
import roblox/types.{
  type ClassToken, type Instance, type Pages, type Player,
  type RecommendationPages, type RecommendationService, type Variant, type Yield,
}

/// Class token for narrowing values to `RecommendationService`.
pub fn class() -> ClassToken(Instance(RecommendationService)) {
  types.class_token("RecommendationService")
}

/// Returns the `RecommendationService` singleton service.
@external(javascript, "roblox:service", "RecommendationService")
pub fn service() -> Instance(RecommendationService)

/// Calls `RecommendationService:LogActionEvent`.
@external(javascript, "roblox:method", "LogActionEvent")
pub fn log_action_event(
  self: Instance(RecommendationService),
  action_type action_type: recommendation_action_type.RecommendationActionType,
  item_id item_id: String,
  tracing_id tracing_id: String,
  action_event_details action_event_details: Variant,
) -> Nil

/// Calls `RecommendationService:LogImpressionEvent`.
@external(javascript, "roblox:method", "LogImpressionEvent")
pub fn log_impression_event(
  self: Instance(RecommendationService),
  impression_type impression_type: recommendation_impression_type.RecommendationImpressionType,
  item_id item_id: String,
  tracing_id tracing_id: String,
  impression_event_details impression_event_details: Variant,
) -> Nil

/// Calls `RecommendationService:LogPreferenceEvent`.
@external(javascript, "roblox:method", "LogPreferenceEvent")
pub fn log_preference_event(
  self: Instance(RecommendationService),
  preference_type preference_type: recommendation_preference_type.RecommendationPreferenceType,
  target_type target_type: recommendation_preference_target_type.RecommendationPreferenceTargetType,
  target_id target_id: String,
  tracing_id tracing_id: String,
  item_id item_id: String,
) -> Nil

/// Calls `RecommendationService:GenerateItemListAsync`.
@external(javascript, "roblox:yield_method_option", "GenerateItemListAsync")
pub fn generate_item_list_async(
  self: Instance(RecommendationService),
  generate_recommendation_item_list_request generate_recommendation_item_list_request: Variant,
  yield yield: Yield,
) -> Option(Instance(Pages(RecommendationPages)))

/// Calls `RecommendationService:GetRecommendationItemAsync`.
@external(javascript, "roblox:yield_method", "GetRecommendationItemAsync")
pub fn get_recommendation_item_async(
  self: Instance(RecommendationService),
  item_id item_id: String,
  yield yield: Yield,
) -> Variant

/// Calls `RecommendationService:RegisterItemAsync`.
@external(javascript, "roblox:yield_method", "RegisterItemAsync")
pub fn register_item_async(
  self: Instance(RecommendationService),
  player player: Instance(Player),
  register_recommendation_items_request register_recommendation_items_request: Variant,
  yield yield: Yield,
) -> Variant

/// Calls `RecommendationService:RemoveItemAsync`.
@external(javascript, "roblox:yield_method", "RemoveItemAsync")
pub fn remove_item_async(
  self: Instance(RecommendationService),
  item_id item_id: String,
  yield yield: Yield,
) -> Nil

/// Calls `RecommendationService:UpdateItemAsync`.
@external(javascript, "roblox:yield_method", "UpdateItemAsync")
pub fn update_item_async(
  self: Instance(RecommendationService),
  update_recommendation_item_request update_recommendation_item_request: Variant,
  yield yield: Yield,
) -> Nil
