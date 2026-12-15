import roblox/types.{
  type ClassToken, type Connection, type Instance, type Player, type RemoteEvent,
  type Variant, type Yield,
}

/// Class token for narrowing values to `RemoteEvent`.
pub fn class() -> ClassToken(Instance(RemoteEvent)) {
  types.class_token("RemoteEvent")
}

/// Creates a new `RemoteEvent` instance.
@external(javascript, "roblox:new", "RemoteEvent")
pub fn new() -> Instance(RemoteEvent)

/// Calls `RemoteEvent:FireAllClients`.
@external(javascript, "roblox:method", "FireAllClients")
pub fn fire_all_clients(
  self: Instance(RemoteEvent),
  arguments arguments: Variant,
) -> Nil

/// Calls `RemoteEvent:FireClient`.
@external(javascript, "roblox:method", "FireClient")
pub fn fire_client(
  self: Instance(RemoteEvent),
  player player: Instance(Player),
  arguments arguments: Variant,
) -> Nil

/// Calls `RemoteEvent:FireServer`.
@external(javascript, "roblox:method", "FireServer")
pub fn fire_server(
  self: Instance(RemoteEvent),
  arguments arguments: Variant,
) -> Nil

/// Connects to the `RemoteEvent.OnClientEvent` event.
@external(javascript, "roblox:event_connect", "OnClientEvent")
pub fn on_on_client_event(
  self: Instance(RemoteEvent),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Connects once to the `RemoteEvent.OnClientEvent` event.
@external(javascript, "roblox:event_once", "OnClientEvent")
pub fn once_on_client_event(
  self: Instance(RemoteEvent),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Yields until `RemoteEvent.OnClientEvent` fires.
@external(javascript, "roblox:event_wait", "OnClientEvent")
pub fn wait_on_client_event(
  self: Instance(RemoteEvent),
  yield: Yield,
) -> Variant

/// Connects to the `RemoteEvent.OnServerEvent` event.
@external(javascript, "roblox:event_connect", "OnServerEvent")
pub fn on_on_server_event(
  self: Instance(RemoteEvent),
  notify: fn(Instance(Player), Variant) -> Nil,
) -> Connection

/// Connects once to the `RemoteEvent.OnServerEvent` event.
@external(javascript, "roblox:event_once", "OnServerEvent")
pub fn once_on_server_event(
  self: Instance(RemoteEvent),
  notify: fn(Instance(Player), Variant) -> Nil,
) -> Connection

/// Yields until `RemoteEvent.OnServerEvent` fires.
@external(javascript, "roblox:event_wait_tuple", "OnServerEvent")
pub fn wait_on_server_event(
  self: Instance(RemoteEvent),
  yield: Yield,
) -> #(Instance(Player), Variant)
