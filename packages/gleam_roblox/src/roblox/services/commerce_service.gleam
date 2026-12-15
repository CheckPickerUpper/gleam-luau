import roblox/types.{
  type ClassToken, type CommerceService, type Connection, type Instance,
  type Player, type Variant, type Yield,
}

/// Class token for narrowing values to `CommerceService`.
pub fn class() -> ClassToken(Instance(CommerceService)) {
  types.class_token("CommerceService")
}

/// Returns the `CommerceService` singleton service.
@external(javascript, "roblox:service", "CommerceService")
pub fn service() -> Instance(CommerceService)

/// Calls `CommerceService:PromptCommerceProductPurchase`.
@external(javascript, "roblox:method", "PromptCommerceProductPurchase")
pub fn prompt_commerce_product_purchase(
  self: Instance(CommerceService),
  user user: Instance(Player),
  commerce_product_id commerce_product_id: String,
) -> Nil

/// Calls `CommerceService:PromptRealWorldCommerceBrowser`.
@external(javascript, "roblox:method", "PromptRealWorldCommerceBrowser")
pub fn prompt_real_world_commerce_browser(
  self: Instance(CommerceService),
  player player: Instance(Player),
  url url: String,
) -> Nil

/// Calls `CommerceService:GetCommerceProductInfoAsync`.
@external(javascript, "roblox:yield_method", "GetCommerceProductInfoAsync")
pub fn get_commerce_product_info_async(
  self: Instance(CommerceService),
  commerce_product_id commerce_product_id: String,
  yield yield: Yield,
) -> Variant

/// Calls `CommerceService:UserEligibleForRealWorldCommerceAsync`.
@external(javascript, "roblox:yield_method", "UserEligibleForRealWorldCommerceAsync")
pub fn user_eligible_for_real_world_commerce_async(
  self: Instance(CommerceService),
  yield yield: Yield,
) -> Bool

/// Connects to the `CommerceService.PromptCommerceProductPurchaseFinished` event.
@external(javascript, "roblox:event_connect", "PromptCommerceProductPurchaseFinished")
pub fn on_prompt_commerce_product_purchase_finished(
  self: Instance(CommerceService),
  notify: fn(Instance(Player), String) -> Nil,
) -> Connection

/// Connects once to the `CommerceService.PromptCommerceProductPurchaseFinished` event.
@external(javascript, "roblox:event_once", "PromptCommerceProductPurchaseFinished")
pub fn once_prompt_commerce_product_purchase_finished(
  self: Instance(CommerceService),
  notify: fn(Instance(Player), String) -> Nil,
) -> Connection

/// Yields until `CommerceService.PromptCommerceProductPurchaseFinished` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptCommerceProductPurchaseFinished")
pub fn wait_prompt_commerce_product_purchase_finished(
  self: Instance(CommerceService),
  yield: Yield,
) -> #(Instance(Player), String)
