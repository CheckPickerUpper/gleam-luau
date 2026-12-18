import gleam/option.{type Option}
import roblox/enums/group_membership_status
import roblox/types.{
  type Array, type ClassToken, type GroupService, type Instance, type Pages,
  type StandardPages, type User, type Variant, type Yield,
}

/// Class token for narrowing values to `GroupService`.
pub fn class() -> ClassToken(Instance(GroupService)) {
  types.class_token("GroupService")
}

/// Returns the `GroupService` singleton service.
@external(javascript, "roblox:service", "GroupService")
pub fn service() -> Instance(GroupService)

/// Calls `GroupService:GetAlliesAsync`.
@external(javascript, "roblox:yield_method_option", "GetAlliesAsync")
pub fn get_allies_async(
  self: Instance(GroupService),
  group_id group_id: Int,
  yield yield: Yield,
) -> Option(Instance(Pages(StandardPages)))

/// Calls `GroupService:GetEnemiesAsync`.
@external(javascript, "roblox:yield_method_option", "GetEnemiesAsync")
pub fn get_enemies_async(
  self: Instance(GroupService),
  group_id group_id: Int,
  yield yield: Yield,
) -> Option(Instance(Pages(StandardPages)))

/// Calls `GroupService:GetGroupInfoAsync`.
@external(javascript, "roblox:yield_method", "GetGroupInfoAsync")
pub fn get_group_info_async(
  self: Instance(GroupService),
  group_id group_id: Int,
  yield yield: Yield,
) -> Variant

/// Calls `GroupService:GetGroupsAsync`.
@external(javascript, "roblox:yield_method_array", "GetGroupsAsync")
pub fn get_groups_async(
  self: Instance(GroupService),
  user_id user_id: User,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `GroupService:GetRolesInGroupAsync`.
@external(javascript, "roblox:yield_method", "GetRolesInGroupAsync")
pub fn get_roles_in_group_async(
  self: Instance(GroupService),
  user_id user_id: User,
  group_id group_id: Int,
  yield yield: Yield,
) -> Variant

/// Calls `GroupService:PromptJoinAsync`.
@external(javascript, "roblox:yield_method", "PromptJoinAsync")
pub fn prompt_join_async(
  self: Instance(GroupService),
  group_id group_id: Int,
  yield yield: Yield,
) -> group_membership_status.GroupMembershipStatus
