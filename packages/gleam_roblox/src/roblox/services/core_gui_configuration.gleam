import gleam/option.{type Option}
import roblox/types.{
  type BaseCoreGuiConfiguration, type CapturesViewConfiguration, type ClassToken,
  type CoreGuiConfiguration, type Instance, type PlayerListConfiguration,
  type SelfViewConfiguration,
}

/// Class token for narrowing values to `CoreGuiConfiguration`.
pub fn class() -> ClassToken(Instance(CoreGuiConfiguration)) {
  types.class_token("CoreGuiConfiguration")
}

/// Returns the `CoreGuiConfiguration` singleton service.
@external(javascript, "roblox:service", "CoreGuiConfiguration")
pub fn service() -> Instance(CoreGuiConfiguration)

/// Reads the `CapturesViewConfiguration` property of `CoreGuiConfiguration`.
@external(javascript, "roblox:get_option", "CapturesViewConfiguration")
pub fn captures_view_configuration(
  self: Instance(CoreGuiConfiguration),
) -> Option(Instance(BaseCoreGuiConfiguration(CapturesViewConfiguration)))

/// Sets the `CapturesViewConfiguration` property of `CoreGuiConfiguration`.
@external(javascript, "roblox:set_option", "CapturesViewConfiguration")
pub fn set_captures_view_configuration(
  self: Instance(CoreGuiConfiguration),
  value value: Option(
    Instance(BaseCoreGuiConfiguration(CapturesViewConfiguration)),
  ),
) -> Nil

/// Reads the `PlayerListConfiguration` property of `CoreGuiConfiguration`.
@external(javascript, "roblox:get_option", "PlayerListConfiguration")
pub fn player_list_configuration(
  self: Instance(CoreGuiConfiguration),
) -> Option(Instance(BaseCoreGuiConfiguration(PlayerListConfiguration)))

/// Sets the `PlayerListConfiguration` property of `CoreGuiConfiguration`.
@external(javascript, "roblox:set_option", "PlayerListConfiguration")
pub fn set_player_list_configuration(
  self: Instance(CoreGuiConfiguration),
  value value: Option(
    Instance(BaseCoreGuiConfiguration(PlayerListConfiguration)),
  ),
) -> Nil

/// Reads the `SelfViewConfiguration` property of `CoreGuiConfiguration`.
@external(javascript, "roblox:get_option", "SelfViewConfiguration")
pub fn self_view_configuration(
  self: Instance(CoreGuiConfiguration),
) -> Option(Instance(BaseCoreGuiConfiguration(SelfViewConfiguration)))

/// Sets the `SelfViewConfiguration` property of `CoreGuiConfiguration`.
@external(javascript, "roblox:set_option", "SelfViewConfiguration")
pub fn set_self_view_configuration(
  self: Instance(CoreGuiConfiguration),
  value value: Option(Instance(BaseCoreGuiConfiguration(SelfViewConfiguration))),
) -> Nil
