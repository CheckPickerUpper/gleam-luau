import roblox/types.{
  type ClassToken, type Connection, type Instance, type NetworkMarker,
  type Yield,
}

/// Class token for narrowing values to `NetworkMarker`.
pub fn class() -> ClassToken(Instance(NetworkMarker)) {
  types.class_token("NetworkMarker")
}

/// Connects to the `NetworkMarker.Received` event.
@external(javascript, "roblox:event_connect", "Received")
pub fn on_received(
  self: Instance(NetworkMarker),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `NetworkMarker.Received` event.
@external(javascript, "roblox:event_once", "Received")
pub fn once_received(
  self: Instance(NetworkMarker),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `NetworkMarker.Received` fires.
@external(javascript, "roblox:event_wait", "Received")
pub fn wait_received(self: Instance(NetworkMarker), yield: Yield) -> Nil
