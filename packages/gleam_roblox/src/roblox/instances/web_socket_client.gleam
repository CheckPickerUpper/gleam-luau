import roblox/enums/web_socket_state
import roblox/types.{
  type ClassToken, type Connection, type Instance, type WebSocketClient,
  type Yield,
}

/// Class token for narrowing values to `WebSocketClient`.
pub fn class() -> ClassToken(Instance(WebSocketClient)) {
  types.class_token("WebSocketClient")
}

/// Reads the `ConnectionState` property of `WebSocketClient`.
@external(javascript, "roblox:get", "ConnectionState")
pub fn connection_state(
  self: Instance(WebSocketClient),
) -> web_socket_state.WebSocketState

/// Calls `WebSocketClient:Close`.
@external(javascript, "roblox:method", "Close")
pub fn close(self: Instance(WebSocketClient)) -> Nil

/// Calls `WebSocketClient:Send`.
@external(javascript, "roblox:method", "Send")
pub fn send(self: Instance(WebSocketClient), data data: String) -> Nil

/// Connects to the `WebSocketClient.Closed` event.
@external(javascript, "roblox:event_connect", "Closed")
pub fn on_closed(
  self: Instance(WebSocketClient),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `WebSocketClient.Closed` event.
@external(javascript, "roblox:event_once", "Closed")
pub fn once_closed(
  self: Instance(WebSocketClient),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `WebSocketClient.Closed` fires.
@external(javascript, "roblox:event_wait", "Closed")
pub fn wait_closed(self: Instance(WebSocketClient), yield: Yield) -> Nil

/// Connects to the `WebSocketClient.MessageReceived` event.
@external(javascript, "roblox:event_connect", "MessageReceived")
pub fn on_message_received(
  self: Instance(WebSocketClient),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `WebSocketClient.MessageReceived` event.
@external(javascript, "roblox:event_once", "MessageReceived")
pub fn once_message_received(
  self: Instance(WebSocketClient),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `WebSocketClient.MessageReceived` fires.
@external(javascript, "roblox:event_wait", "MessageReceived")
pub fn wait_message_received(
  self: Instance(WebSocketClient),
  yield: Yield,
) -> String

/// Connects to the `WebSocketClient.Opened` event.
@external(javascript, "roblox:event_connect", "Opened")
pub fn on_opened(
  self: Instance(WebSocketClient),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `WebSocketClient.Opened` event.
@external(javascript, "roblox:event_once", "Opened")
pub fn once_opened(
  self: Instance(WebSocketClient),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `WebSocketClient.Opened` fires.
@external(javascript, "roblox:event_wait", "Opened")
pub fn wait_opened(self: Instance(WebSocketClient), yield: Yield) -> Nil
