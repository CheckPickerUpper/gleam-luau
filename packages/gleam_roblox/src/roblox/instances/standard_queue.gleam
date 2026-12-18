import roblox/types.{
  type Array, type ClassToken, type Connection, type Instance, type LuauFunction,
  type StandardQueue, type Variant, type Yield,
}

/// Class token for narrowing values to `StandardQueue`.
pub fn class() -> ClassToken(Instance(StandardQueue)) {
  types.class_token("StandardQueue")
}

/// Calls `StandardQueue:BatchCommitAsync`.
@external(javascript, "roblox:yield_method", "BatchCommitAsync")
pub fn batch_commit_async(
  self: Instance(StandardQueue),
  group group: String,
  message_ids message_ids: Array(Variant),
  yield yield: Yield,
) -> Nil

/// Calls `StandardQueue:PublishAsync`.
@external(javascript, "roblox:yield_method", "PublishAsync")
pub fn publish_async(
  self: Instance(StandardQueue),
  message_value message_value: Variant,
  message_key message_key: String,
  yield yield: Yield,
) -> Nil

/// Calls `StandardQueue:SubscribeAsync`.
@external(javascript, "roblox:yield_method", "SubscribeAsync")
pub fn subscribe_async(
  self: Instance(StandardQueue),
  group group: String,
  callback callback: LuauFunction,
  yield yield: Yield,
) -> Connection
