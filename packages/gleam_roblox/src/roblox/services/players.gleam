import gleam/option.{type Option}
import roblox/enums/asset_type_verification
import roblox/enums/humanoid_rig_type
import roblox/enums/player_exit_reason
import roblox/enums/thumbnail_size
import roblox/enums/thumbnail_type
import roblox/types.{
  type Array, type BanHistoryPages, type ClassToken, type Connection,
  type FriendPages, type HumanoidDescription, type Instance, type Model,
  type PVInstance, type Pages, type Player, type Players, type Unknown,
  type User, type Variant, type Yield,
}

/// Class token for narrowing values to `Players`.
pub fn class() -> ClassToken(Instance(Players)) {
  types.class_token("Players")
}

/// Returns the `Players` singleton service.
@external(javascript, "roblox:service", "Players")
pub fn service() -> Instance(Players)

/// Reads the `BanningEnabled` property of `Players`.
@external(javascript, "roblox:get", "BanningEnabled")
pub fn banning_enabled(self: Instance(Players)) -> Bool

/// Sets the `BanningEnabled` property of `Players`.
@external(javascript, "roblox:set", "BanningEnabled")
pub fn set_banning_enabled(self: Instance(Players), value value: Bool) -> Nil

/// Reads the `BubbleChat` property of `Players`.
@external(javascript, "roblox:get", "BubbleChat")
pub fn bubble_chat(self: Instance(Players)) -> Bool

/// Reads the `CharacterAutoLoads` property of `Players`.
@external(javascript, "roblox:get", "CharacterAutoLoads")
pub fn character_auto_loads(self: Instance(Players)) -> Bool

/// Sets the `CharacterAutoLoads` property of `Players`.
@external(javascript, "roblox:set", "CharacterAutoLoads")
pub fn set_character_auto_loads(
  self: Instance(Players),
  value value: Bool,
) -> Nil

/// Reads the `ClassicChat` property of `Players`.
@external(javascript, "roblox:get", "ClassicChat")
pub fn classic_chat(self: Instance(Players)) -> Bool

/// Reads the `LocalPlayer` property of `Players`.
@external(javascript, "roblox:get_option", "LocalPlayer")
pub fn local_player(self: Instance(Players)) -> Option(Instance(Player))

/// Reads the `MaxPlayers` property of `Players`.
@external(javascript, "roblox:get", "MaxPlayers")
pub fn max_players(self: Instance(Players)) -> Int

/// Reads the `PreferredPlayers` property of `Players`.
@external(javascript, "roblox:get", "PreferredPlayers")
pub fn preferred_players(self: Instance(Players)) -> Int

/// Reads the `RespawnTime` property of `Players`.
@external(javascript, "roblox:get", "RespawnTime")
pub fn respawn_time(self: Instance(Players)) -> Float

/// Sets the `RespawnTime` property of `Players`.
@external(javascript, "roblox:set", "RespawnTime")
pub fn set_respawn_time(self: Instance(Players), value value: Float) -> Nil

/// Reads the `UseStrafingAnimations` property of `Players`.
@external(javascript, "roblox:get", "UseStrafingAnimations")
pub fn use_strafing_animations(self: Instance(Players)) -> Bool

/// Sets the `UseStrafingAnimations` property of `Players`.
@external(javascript, "roblox:set", "UseStrafingAnimations")
pub fn set_use_strafing_animations(
  self: Instance(Players),
  value value: Bool,
) -> Nil

/// Calls `Players:GetPlayerByUserId`.
@external(javascript, "roblox:method_option", "GetPlayerByUserId")
pub fn get_player_by_user_id(
  self: Instance(Players),
  user_id user_id: User,
) -> Option(Instance(Player))

/// Calls `Players:GetPlayerFromCharacter`.
@external(javascript, "roblox:method_option", "GetPlayerFromCharacter")
pub fn get_player_from_character(
  self: Instance(Players),
  character character: Instance(PVInstance(Model(sub_1))),
) -> Option(Instance(Player))

/// Calls `Players:GetPlayers`.
@external(javascript, "roblox:method_array", "GetPlayers")
pub fn get_players(self: Instance(Players)) -> Array(Instance(Unknown))

/// Calls `Players:BanAsync`.
@external(javascript, "roblox:yield_method", "BanAsync")
pub fn ban_async(
  self: Instance(Players),
  config config: Variant,
  yield yield: Yield,
) -> Nil

/// Calls `Players:CreateHumanoidModelFromDescriptionAsync`.
@external(javascript, "roblox:yield_method_option", "CreateHumanoidModelFromDescriptionAsync")
pub fn create_humanoid_model_from_description_async(
  self: Instance(Players),
  description description: Instance(HumanoidDescription),
  rig_type rig_type: humanoid_rig_type.HumanoidRigType,
  asset_type_verification asset_type_verification: asset_type_verification.AssetTypeVerification,
  yield yield: Yield,
) -> Option(Instance(PVInstance(Model(Unknown))))

/// Calls `Players:CreateHumanoidModelFromUserIdAsync`.
@external(javascript, "roblox:yield_method_option", "CreateHumanoidModelFromUserIdAsync")
pub fn create_humanoid_model_from_user_id_async(
  self: Instance(Players),
  user_id user_id: User,
  yield yield: Yield,
) -> Option(Instance(PVInstance(Model(Unknown))))

/// Calls `Players:GetBanHistoryAsync`.
@external(javascript, "roblox:yield_method_option", "GetBanHistoryAsync")
pub fn get_ban_history_async(
  self: Instance(Players),
  user_id user_id: User,
  yield yield: Yield,
) -> Option(Instance(Pages(BanHistoryPages)))

/// Calls `Players:GetCharacterAppearanceInfoAsync`.
@external(javascript, "roblox:yield_method", "GetCharacterAppearanceInfoAsync")
pub fn get_character_appearance_info_async(
  self: Instance(Players),
  user_id user_id: User,
  yield yield: Yield,
) -> Variant

/// Calls `Players:GetFriendsAsync`.
@external(javascript, "roblox:yield_method_option", "GetFriendsAsync")
pub fn get_friends_async(
  self: Instance(Players),
  user_id user_id: User,
  yield yield: Yield,
) -> Option(Instance(Pages(FriendPages)))

/// Calls `Players:GetHumanoidDescriptionFromOutfitIdAsync`.
@external(javascript, "roblox:yield_method_option", "GetHumanoidDescriptionFromOutfitIdAsync")
pub fn get_humanoid_description_from_outfit_id_async(
  self: Instance(Players),
  outfit_id outfit_id: Int,
  yield yield: Yield,
) -> Option(Instance(HumanoidDescription))

/// Calls `Players:GetHumanoidDescriptionFromUserIdAsync`.
@external(javascript, "roblox:yield_method_option", "GetHumanoidDescriptionFromUserIdAsync")
pub fn get_humanoid_description_from_user_id_async(
  self: Instance(Players),
  user_id user_id: User,
  yield yield: Yield,
) -> Option(Instance(HumanoidDescription))

/// Calls `Players:GetNameFromUserIdAsync`.
@external(javascript, "roblox:yield_method", "GetNameFromUserIdAsync")
pub fn get_name_from_user_id_async(
  self: Instance(Players),
  user_id user_id: User,
  yield yield: Yield,
) -> String

/// Calls `Players:GetProfileConfigurationFromUserIdAsync`.
@external(javascript, "roblox:yield_method", "GetProfileConfigurationFromUserIdAsync")
pub fn get_profile_configuration_from_user_id_async(
  self: Instance(Players),
  user_id user_id: User,
  yield yield: Yield,
) -> Variant

/// Calls `Players:GetUserIdFromNameAsync`.
@external(javascript, "roblox:yield_method", "GetUserIdFromNameAsync")
pub fn get_user_id_from_name_async(
  self: Instance(Players),
  user_name user_name: String,
  yield yield: Yield,
) -> Int

/// Calls `Players:GetUserThumbnailAsync`.
@external(javascript, "roblox:yield_method", "GetUserThumbnailAsync")
pub fn get_user_thumbnail_async(
  self: Instance(Players),
  user_id user_id: User,
  thumbnail_type thumbnail_type: thumbnail_type.ThumbnailType,
  thumbnail_size thumbnail_size: thumbnail_size.ThumbnailSize,
  yield yield: Yield,
) -> Variant

/// Calls `Players:UnbanAsync`.
@external(javascript, "roblox:yield_method", "UnbanAsync")
pub fn unban_async(
  self: Instance(Players),
  config config: Variant,
  yield yield: Yield,
) -> Nil

/// Connects to the `Players.PlayerAdded` event.
@external(javascript, "roblox:event_connect", "PlayerAdded")
pub fn on_player_added(
  self: Instance(Players),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `Players.PlayerAdded` event.
@external(javascript, "roblox:event_once", "PlayerAdded")
pub fn once_player_added(
  self: Instance(Players),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `Players.PlayerAdded` fires.
@external(javascript, "roblox:event_wait", "PlayerAdded")
pub fn wait_player_added(
  self: Instance(Players),
  yield: Yield,
) -> Instance(Player)

/// Connects to the `Players.PlayerMembershipChanged` event.
@external(javascript, "roblox:event_connect", "PlayerMembershipChanged")
pub fn on_player_membership_changed(
  self: Instance(Players),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `Players.PlayerMembershipChanged` event.
@external(javascript, "roblox:event_once", "PlayerMembershipChanged")
pub fn once_player_membership_changed(
  self: Instance(Players),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `Players.PlayerMembershipChanged` fires.
@external(javascript, "roblox:event_wait", "PlayerMembershipChanged")
pub fn wait_player_membership_changed(
  self: Instance(Players),
  yield: Yield,
) -> Instance(Player)

/// Connects to the `Players.PlayerRemoving` event.
@external(javascript, "roblox:event_connect", "PlayerRemoving")
pub fn on_player_removing(
  self: Instance(Players),
  notify: fn(Instance(Player), player_exit_reason.PlayerExitReason) -> Nil,
) -> Connection

/// Connects once to the `Players.PlayerRemoving` event.
@external(javascript, "roblox:event_once", "PlayerRemoving")
pub fn once_player_removing(
  self: Instance(Players),
  notify: fn(Instance(Player), player_exit_reason.PlayerExitReason) -> Nil,
) -> Connection

/// Yields until `Players.PlayerRemoving` fires.
@external(javascript, "roblox:event_wait_tuple", "PlayerRemoving")
pub fn wait_player_removing(
  self: Instance(Players),
  yield: Yield,
) -> #(Instance(Player), player_exit_reason.PlayerExitReason)

/// Connects to the `Players.UserSubscriptionStatusChanged` event.
@external(javascript, "roblox:event_connect", "UserSubscriptionStatusChanged")
pub fn on_user_subscription_status_changed(
  self: Instance(Players),
  notify: fn(Instance(Player), String) -> Nil,
) -> Connection

/// Connects once to the `Players.UserSubscriptionStatusChanged` event.
@external(javascript, "roblox:event_once", "UserSubscriptionStatusChanged")
pub fn once_user_subscription_status_changed(
  self: Instance(Players),
  notify: fn(Instance(Player), String) -> Nil,
) -> Connection

/// Yields until `Players.UserSubscriptionStatusChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "UserSubscriptionStatusChanged")
pub fn wait_user_subscription_status_changed(
  self: Instance(Players),
  yield: Yield,
) -> #(Instance(Player), String)
