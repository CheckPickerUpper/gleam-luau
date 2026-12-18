import roblox/types.{
  type Array, type BadgeService, type ClassToken, type Instance, type User,
  type Variant, type Yield,
}

/// Class token for narrowing values to `BadgeService`.
pub fn class() -> ClassToken(Instance(BadgeService)) {
  types.class_token("BadgeService")
}

/// Returns the `BadgeService` singleton service.
@external(javascript, "roblox:service", "BadgeService")
pub fn service() -> Instance(BadgeService)

/// Calls `BadgeService:AwardBadgeAsync`.
@external(javascript, "roblox:yield_method", "AwardBadgeAsync")
pub fn award_badge_async(
  self: Instance(BadgeService),
  user_id user_id: User,
  badge_id badge_id: Int,
  yield yield: Yield,
) -> Bool

/// Calls `BadgeService:CheckUserBadgesAsync`.
@external(javascript, "roblox:yield_method_array", "CheckUserBadgesAsync")
pub fn check_user_badges_async(
  self: Instance(BadgeService),
  user_id user_id: User,
  badge_ids badge_ids: Array(Variant),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `BadgeService:GetBadgeInfoAsync`.
@external(javascript, "roblox:yield_method", "GetBadgeInfoAsync")
pub fn get_badge_info_async(
  self: Instance(BadgeService),
  badge_id badge_id: Int,
  yield yield: Yield,
) -> Variant

/// Calls `BadgeService:GetUserBadgesAsync`.
@external(javascript, "roblox:yield_method_array", "GetUserBadgesAsync")
pub fn get_user_badges_async(
  self: Instance(BadgeService),
  user_id user_id: User,
  badge_ids badge_ids: Array(Variant),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `BadgeService:UserHasBadgeAsync`.
@external(javascript, "roblox:yield_method", "UserHasBadgeAsync")
pub fn user_has_badge_async(
  self: Instance(BadgeService),
  user_id user_id: User,
  badge_id badge_id: Int,
  yield yield: Yield,
) -> Bool
