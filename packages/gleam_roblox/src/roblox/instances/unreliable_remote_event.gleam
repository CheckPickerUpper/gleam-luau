import roblox/types.{
  type ClassToken, type Connection, type Instance, type Player,
  type UnreliableRemoteEvent, type Variant, type Yield,
}

/// Class token for narrowing values to `UnreliableRemoteEvent`.
pub fn class() -> ClassToken(Instance(UnreliableRemoteEvent)) {
  types.class_token("UnreliableRemoteEvent")
}

/// Creates a new `UnreliableRemoteEvent` instance.
@external(javascript, "roblox:new", "UnreliableRemoteEvent")
pub fn new() -> Instance(UnreliableRemoteEvent)

/// Calls `UnreliableRemoteEvent:FireAllClients`.
@external(javascript, "roblox:method", "FireAllClients")
pub fn fire_all_clients(
  self: Instance(UnreliableRemoteEvent),
  arguments arguments: Variant,
) -> Nil

/// Calls `UnreliableRemoteEvent:FireClient`.
@external(javascript, "roblox:method", "FireClient")
pub fn fire_client(
  self: Instance(UnreliableRemoteEvent),
  player player: Instance(Player),
  arguments arguments: Variant,
) -> Nil

/// Calls `UnreliableRemoteEvent:FireServer`.
@external(javascript, "roblox:method", "FireServer")
pub fn fire_server(
  self: Instance(UnreliableRemoteEvent),
  arguments arguments: Variant,
) -> Nil

/// Connects to the `UnreliableRemoteEvent.OnClientEvent` event.
@external(javascript, "roblox:event_connect", "OnClientEvent")
pub fn on_on_client_event(
  self: Instance(UnreliableRemoteEvent),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Connects once to the `UnreliableRemoteEvent.OnClientEvent` event.
@external(javascript, "roblox:event_once", "OnClientEvent")
pub fn once_on_client_event(
  self: Instance(UnreliableRemoteEvent),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Yields until `UnreliableRemoteEvent.OnClientEvent` fires.
@external(javascript, "roblox:event_wait", "OnClientEvent")
pub fn wait_on_client_event(
  self: Instance(UnreliableRemoteEvent),
  yield: Yield,
) -> Variant

/// Connects to the `UnreliableRemoteEvent.OnServerEvent` event.
@external(javascript, "roblox:event_connect", "OnServerEvent")
pub fn on_on_server_event(
  self: Instance(UnreliableRemoteEvent),
  notify: fn(Instance(Player), Variant) -> Nil,
) -> Connection

/// Connects once to the `UnreliableRemoteEvent.OnServerEvent` event.
@external(javascript, "roblox:event_once", "OnServerEvent")
pub fn once_on_server_event(
  self: Instance(UnreliableRemoteEvent),
  notify: fn(Instance(Player), Variant) -> Nil,
) -> Connection

/// Yields until `UnreliableRemoteEvent.OnServerEvent` fires.
@external(javascript, "roblox:event_wait_tuple", "OnServerEvent")
pub fn wait_on_server_event(
  self: Instance(UnreliableRemoteEvent),
  yield: Yield,
) -> #(Instance(Player), Variant)
