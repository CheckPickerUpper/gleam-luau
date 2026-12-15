import roblox/types.{
  type ClassToken, type Instance, type Player, type PolicyService, type Variant,
  type Yield,
}

/// Class token for narrowing values to `PolicyService`.
pub fn class() -> ClassToken(Instance(PolicyService)) {
  types.class_token("PolicyService")
}

/// Returns the `PolicyService` singleton service.
@external(javascript, "roblox:service", "PolicyService")
pub fn service() -> Instance(PolicyService)

/// Calls `PolicyService:CanViewBrandProjectAsync`.
@external(javascript, "roblox:yield_method", "CanViewBrandProjectAsync")
pub fn can_view_brand_project_async(
  self: Instance(PolicyService),
  player player: Instance(Player),
  brand_project_id brand_project_id: String,
  yield yield: Yield,
) -> Bool

/// Calls `PolicyService:GetPolicyInfoForPlayerAsync`.
@external(javascript, "roblox:yield_method", "GetPolicyInfoForPlayerAsync")
pub fn get_policy_info_for_player_async(
  self: Instance(PolicyService),
  player player: Instance(sub_1),
  yield yield: Yield,
) -> Variant
