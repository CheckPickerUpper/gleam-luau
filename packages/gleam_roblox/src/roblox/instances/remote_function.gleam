import roblox/types.{
  type ClassToken, type Instance, type Player, type RemoteFunction, type Variant,
  type Yield,
}

/// Class token for narrowing values to `RemoteFunction`.
pub fn class() -> ClassToken(Instance(RemoteFunction)) {
  types.class_token("RemoteFunction")
}

/// Creates a new `RemoteFunction` instance.
@external(javascript, "roblox:new", "RemoteFunction")
pub fn new() -> Instance(RemoteFunction)

/// Calls `RemoteFunction:InvokeClient`.
@external(javascript, "roblox:yield_method", "InvokeClient")
pub fn invoke_client(
  self: Instance(RemoteFunction),
  player player: Instance(Player),
  arguments arguments: Variant,
  yield yield: Yield,
) -> Variant

/// Calls `RemoteFunction:InvokeServer`.
@external(javascript, "roblox:yield_method", "InvokeServer")
pub fn invoke_server(
  self: Instance(RemoteFunction),
  arguments arguments: Variant,
  yield yield: Yield,
) -> Variant

/// Assigns the `RemoteFunction.OnClientInvoke` callback.
@external(javascript, "roblox:callback_set", "OnClientInvoke")
pub fn set_on_client_invoke(
  self: Instance(RemoteFunction),
  callback: fn(Variant) -> Variant,
) -> Nil

/// Assigns the `RemoteFunction.OnServerInvoke` callback.
@external(javascript, "roblox:callback_set", "OnServerInvoke")
pub fn set_on_server_invoke(
  self: Instance(RemoteFunction),
  callback: fn(Instance(Player), Variant) -> Variant,
) -> Nil
