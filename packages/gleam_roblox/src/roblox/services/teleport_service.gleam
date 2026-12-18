import gleam/option.{type Option}
import roblox/enums/prompt_experience_details_result
import roblox/enums/teleport_result
import roblox/types.{
  type Array, type ClassToken, type Connection, type Instance, type Player,
  type TeleportService, type Unknown, type User, type Variant, type Yield,
}

/// Class token for narrowing values to `TeleportService`.
pub fn class() -> ClassToken(Instance(TeleportService)) {
  types.class_token("TeleportService")
}

/// Returns the `TeleportService` singleton service.
@external(javascript, "roblox:service", "TeleportService")
pub fn service() -> Instance(TeleportService)

/// Calls `TeleportService:GetArrivingTeleportGui`.
@external(javascript, "roblox:method_option", "GetArrivingTeleportGui")
pub fn get_arriving_teleport_gui(
  self: Instance(TeleportService),
) -> Option(Instance(Unknown))

/// Calls `TeleportService:GetLocalPlayerTeleportData`.
@external(javascript, "roblox:method", "GetLocalPlayerTeleportData")
pub fn get_local_player_teleport_data(
  self: Instance(TeleportService),
) -> Variant

/// Calls `TeleportService:GetTeleportSetting`.
@external(javascript, "roblox:method", "GetTeleportSetting")
pub fn get_teleport_setting(
  self: Instance(TeleportService),
  setting setting: String,
) -> Variant

/// Calls `TeleportService:SetTeleportGui`.
@external(javascript, "roblox:method", "SetTeleportGui")
pub fn set_teleport_gui(
  self: Instance(TeleportService),
  gui gui: Instance(sub_1),
) -> Nil

/// Calls `TeleportService:SetTeleportSetting`.
@external(javascript, "roblox:method", "SetTeleportSetting")
pub fn set_teleport_setting(
  self: Instance(TeleportService),
  setting setting: String,
  value value: Variant,
) -> Nil

/// Calls `TeleportService:Teleport`.
@external(javascript, "roblox:method", "Teleport")
pub fn teleport(
  self: Instance(TeleportService),
  place_id place_id: Int,
  player player: Instance(sub_1),
  teleport_data teleport_data: Variant,
  custom_loading_screen custom_loading_screen: Instance(sub_2),
) -> Nil

/// Calls `TeleportService:GetPlayerPlaceInstanceAsync`.
@external(javascript, "roblox:yield_method", "GetPlayerPlaceInstanceAsync")
pub fn get_player_place_instance_async(
  self: Instance(TeleportService),
  user_id user_id: User,
  yield yield: Yield,
) -> Variant

/// Calls `TeleportService:PromptExperienceDetailsAsync`.
@external(javascript, "roblox:yield_method", "PromptExperienceDetailsAsync")
pub fn prompt_experience_details_async(
  self: Instance(TeleportService),
  player player: Instance(Player),
  universe_id universe_id: Int,
  yield yield: Yield,
) -> prompt_experience_details_result.PromptExperienceDetailsResult

/// Calls `TeleportService:TeleportAsync`.
@external(javascript, "roblox:yield_method_option", "TeleportAsync")
pub fn teleport_async(
  self: Instance(TeleportService),
  place_id place_id: Int,
  players players: Array(Instance(sub_1)),
  teleport_options teleport_options: Instance(sub_2),
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Connects to the `TeleportService.LocalPlayerArrivedFromTeleport` event.
@external(javascript, "roblox:event_connect", "LocalPlayerArrivedFromTeleport")
pub fn on_local_player_arrived_from_teleport(
  self: Instance(TeleportService),
  notify: fn(Instance(Unknown), Variant) -> Nil,
) -> Connection

/// Connects once to the `TeleportService.LocalPlayerArrivedFromTeleport` event.
@external(javascript, "roblox:event_once", "LocalPlayerArrivedFromTeleport")
pub fn once_local_player_arrived_from_teleport(
  self: Instance(TeleportService),
  notify: fn(Instance(Unknown), Variant) -> Nil,
) -> Connection

/// Yields until `TeleportService.LocalPlayerArrivedFromTeleport` fires.
@external(javascript, "roblox:event_wait_tuple", "LocalPlayerArrivedFromTeleport")
pub fn wait_local_player_arrived_from_teleport(
  self: Instance(TeleportService),
  yield: Yield,
) -> #(Instance(Unknown), Variant)

/// Connects to the `TeleportService.TeleportInitFailed` event.
@external(javascript, "roblox:event_connect", "TeleportInitFailed")
pub fn on_teleport_init_failed(
  self: Instance(TeleportService),
  notify: fn(
    Instance(Unknown),
    teleport_result.TeleportResult,
    String,
    Int,
    Instance(Unknown),
  ) -> Nil,
) -> Connection

/// Connects once to the `TeleportService.TeleportInitFailed` event.
@external(javascript, "roblox:event_once", "TeleportInitFailed")
pub fn once_teleport_init_failed(
  self: Instance(TeleportService),
  notify: fn(
    Instance(Unknown),
    teleport_result.TeleportResult,
    String,
    Int,
    Instance(Unknown),
  ) -> Nil,
) -> Connection

/// Yields until `TeleportService.TeleportInitFailed` fires.
@external(javascript, "roblox:event_wait_tuple", "TeleportInitFailed")
pub fn wait_teleport_init_failed(
  self: Instance(TeleportService),
  yield: Yield,
) -> #(
  Instance(Unknown),
  teleport_result.TeleportResult,
  String,
  Int,
  Instance(Unknown),
)
