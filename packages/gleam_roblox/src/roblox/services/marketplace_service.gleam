import gleam/option.{type Option}
import roblox/enums/currency_type
import roblox/enums/info_type
import roblox/enums/marketplace_bulk_purchase_prompt_status
import roblox/enums/product_purchase_decision
import roblox/enums/receipt_type
import roblox/enums/robux_transfer_eligibility
import roblox/types.{
  type Array, type ClassToken, type Connection, type Instance, type LuauFunction,
  type MarketplaceService, type Player, type Unknown, type User, type Variant,
  type Yield,
}

/// Class token for narrowing values to `MarketplaceService`.
pub fn class() -> ClassToken(Instance(MarketplaceService)) {
  types.class_token("MarketplaceService")
}

/// Returns the `MarketplaceService` singleton service.
@external(javascript, "roblox:service", "MarketplaceService")
pub fn service() -> Instance(MarketplaceService)

/// Calls `MarketplaceService:BindReceiptHandler`.
@external(javascript, "roblox:method", "BindReceiptHandler")
pub fn bind_receipt_handler(
  self: Instance(MarketplaceService),
  transaction_type transaction_type: receipt_type.ReceiptType,
  handler handler: LuauFunction,
  filter filter: Option(Array(Variant)),
) -> Connection

/// Calls `MarketplaceService:OpenShop`.
@external(javascript, "roblox:method", "OpenShop")
pub fn open_shop(
  self: Instance(MarketplaceService),
  player player: Instance(Player),
) -> Nil

/// Calls `MarketplaceService:PromptBulkPurchase`.
@external(javascript, "roblox:method", "PromptBulkPurchase")
pub fn prompt_bulk_purchase(
  self: Instance(MarketplaceService),
  player player: Instance(Player),
  line_items line_items: Array(Variant),
  options options: Variant,
) -> Nil

/// Calls `MarketplaceService:PromptBundlePurchase`.
@external(javascript, "roblox:method", "PromptBundlePurchase")
pub fn prompt_bundle_purchase(
  self: Instance(MarketplaceService),
  player player: Instance(sub_1),
  bundle_id bundle_id: Int,
) -> Nil

/// Calls `MarketplaceService:PromptCancelSubscription`.
@external(javascript, "roblox:method", "PromptCancelSubscription")
pub fn prompt_cancel_subscription(
  self: Instance(MarketplaceService),
  user user: Instance(Player),
  subscription_id subscription_id: String,
) -> Nil

/// Calls `MarketplaceService:PromptGamePassPurchase`.
@external(javascript, "roblox:method", "PromptGamePassPurchase")
pub fn prompt_game_pass_purchase(
  self: Instance(MarketplaceService),
  player player: Instance(sub_1),
  game_pass_id game_pass_id: Int,
) -> Nil

/// Calls `MarketplaceService:PromptProductPurchase`.
@external(javascript, "roblox:method", "PromptProductPurchase")
pub fn prompt_product_purchase(
  self: Instance(MarketplaceService),
  player player: Instance(sub_1),
  product_id product_id: Int,
  equip_if_purchased equip_if_purchased: Bool,
  currency_type currency_type: currency_type.CurrencyType,
) -> Nil

/// Calls `MarketplaceService:PromptPurchase`.
@external(javascript, "roblox:method", "PromptPurchase")
pub fn prompt_purchase(
  self: Instance(MarketplaceService),
  player player: Instance(sub_1),
  asset_id asset_id: Int,
  equip_if_purchased equip_if_purchased: Bool,
  currency_type currency_type: currency_type.CurrencyType,
) -> Nil

/// Calls `MarketplaceService:PromptRobloxSubscriptionPurchase`.
@external(javascript, "roblox:method", "PromptRobloxSubscriptionPurchase")
pub fn prompt_roblox_subscription_purchase(
  self: Instance(MarketplaceService),
  user user: Instance(Player),
) -> Nil

/// Calls `MarketplaceService:PromptSubscriptionPurchase`.
@external(javascript, "roblox:method", "PromptSubscriptionPurchase")
pub fn prompt_subscription_purchase(
  self: Instance(MarketplaceService),
  user user: Instance(Player),
  subscription_id subscription_id: String,
) -> Nil

/// Calls `MarketplaceService:PromptVIPServerPurchase`.
@external(javascript, "roblox:method", "PromptVIPServerPurchase")
pub fn prompt_vip_server_purchase(
  self: Instance(MarketplaceService),
  player player: Instance(Player),
) -> Nil

/// Calls `MarketplaceService:CanUsersTransferRobuxAsync`.
@external(javascript, "roblox:yield_method", "CanUsersTransferRobuxAsync")
pub fn can_users_transfer_robux_async(
  self: Instance(MarketplaceService),
  sender sender: Instance(Player),
  receiver_user receiver_user: User,
  yield yield: Yield,
) -> robux_transfer_eligibility.RobuxTransferEligibility

/// Calls `MarketplaceService:GetDeveloperProductsAsync`.
@external(javascript, "roblox:yield_method_option", "GetDeveloperProductsAsync")
pub fn get_developer_products_async(
  self: Instance(MarketplaceService),
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Calls `MarketplaceService:GetPassOwnershipAsync`.
@external(javascript, "roblox:yield_method", "GetPassOwnershipAsync")
pub fn get_pass_ownership_async(
  self: Instance(MarketplaceService),
  user user: Instance(Player),
  game_pass_id game_pass_id: Int,
  yield yield: Yield,
) -> Variant

/// Calls `MarketplaceService:GetProductInfoAsync`.
@external(javascript, "roblox:yield_method", "GetProductInfoAsync")
pub fn get_product_info_async(
  self: Instance(MarketplaceService),
  asset_id asset_id: Int,
  info_type info_type: info_type.InfoType,
  yield yield: Yield,
) -> Variant

/// Calls `MarketplaceService:GetRobloxSubscriptionDetailsAsync`.
@external(javascript, "roblox:yield_method", "GetRobloxSubscriptionDetailsAsync")
pub fn get_roblox_subscription_details_async(
  self: Instance(MarketplaceService),
  user user: Instance(Player),
  yield yield: Yield,
) -> Variant

/// Calls `MarketplaceService:GetSubscriptionProductInfoAsync`.
@external(javascript, "roblox:yield_method", "GetSubscriptionProductInfoAsync")
pub fn get_subscription_product_info_async(
  self: Instance(MarketplaceService),
  subscription_id subscription_id: String,
  yield yield: Yield,
) -> Variant

/// Calls `MarketplaceService:GetUserSubscriptionDetailsAsync`.
@external(javascript, "roblox:yield_method", "GetUserSubscriptionDetailsAsync")
pub fn get_user_subscription_details_async(
  self: Instance(MarketplaceService),
  user user: Instance(Player),
  subscription_id subscription_id: String,
  yield yield: Yield,
) -> Variant

/// Calls `MarketplaceService:GetUserSubscriptionPaymentHistoryAsync`.
@external(javascript, "roblox:yield_method_array", "GetUserSubscriptionPaymentHistoryAsync")
pub fn get_user_subscription_payment_history_async(
  self: Instance(MarketplaceService),
  user user: Instance(Player),
  subscription_id subscription_id: String,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `MarketplaceService:GetUserSubscriptionStatusAsync`.
@external(javascript, "roblox:yield_method", "GetUserSubscriptionStatusAsync")
pub fn get_user_subscription_status_async(
  self: Instance(MarketplaceService),
  user user: Instance(Player),
  subscription_id subscription_id: String,
  yield yield: Yield,
) -> Variant

/// Calls `MarketplaceService:GetUsersPriceLevelsAsync`.
@external(javascript, "roblox:yield_method_array", "GetUsersPriceLevelsAsync")
pub fn get_users_price_levels_async(
  self: Instance(MarketplaceService),
  user_ids user_ids: Array(Variant),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `MarketplaceService:PlayerOwnsAssetAsync`.
@external(javascript, "roblox:yield_method", "PlayerOwnsAssetAsync")
pub fn player_owns_asset_async(
  self: Instance(MarketplaceService),
  player player: Instance(sub_1),
  asset_id asset_id: Int,
  yield yield: Yield,
) -> Bool

/// Calls `MarketplaceService:PlayerOwnsBundleAsync`.
@external(javascript, "roblox:yield_method", "PlayerOwnsBundleAsync")
pub fn player_owns_bundle_async(
  self: Instance(MarketplaceService),
  player player: Instance(Player),
  bundle_id bundle_id: Int,
  yield yield: Yield,
) -> Bool

/// Calls `MarketplaceService:PromptRobuxTransferAsync`.
@external(javascript, "roblox:yield_method", "PromptRobuxTransferAsync")
pub fn prompt_robux_transfer_async(
  self: Instance(MarketplaceService),
  sender sender: Instance(Player),
  receiver_user_id receiver_user_id: Int,
  amount amount: Int,
  yield yield: Yield,
) -> String

/// Calls `MarketplaceService:RankProductsAsync`.
@external(javascript, "roblox:yield_method_array", "RankProductsAsync")
pub fn rank_products_async(
  self: Instance(MarketplaceService),
  product_identifiers product_identifiers: Array(Variant),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `MarketplaceService:RecommendTopProductsAsync`.
@external(javascript, "roblox:yield_method_array", "RecommendTopProductsAsync")
pub fn recommend_top_products_async(
  self: Instance(MarketplaceService),
  info_types info_types: Array(Variant),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `MarketplaceService:UserOwnsGamePassAsync`.
@external(javascript, "roblox:yield_method", "UserOwnsGamePassAsync")
pub fn user_owns_game_pass_async(
  self: Instance(MarketplaceService),
  user_id user_id: User,
  game_pass_id game_pass_id: Int,
  yield yield: Yield,
) -> Bool

/// Connects to the `MarketplaceService.PromptBulkPurchaseFinished` event.
@external(javascript, "roblox:event_connect", "PromptBulkPurchaseFinished")
pub fn on_prompt_bulk_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(
    Instance(Unknown),
    marketplace_bulk_purchase_prompt_status.MarketplaceBulkPurchasePromptStatus,
    Variant,
  ) -> Nil,
) -> Connection

/// Connects once to the `MarketplaceService.PromptBulkPurchaseFinished` event.
@external(javascript, "roblox:event_once", "PromptBulkPurchaseFinished")
pub fn once_prompt_bulk_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(
    Instance(Unknown),
    marketplace_bulk_purchase_prompt_status.MarketplaceBulkPurchasePromptStatus,
    Variant,
  ) -> Nil,
) -> Connection

/// Yields until `MarketplaceService.PromptBulkPurchaseFinished` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptBulkPurchaseFinished")
pub fn wait_prompt_bulk_purchase_finished(
  self: Instance(MarketplaceService),
  yield: Yield,
) -> #(
  Instance(Unknown),
  marketplace_bulk_purchase_prompt_status.MarketplaceBulkPurchasePromptStatus,
  Variant,
)

/// Connects to the `MarketplaceService.PromptBundlePurchaseFinished` event.
@external(javascript, "roblox:event_connect", "PromptBundlePurchaseFinished")
pub fn on_prompt_bundle_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(Instance(Unknown), Int, Bool) -> Nil,
) -> Connection

/// Connects once to the `MarketplaceService.PromptBundlePurchaseFinished` event.
@external(javascript, "roblox:event_once", "PromptBundlePurchaseFinished")
pub fn once_prompt_bundle_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(Instance(Unknown), Int, Bool) -> Nil,
) -> Connection

/// Yields until `MarketplaceService.PromptBundlePurchaseFinished` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptBundlePurchaseFinished")
pub fn wait_prompt_bundle_purchase_finished(
  self: Instance(MarketplaceService),
  yield: Yield,
) -> #(Instance(Unknown), Int, Bool)

/// Connects to the `MarketplaceService.PromptGamePassPurchaseFinished` event.
@external(javascript, "roblox:event_connect", "PromptGamePassPurchaseFinished")
pub fn on_prompt_game_pass_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(Instance(Unknown), Int, Bool) -> Nil,
) -> Connection

/// Connects once to the `MarketplaceService.PromptGamePassPurchaseFinished` event.
@external(javascript, "roblox:event_once", "PromptGamePassPurchaseFinished")
pub fn once_prompt_game_pass_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(Instance(Unknown), Int, Bool) -> Nil,
) -> Connection

/// Yields until `MarketplaceService.PromptGamePassPurchaseFinished` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptGamePassPurchaseFinished")
pub fn wait_prompt_game_pass_purchase_finished(
  self: Instance(MarketplaceService),
  yield: Yield,
) -> #(Instance(Unknown), Int, Bool)

/// Connects to the `MarketplaceService.PromptPremiumPurchaseFinished` event.
@external(javascript, "roblox:event_connect", "PromptPremiumPurchaseFinished")
pub fn on_prompt_premium_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `MarketplaceService.PromptPremiumPurchaseFinished` event.
@external(javascript, "roblox:event_once", "PromptPremiumPurchaseFinished")
pub fn once_prompt_premium_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `MarketplaceService.PromptPremiumPurchaseFinished` fires.
@external(javascript, "roblox:event_wait", "PromptPremiumPurchaseFinished")
pub fn wait_prompt_premium_purchase_finished(
  self: Instance(MarketplaceService),
  yield: Yield,
) -> Nil

/// Connects to the `MarketplaceService.PromptProductPurchaseFinished` event.
@external(javascript, "roblox:event_connect", "PromptProductPurchaseFinished")
pub fn on_prompt_product_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(Int, Int, Bool) -> Nil,
) -> Connection

/// Connects once to the `MarketplaceService.PromptProductPurchaseFinished` event.
@external(javascript, "roblox:event_once", "PromptProductPurchaseFinished")
pub fn once_prompt_product_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(Int, Int, Bool) -> Nil,
) -> Connection

/// Yields until `MarketplaceService.PromptProductPurchaseFinished` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptProductPurchaseFinished")
pub fn wait_prompt_product_purchase_finished(
  self: Instance(MarketplaceService),
  yield: Yield,
) -> #(Int, Int, Bool)

/// Connects to the `MarketplaceService.PromptPurchaseFinished` event.
@external(javascript, "roblox:event_connect", "PromptPurchaseFinished")
pub fn on_prompt_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(Instance(Unknown), Int, Bool) -> Nil,
) -> Connection

/// Connects once to the `MarketplaceService.PromptPurchaseFinished` event.
@external(javascript, "roblox:event_once", "PromptPurchaseFinished")
pub fn once_prompt_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(Instance(Unknown), Int, Bool) -> Nil,
) -> Connection

/// Yields until `MarketplaceService.PromptPurchaseFinished` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptPurchaseFinished")
pub fn wait_prompt_purchase_finished(
  self: Instance(MarketplaceService),
  yield: Yield,
) -> #(Instance(Unknown), Int, Bool)

/// Connects to the `MarketplaceService.PromptRobloxSubscriptionPurchaseFinished` event.
@external(javascript, "roblox:event_connect", "PromptRobloxSubscriptionPurchaseFinished")
pub fn on_prompt_roblox_subscription_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(Instance(Player), Bool) -> Nil,
) -> Connection

/// Connects once to the `MarketplaceService.PromptRobloxSubscriptionPurchaseFinished` event.
@external(javascript, "roblox:event_once", "PromptRobloxSubscriptionPurchaseFinished")
pub fn once_prompt_roblox_subscription_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(Instance(Player), Bool) -> Nil,
) -> Connection

/// Yields until `MarketplaceService.PromptRobloxSubscriptionPurchaseFinished` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptRobloxSubscriptionPurchaseFinished")
pub fn wait_prompt_roblox_subscription_purchase_finished(
  self: Instance(MarketplaceService),
  yield: Yield,
) -> #(Instance(Player), Bool)

/// Connects to the `MarketplaceService.PromptSubscriptionPurchaseFinished` event.
@external(javascript, "roblox:event_connect", "PromptSubscriptionPurchaseFinished")
pub fn on_prompt_subscription_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(Instance(Player), String, Bool) -> Nil,
) -> Connection

/// Connects once to the `MarketplaceService.PromptSubscriptionPurchaseFinished` event.
@external(javascript, "roblox:event_once", "PromptSubscriptionPurchaseFinished")
pub fn once_prompt_subscription_purchase_finished(
  self: Instance(MarketplaceService),
  notify: fn(Instance(Player), String, Bool) -> Nil,
) -> Connection

/// Yields until `MarketplaceService.PromptSubscriptionPurchaseFinished` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptSubscriptionPurchaseFinished")
pub fn wait_prompt_subscription_purchase_finished(
  self: Instance(MarketplaceService),
  yield: Yield,
) -> #(Instance(Player), String, Bool)

/// Assigns the `MarketplaceService.ProcessReceipt` callback.
@external(javascript, "roblox:callback_set", "ProcessReceipt")
pub fn set_process_receipt(
  self: Instance(MarketplaceService),
  callback: fn(Variant) -> product_purchase_decision.ProductPurchaseDecision,
) -> Nil
