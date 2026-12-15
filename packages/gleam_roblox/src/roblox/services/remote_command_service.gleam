import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type Player, type RemoteCommandService,
  type Signal, type Variant,
}

/// Class token for narrowing values to `RemoteCommandService`.
pub fn class() -> ClassToken(Instance(RemoteCommandService)) {
  types.class_token("RemoteCommandService")
}

/// Returns the `RemoteCommandService` singleton service.
@external(javascript, "roblox:service", "RemoteCommandService")
pub fn service() -> Instance(RemoteCommandService)

/// Calls `RemoteCommandService:GetExecutingPlayer`.
@external(javascript, "roblox:method_option", "GetExecutingPlayer")
pub fn get_executing_player(
  self: Instance(RemoteCommandService),
) -> Option(Instance(Player))

/// Calls `RemoteCommandService:GetReceivedUpdateSignal`.
@external(javascript, "roblox:method", "GetReceivedUpdateSignal")
pub fn get_received_update_signal(
  self: Instance(RemoteCommandService),
) -> Signal(Variant)

/// Calls `RemoteCommandService:GetStoppingSignal`.
@external(javascript, "roblox:method", "GetStoppingSignal")
pub fn get_stopping_signal(
  self: Instance(RemoteCommandService),
) -> Signal(Variant)

/// Calls `RemoteCommandService:SendUpdate`.
@external(javascript, "roblox:method", "SendUpdate")
pub fn send_update(
  self: Instance(RemoteCommandService),
  args args: Variant,
) -> Nil
