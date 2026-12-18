import roblox/types.{
  type Array, type ClassToken, type Instance, type User, type UserService,
  type Variant, type Yield,
}

/// Class token for narrowing values to `UserService`.
pub fn class() -> ClassToken(Instance(UserService)) {
  types.class_token("UserService")
}

/// Returns the `UserService` singleton service.
@external(javascript, "roblox:service", "UserService")
pub fn service() -> Instance(UserService)

/// Calls `UserService:GetUserFromGlobalUserIdAsync`.
@external(javascript, "roblox:yield_method", "GetUserFromGlobalUserIdAsync")
pub fn get_user_from_global_user_id_async(
  self: Instance(UserService),
  user_id user_id: Int,
  yield yield: Yield,
) -> User

/// Calls `UserService:GetUserInfosByUserIdsAsync`.
@external(javascript, "roblox:yield_method_array", "GetUserInfosByUserIdsAsync")
pub fn get_user_infos_by_user_ids_async(
  self: Instance(UserService),
  user_ids user_ids: Array(Variant),
  yield yield: Yield,
) -> Array(Variant)
