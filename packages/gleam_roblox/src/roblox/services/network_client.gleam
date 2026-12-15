import roblox/types.{
  type ClassToken, type Connection, type Instance, type NetworkClient,
  type Unknown, type Yield,
}

/// Class token for narrowing values to `NetworkClient`.
pub fn class() -> ClassToken(Instance(NetworkClient)) {
  types.class_token("NetworkClient")
}

/// Returns the `NetworkClient` singleton service.
@external(javascript, "roblox:service", "NetworkClient")
pub fn service() -> Instance(NetworkClient)

/// Connects to the `NetworkClient.ConnectionAccepted` event.
@external(javascript, "roblox:event_connect", "ConnectionAccepted")
pub fn on_connection_accepted(
  self: Instance(NetworkClient),
  notify: fn(String, Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `NetworkClient.ConnectionAccepted` event.
@external(javascript, "roblox:event_once", "ConnectionAccepted")
pub fn once_connection_accepted(
  self: Instance(NetworkClient),
  notify: fn(String, Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `NetworkClient.ConnectionAccepted` fires.
@external(javascript, "roblox:event_wait_tuple", "ConnectionAccepted")
pub fn wait_connection_accepted(
  self: Instance(NetworkClient),
  yield: Yield,
) -> #(String, Instance(Unknown))

/// Connects to the `NetworkClient.ConnectionFailed` event.
@external(javascript, "roblox:event_connect", "ConnectionFailed")
pub fn on_connection_failed(
  self: Instance(NetworkClient),
  notify: fn(String, Int) -> Nil,
) -> Connection

/// Connects once to the `NetworkClient.ConnectionFailed` event.
@external(javascript, "roblox:event_once", "ConnectionFailed")
pub fn once_connection_failed(
  self: Instance(NetworkClient),
  notify: fn(String, Int) -> Nil,
) -> Connection

/// Yields until `NetworkClient.ConnectionFailed` fires.
@external(javascript, "roblox:event_wait_tuple", "ConnectionFailed")
pub fn wait_connection_failed(
  self: Instance(NetworkClient),
  yield: Yield,
) -> #(String, Int)
