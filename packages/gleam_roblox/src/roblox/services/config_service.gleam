import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type ConfigService, type ConfigSnapshot, type Instance,
  type Player, type Variant, type Yield,
}

/// Class token for narrowing values to `ConfigService`.
pub fn class() -> ClassToken(Instance(ConfigService)) {
  types.class_token("ConfigService")
}

/// Returns the `ConfigService` singleton service.
@external(javascript, "roblox:service", "ConfigService")
pub fn service() -> Instance(ConfigService)

/// Calls `ConfigService:ClearTestingValue`.
@external(javascript, "roblox:method", "ClearTestingValue")
pub fn clear_testing_value(
  self: Instance(ConfigService),
  key key: String,
) -> Nil

/// Calls `ConfigService:SetTestingValue`.
@external(javascript, "roblox:method", "SetTestingValue")
pub fn set_testing_value(
  self: Instance(ConfigService),
  key key: String,
  value value: Variant,
) -> Nil

/// Calls `ConfigService:GetConfigAsync`.
@external(javascript, "roblox:yield_method_option", "GetConfigAsync")
pub fn get_config_async(
  self: Instance(ConfigService),
  yield yield: Yield,
) -> Option(ConfigSnapshot)

/// Calls `ConfigService:GetConfigForPlayerAsync`.
@external(javascript, "roblox:yield_method_option", "GetConfigForPlayerAsync")
pub fn get_config_for_player_async(
  self: Instance(ConfigService),
  player player: Instance(Player),
  yield yield: Yield,
) -> Option(ConfigSnapshot)
