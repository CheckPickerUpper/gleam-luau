import gleam/option.{type Option}
import roblox/enums/age_check_status
import roblox/enums/asset_type_verification
import roblox/enums/camera_mode
import roblox/enums/dev_camera_occlusion_mode
import roblox/enums/dev_computer_camera_movement_mode
import roblox/enums/dev_computer_movement_mode
import roblox/enums/dev_touch_camera_movement_mode
import roblox/enums/dev_touch_movement_mode
import roblox/enums/frustum_streaming_mode
import roblox/enums/membership_type
import roblox/enums/player_device_trust_level
import roblox/enums/player_presence
import roblox/enums/teleport_state
import roblox/enums/verified_level
import roblox/types.{
  type Array, type BasePart, type BrickColor, type ClassToken, type Connection,
  type HumanoidDescription, type Instance, type Model, type Mouse,
  type PVInstance, type Part, type Player, type SpawnLocation, type Team,
  type Unknown, type User, type Variant, type Vector3, type Yield,
}

/// Class token for narrowing values to `Player`.
pub fn class() -> ClassToken(Instance(Player)) {
  types.class_token("Player")
}

/// Reads the `AccountAge` property of `Player`.
@external(javascript, "roblox:get", "AccountAge")
pub fn account_age(self: Instance(Player)) -> Int

/// Reads the `AgeChecked` property of `Player`.
@external(javascript, "roblox:get", "AgeChecked")
pub fn age_checked(self: Instance(Player)) -> age_check_status.AgeCheckStatus

/// Reads the `AutoJumpEnabled` property of `Player`.
@external(javascript, "roblox:get", "AutoJumpEnabled")
pub fn auto_jump_enabled(self: Instance(Player)) -> Bool

/// Sets the `AutoJumpEnabled` property of `Player`.
@external(javascript, "roblox:set", "AutoJumpEnabled")
pub fn set_auto_jump_enabled(self: Instance(Player), value value: Bool) -> Nil

/// Reads the `CameraMaxZoomDistance` property of `Player`.
@external(javascript, "roblox:get", "CameraMaxZoomDistance")
pub fn camera_max_zoom_distance(self: Instance(Player)) -> Float

/// Sets the `CameraMaxZoomDistance` property of `Player`.
@external(javascript, "roblox:set", "CameraMaxZoomDistance")
pub fn set_camera_max_zoom_distance(
  self: Instance(Player),
  value value: Float,
) -> Nil

/// Reads the `CameraMinZoomDistance` property of `Player`.
@external(javascript, "roblox:get", "CameraMinZoomDistance")
pub fn camera_min_zoom_distance(self: Instance(Player)) -> Float

/// Sets the `CameraMinZoomDistance` property of `Player`.
@external(javascript, "roblox:set", "CameraMinZoomDistance")
pub fn set_camera_min_zoom_distance(
  self: Instance(Player),
  value value: Float,
) -> Nil

/// Reads the `CameraMode` property of `Player`.
@external(javascript, "roblox:get", "CameraMode")
pub fn camera_mode(self: Instance(Player)) -> camera_mode.CameraMode

/// Sets the `CameraMode` property of `Player`.
@external(javascript, "roblox:set", "CameraMode")
pub fn set_camera_mode(
  self: Instance(Player),
  value value: camera_mode.CameraMode,
) -> Nil

/// Reads the `CanLoadCharacterAppearance` property of `Player`.
@external(javascript, "roblox:get", "CanLoadCharacterAppearance")
pub fn can_load_character_appearance(self: Instance(Player)) -> Bool

/// Sets the `CanLoadCharacterAppearance` property of `Player`.
@external(javascript, "roblox:set", "CanLoadCharacterAppearance")
pub fn set_can_load_character_appearance(
  self: Instance(Player),
  value value: Bool,
) -> Nil

/// Reads the `Character` property of `Player`.
@external(javascript, "roblox:get_option", "Character")
pub fn character(
  self: Instance(Player),
) -> Option(Instance(PVInstance(Model(Unknown))))

/// Sets the `Character` property of `Player`.
@external(javascript, "roblox:set_option", "Character")
pub fn set_character(
  self: Instance(Player),
  value value: Option(Instance(PVInstance(Model(sub_1)))),
) -> Nil

/// Reads the `CharacterAppearanceId` property of `Player`.
@external(javascript, "roblox:get", "CharacterAppearanceId")
pub fn character_appearance_id(self: Instance(Player)) -> Int

/// Sets the `CharacterAppearanceId` property of `Player`.
@external(javascript, "roblox:set", "CharacterAppearanceId")
pub fn set_character_appearance_id(
  self: Instance(Player),
  value value: Int,
) -> Nil

/// Reads the `DevCameraOcclusionMode` property of `Player`.
@external(javascript, "roblox:get", "DevCameraOcclusionMode")
pub fn dev_camera_occlusion_mode(
  self: Instance(Player),
) -> dev_camera_occlusion_mode.DevCameraOcclusionMode

/// Sets the `DevCameraOcclusionMode` property of `Player`.
@external(javascript, "roblox:set", "DevCameraOcclusionMode")
pub fn set_dev_camera_occlusion_mode(
  self: Instance(Player),
  value value: dev_camera_occlusion_mode.DevCameraOcclusionMode,
) -> Nil

/// Reads the `DevComputerCameraMode` property of `Player`.
@external(javascript, "roblox:get", "DevComputerCameraMode")
pub fn dev_computer_camera_mode(
  self: Instance(Player),
) -> dev_computer_camera_movement_mode.DevComputerCameraMovementMode

/// Sets the `DevComputerCameraMode` property of `Player`.
@external(javascript, "roblox:set", "DevComputerCameraMode")
pub fn set_dev_computer_camera_mode(
  self: Instance(Player),
  value value: dev_computer_camera_movement_mode.DevComputerCameraMovementMode,
) -> Nil

/// Reads the `DevComputerMovementMode` property of `Player`.
@external(javascript, "roblox:get", "DevComputerMovementMode")
pub fn dev_computer_movement_mode(
  self: Instance(Player),
) -> dev_computer_movement_mode.DevComputerMovementMode

/// Sets the `DevComputerMovementMode` property of `Player`.
@external(javascript, "roblox:set", "DevComputerMovementMode")
pub fn set_dev_computer_movement_mode(
  self: Instance(Player),
  value value: dev_computer_movement_mode.DevComputerMovementMode,
) -> Nil

/// Reads the `DevEnableMouseLock` property of `Player`.
@external(javascript, "roblox:get", "DevEnableMouseLock")
pub fn dev_enable_mouse_lock(self: Instance(Player)) -> Bool

/// Sets the `DevEnableMouseLock` property of `Player`.
@external(javascript, "roblox:set", "DevEnableMouseLock")
pub fn set_dev_enable_mouse_lock(
  self: Instance(Player),
  value value: Bool,
) -> Nil

/// Reads the `DevTouchCameraMode` property of `Player`.
@external(javascript, "roblox:get", "DevTouchCameraMode")
pub fn dev_touch_camera_mode(
  self: Instance(Player),
) -> dev_touch_camera_movement_mode.DevTouchCameraMovementMode

/// Sets the `DevTouchCameraMode` property of `Player`.
@external(javascript, "roblox:set", "DevTouchCameraMode")
pub fn set_dev_touch_camera_mode(
  self: Instance(Player),
  value value: dev_touch_camera_movement_mode.DevTouchCameraMovementMode,
) -> Nil

/// Reads the `DevTouchMovementMode` property of `Player`.
@external(javascript, "roblox:get", "DevTouchMovementMode")
pub fn dev_touch_movement_mode(
  self: Instance(Player),
) -> dev_touch_movement_mode.DevTouchMovementMode

/// Sets the `DevTouchMovementMode` property of `Player`.
@external(javascript, "roblox:set", "DevTouchMovementMode")
pub fn set_dev_touch_movement_mode(
  self: Instance(Player),
  value value: dev_touch_movement_mode.DevTouchMovementMode,
) -> Nil

/// Reads the `DeviceTrustLevel` property of `Player`.
@external(javascript, "roblox:get", "DeviceTrustLevel")
pub fn device_trust_level(
  self: Instance(Player),
) -> player_device_trust_level.PlayerDeviceTrustLevel

/// Reads the `DisplayName` property of `Player`.
@external(javascript, "roblox:get", "DisplayName")
pub fn display_name(self: Instance(Player)) -> String

/// Sets the `DisplayName` property of `Player`.
@external(javascript, "roblox:set", "DisplayName")
pub fn set_display_name(self: Instance(Player), value value: String) -> Nil

/// Reads the `FollowUserId` property of `Player`.
@external(javascript, "roblox:get", "FollowUserId")
pub fn follow_user_id(self: Instance(Player)) -> Int

/// Reads the `FrustumStreaming` property of `Player`.
@external(javascript, "roblox:get", "FrustumStreaming")
pub fn frustum_streaming(
  self: Instance(Player),
) -> frustum_streaming_mode.FrustumStreamingMode

/// Sets the `FrustumStreaming` property of `Player`.
@external(javascript, "roblox:set", "FrustumStreaming")
pub fn set_frustum_streaming(
  self: Instance(Player),
  value value: frustum_streaming_mode.FrustumStreamingMode,
) -> Nil

/// Reads the `HasRobloxSubscription` property of `Player`.
@external(javascript, "roblox:get", "HasRobloxSubscription")
pub fn has_roblox_subscription(self: Instance(Player)) -> Bool

/// Reads the `HasVerifiedBadge` property of `Player`.
@external(javascript, "roblox:get", "HasVerifiedBadge")
pub fn has_verified_badge(self: Instance(Player)) -> Bool

/// Sets the `HasVerifiedBadge` property of `Player`.
@external(javascript, "roblox:set", "HasVerifiedBadge")
pub fn set_has_verified_badge(self: Instance(Player), value value: Bool) -> Nil

/// Reads the `HealthDisplayDistance` property of `Player`.
@external(javascript, "roblox:get", "HealthDisplayDistance")
pub fn health_display_distance(self: Instance(Player)) -> Float

/// Sets the `HealthDisplayDistance` property of `Player`.
@external(javascript, "roblox:set", "HealthDisplayDistance")
pub fn set_health_display_distance(
  self: Instance(Player),
  value value: Float,
) -> Nil

/// Reads the `MembershipType` property of `Player`.
@external(javascript, "roblox:get", "MembershipType")
pub fn membership_type(self: Instance(Player)) -> membership_type.MembershipType

/// Reads the `NameDisplayDistance` property of `Player`.
@external(javascript, "roblox:get", "NameDisplayDistance")
pub fn name_display_distance(self: Instance(Player)) -> Float

/// Sets the `NameDisplayDistance` property of `Player`.
@external(javascript, "roblox:set", "NameDisplayDistance")
pub fn set_name_display_distance(
  self: Instance(Player),
  value value: Float,
) -> Nil

/// Reads the `Neutral` property of `Player`.
@external(javascript, "roblox:get", "Neutral")
pub fn neutral(self: Instance(Player)) -> Bool

/// Sets the `Neutral` property of `Player`.
@external(javascript, "roblox:set", "Neutral")
pub fn set_neutral(self: Instance(Player), value value: Bool) -> Nil

/// Reads the `Presence` property of `Player`.
@external(javascript, "roblox:get", "Presence")
pub fn presence(self: Instance(Player)) -> player_presence.PlayerPresence

/// Reads the `ReplicationFocus` property of `Player`.
@external(javascript, "roblox:get_option", "ReplicationFocus")
pub fn replication_focus(self: Instance(Player)) -> Option(Instance(Unknown))

/// Sets the `ReplicationFocus` property of `Player`.
@external(javascript, "roblox:set_option", "ReplicationFocus")
pub fn set_replication_focus(
  self: Instance(Player),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `RespawnLocation` property of `Player`.
@external(javascript, "roblox:get_option", "RespawnLocation")
pub fn respawn_location(
  self: Instance(Player),
) -> Option(Instance(PVInstance(BasePart(Part(SpawnLocation)))))

/// Sets the `RespawnLocation` property of `Player`.
@external(javascript, "roblox:set_option", "RespawnLocation")
pub fn set_respawn_location(
  self: Instance(Player),
  value value: Option(Instance(PVInstance(BasePart(Part(SpawnLocation))))),
) -> Nil

/// Reads the `Team` property of `Player`.
@external(javascript, "roblox:get_option", "Team")
pub fn team(self: Instance(Player)) -> Option(Instance(Team))

/// Sets the `Team` property of `Player`.
@external(javascript, "roblox:set_option", "Team")
pub fn set_team(
  self: Instance(Player),
  value value: Option(Instance(Team)),
) -> Nil

/// Reads the `TeamColor` property of `Player`.
@external(javascript, "roblox:get", "TeamColor")
pub fn team_color(self: Instance(Player)) -> BrickColor

/// Sets the `TeamColor` property of `Player`.
@external(javascript, "roblox:set", "TeamColor")
pub fn set_team_color(self: Instance(Player), value value: BrickColor) -> Nil

/// Reads the `User` property of `Player`.
@external(javascript, "roblox:get", "User")
pub fn user(self: Instance(Player)) -> User

/// Reads the `UserId` property of `Player`.
@external(javascript, "roblox:get", "UserId")
pub fn user_id(self: Instance(Player)) -> Int

/// Sets the `UserId` property of `Player`.
@external(javascript, "roblox:set", "UserId")
pub fn set_user_id(self: Instance(Player), value value: Int) -> Nil

/// Calls `Player:AddReplicationFocus`.
@external(javascript, "roblox:method", "AddReplicationFocus")
pub fn add_replication_focus(
  self: Instance(Player),
  part part: Instance(PVInstance(BasePart(sub_1))),
) -> Nil

/// Calls `Player:ClearCachedAvatarAppearance`.
@external(javascript, "roblox:method", "ClearCachedAvatarAppearance")
pub fn clear_cached_avatar_appearance(self: Instance(Player)) -> Nil

/// Calls `Player:ClearCharacterAppearance`.
@external(javascript, "roblox:method", "ClearCharacterAppearance")
pub fn clear_character_appearance(self: Instance(Player)) -> Nil

/// Calls `Player:DistanceFromCharacter`.
@external(javascript, "roblox:method", "DistanceFromCharacter")
pub fn distance_from_character(
  self: Instance(Player),
  point point: Vector3,
) -> Float

/// Calls `Player:GetCameraState`.
@external(javascript, "roblox:method", "GetCameraState")
pub fn get_camera_state(self: Instance(Player)) -> Variant

/// Calls `Player:GetJoinData`.
@external(javascript, "roblox:method", "GetJoinData")
pub fn get_join_data(self: Instance(Player)) -> Variant

/// Calls `Player:GetMouse`.
@external(javascript, "roblox:method_option", "GetMouse")
pub fn get_mouse(self: Instance(Player)) -> Option(Instance(Mouse))

/// Calls `Player:GetNetworkPing`.
@external(javascript, "roblox:method", "GetNetworkPing")
pub fn get_network_ping(self: Instance(Player)) -> Float

/// Calls `Player:HasAppearanceLoaded`.
@external(javascript, "roblox:method", "HasAppearanceLoaded")
pub fn has_appearance_loaded(self: Instance(Player)) -> Bool

/// Calls `Player:IsVerified`.
@external(javascript, "roblox:method", "IsVerified")
pub fn is_verified(
  self: Instance(Player),
  level level: verified_level.VerifiedLevel,
) -> Bool

/// Calls `Player:Kick`.
@external(javascript, "roblox:method", "Kick")
pub fn kick(self: Instance(Player), message message: String) -> Nil

/// Calls `Player:Move`.
@external(javascript, "roblox:method", "Move")
pub fn move(
  self: Instance(Player),
  walk_direction walk_direction: Vector3,
  relative_to_camera relative_to_camera: Bool,
) -> Nil

/// Calls `Player:PromptAgeCheck`.
@external(javascript, "roblox:method", "PromptAgeCheck")
pub fn prompt_age_check(self: Instance(Player)) -> Nil

/// Calls `Player:RemoveReplicationFocus`.
@external(javascript, "roblox:method", "RemoveReplicationFocus")
pub fn remove_replication_focus(
  self: Instance(Player),
  part part: Instance(PVInstance(BasePart(sub_1))),
) -> Nil

/// Calls `Player:GetFriendsInServerAsync`.
@external(javascript, "roblox:yield_method_array", "GetFriendsInServerAsync")
pub fn get_friends_in_server_async(
  self: Instance(Player),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `Player:GetFriendsInUniverseAsync`.
@external(javascript, "roblox:yield_method_array", "GetFriendsInUniverseAsync")
pub fn get_friends_in_universe_async(
  self: Instance(Player),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `Player:GetFriendsOnlineAsync`.
@external(javascript, "roblox:yield_method_array", "GetFriendsOnlineAsync")
pub fn get_friends_online_async(
  self: Instance(Player),
  max_friends max_friends: Int,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `Player:GetFriendsWhoPlayedAsync`.
@external(javascript, "roblox:yield_method_array", "GetFriendsWhoPlayedAsync")
pub fn get_friends_who_played_async(
  self: Instance(Player),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `Player:IsFriendsWithAsync`.
@external(javascript, "roblox:yield_method", "IsFriendsWithAsync")
pub fn is_friends_with_async(
  self: Instance(Player),
  user_id user_id: User,
  yield yield: Yield,
) -> Bool

/// Calls `Player:IsInGroupAsync`.
@external(javascript, "roblox:yield_method", "IsInGroupAsync")
pub fn is_in_group_async(
  self: Instance(Player),
  group_id group_id: Int,
  yield yield: Yield,
) -> Bool

/// Calls `Player:LoadCharacterAsync`.
@external(javascript, "roblox:yield_method", "LoadCharacterAsync")
pub fn load_character_async(self: Instance(Player), yield yield: Yield) -> Nil

/// Calls `Player:LoadCharacterWithAvatarRulesAsync`.
@external(javascript, "roblox:yield_method", "LoadCharacterWithAvatarRulesAsync")
pub fn load_character_with_avatar_rules_async(
  self: Instance(Player),
  avatar_rules avatar_rules: Variant,
  yield yield: Yield,
) -> Nil

/// Calls `Player:LoadCharacterWithHumanoidDescriptionAsync`.
@external(javascript, "roblox:yield_method", "LoadCharacterWithHumanoidDescriptionAsync")
pub fn load_character_with_humanoid_description_async(
  self: Instance(Player),
  humanoid_description humanoid_description: Instance(HumanoidDescription),
  asset_type_verification asset_type_verification: asset_type_verification.AssetTypeVerification,
  yield yield: Yield,
) -> Nil

/// Calls `Player:RequestStreamAroundAsync`.
@external(javascript, "roblox:yield_method", "RequestStreamAroundAsync")
pub fn request_stream_around_async(
  self: Instance(Player),
  position position: Vector3,
  time_out time_out: Float,
  yield yield: Yield,
) -> Nil

/// Connects to the `Player.CharacterAdded` event.
@external(javascript, "roblox:event_connect", "CharacterAdded")
pub fn on_character_added(
  self: Instance(Player),
  notify: fn(Instance(PVInstance(Model(Unknown)))) -> Nil,
) -> Connection

/// Connects once to the `Player.CharacterAdded` event.
@external(javascript, "roblox:event_once", "CharacterAdded")
pub fn once_character_added(
  self: Instance(Player),
  notify: fn(Instance(PVInstance(Model(Unknown)))) -> Nil,
) -> Connection

/// Yields until `Player.CharacterAdded` fires.
@external(javascript, "roblox:event_wait", "CharacterAdded")
pub fn wait_character_added(
  self: Instance(Player),
  yield: Yield,
) -> Instance(PVInstance(Model(Unknown)))

/// Connects to the `Player.CharacterAppearanceLoaded` event.
@external(javascript, "roblox:event_connect", "CharacterAppearanceLoaded")
pub fn on_character_appearance_loaded(
  self: Instance(Player),
  notify: fn(Instance(PVInstance(Model(Unknown)))) -> Nil,
) -> Connection

/// Connects once to the `Player.CharacterAppearanceLoaded` event.
@external(javascript, "roblox:event_once", "CharacterAppearanceLoaded")
pub fn once_character_appearance_loaded(
  self: Instance(Player),
  notify: fn(Instance(PVInstance(Model(Unknown)))) -> Nil,
) -> Connection

/// Yields until `Player.CharacterAppearanceLoaded` fires.
@external(javascript, "roblox:event_wait", "CharacterAppearanceLoaded")
pub fn wait_character_appearance_loaded(
  self: Instance(Player),
  yield: Yield,
) -> Instance(PVInstance(Model(Unknown)))

/// Connects to the `Player.CharacterRemoving` event.
@external(javascript, "roblox:event_connect", "CharacterRemoving")
pub fn on_character_removing(
  self: Instance(Player),
  notify: fn(Instance(PVInstance(Model(Unknown)))) -> Nil,
) -> Connection

/// Connects once to the `Player.CharacterRemoving` event.
@external(javascript, "roblox:event_once", "CharacterRemoving")
pub fn once_character_removing(
  self: Instance(Player),
  notify: fn(Instance(PVInstance(Model(Unknown)))) -> Nil,
) -> Connection

/// Yields until `Player.CharacterRemoving` fires.
@external(javascript, "roblox:event_wait", "CharacterRemoving")
pub fn wait_character_removing(
  self: Instance(Player),
  yield: Yield,
) -> Instance(PVInstance(Model(Unknown)))

/// Connects to the `Player.Chatted` event.
@external(javascript, "roblox:event_connect", "Chatted")
pub fn on_chatted(
  self: Instance(Player),
  notify: fn(String, Option(Instance(Player))) -> Nil,
) -> Connection

/// Connects once to the `Player.Chatted` event.
@external(javascript, "roblox:event_once", "Chatted")
pub fn once_chatted(
  self: Instance(Player),
  notify: fn(String, Option(Instance(Player))) -> Nil,
) -> Connection

/// Yields until `Player.Chatted` fires.
@external(javascript, "roblox:event_wait_tuple", "Chatted")
pub fn wait_chatted(
  self: Instance(Player),
  yield: Yield,
) -> #(String, Option(Instance(Player)))

/// Connects to the `Player.EmotesLoaded` event.
@external(javascript, "roblox:event_connect", "EmotesLoaded")
pub fn on_emotes_loaded(
  self: Instance(Player),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `Player.EmotesLoaded` event.
@external(javascript, "roblox:event_once", "EmotesLoaded")
pub fn once_emotes_loaded(
  self: Instance(Player),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `Player.EmotesLoaded` fires.
@external(javascript, "roblox:event_wait", "EmotesLoaded")
pub fn wait_emotes_loaded(self: Instance(Player), yield: Yield) -> Nil

/// Connects to the `Player.Idled` event.
@external(javascript, "roblox:event_connect", "Idled")
pub fn on_idled(self: Instance(Player), notify: fn(Float) -> Nil) -> Connection

/// Connects once to the `Player.Idled` event.
@external(javascript, "roblox:event_once", "Idled")
pub fn once_idled(
  self: Instance(Player),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `Player.Idled` fires.
@external(javascript, "roblox:event_wait", "Idled")
pub fn wait_idled(self: Instance(Player), yield: Yield) -> Float

/// Connects to the `Player.OnTeleport` event.
@external(javascript, "roblox:event_connect", "OnTeleport")
pub fn on_on_teleport(
  self: Instance(Player),
  notify: fn(teleport_state.TeleportState, Int, String) -> Nil,
) -> Connection

/// Connects once to the `Player.OnTeleport` event.
@external(javascript, "roblox:event_once", "OnTeleport")
pub fn once_on_teleport(
  self: Instance(Player),
  notify: fn(teleport_state.TeleportState, Int, String) -> Nil,
) -> Connection

/// Yields until `Player.OnTeleport` fires.
@external(javascript, "roblox:event_wait_tuple", "OnTeleport")
pub fn wait_on_teleport(
  self: Instance(Player),
  yield: Yield,
) -> #(teleport_state.TeleportState, Int, String)
