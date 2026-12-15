import roblox/enums/connection_state
import roblox/types.{
  type ClassToken, type Connection, type Instance, type NotificationService,
  type Variant, type Yield,
}

/// Class token for narrowing values to `NotificationService`.
pub fn class() -> ClassToken(Instance(NotificationService)) {
  types.class_token("NotificationService")
}

/// Returns the `NotificationService` singleton service.
@external(javascript, "roblox:service", "NotificationService")
pub fn service() -> Instance(NotificationService)

/// Connects to the `NotificationService.Roblox17sConnectionChanged` event.
@external(javascript, "roblox:event_connect", "Roblox17sConnectionChanged")
pub fn on_roblox17s_connection_changed(
  self: Instance(NotificationService),
  notify: fn(String, connection_state.ConnectionState, String) -> Nil,
) -> Connection

/// Connects once to the `NotificationService.Roblox17sConnectionChanged` event.
@external(javascript, "roblox:event_once", "Roblox17sConnectionChanged")
pub fn once_roblox17s_connection_changed(
  self: Instance(NotificationService),
  notify: fn(String, connection_state.ConnectionState, String) -> Nil,
) -> Connection

/// Yields until `NotificationService.Roblox17sConnectionChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "Roblox17sConnectionChanged")
pub fn wait_roblox17s_connection_changed(
  self: Instance(NotificationService),
  yield: Yield,
) -> #(String, connection_state.ConnectionState, String)

/// Connects to the `NotificationService.Roblox17sEventReceived` event.
@external(javascript, "roblox:event_connect", "Roblox17sEventReceived")
pub fn on_roblox17s_event_received(
  self: Instance(NotificationService),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Connects once to the `NotificationService.Roblox17sEventReceived` event.
@external(javascript, "roblox:event_once", "Roblox17sEventReceived")
pub fn once_roblox17s_event_received(
  self: Instance(NotificationService),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Yields until `NotificationService.Roblox17sEventReceived` fires.
@external(javascript, "roblox:event_wait", "Roblox17sEventReceived")
pub fn wait_roblox17s_event_received(
  self: Instance(NotificationService),
  yield: Yield,
) -> Variant
