import roblox/types.{
  type Actor, type ClassToken, type Connection, type Instance, type LuauFunction,
  type Model, type PVInstance, type Variant,
}

/// Class token for narrowing values to `Actor`.
pub fn class() -> ClassToken(Instance(PVInstance(Model(Actor)))) {
  types.class_token("Actor")
}

/// Creates a new `Actor` instance.
@external(javascript, "roblox:new", "Actor")
pub fn new() -> Instance(PVInstance(Model(Actor)))

/// Calls `Actor:BindToMessage`.
@external(javascript, "roblox:method", "BindToMessage")
pub fn bind_to_message(
  self: Instance(PVInstance(Model(Actor))),
  topic topic: String,
  function function: LuauFunction,
) -> Connection

/// Calls `Actor:BindToMessageParallel`.
@external(javascript, "roblox:method", "BindToMessageParallel")
pub fn bind_to_message_parallel(
  self: Instance(PVInstance(Model(Actor))),
  topic topic: String,
  function function: LuauFunction,
) -> Connection

/// Calls `Actor:SendMessage`.
@external(javascript, "roblox:method", "SendMessage")
pub fn send_message(
  self: Instance(PVInstance(Model(Actor))),
  topic topic: String,
  message message: Variant,
) -> Nil
