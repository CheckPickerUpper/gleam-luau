import roblox/types.{
  type ClassToken, type Connection, type Instance, type LuauFunction,
  type MessagingService, type Variant, type Yield,
}

/// Class token for narrowing values to `MessagingService`.
pub fn class() -> ClassToken(Instance(MessagingService)) {
  types.class_token("MessagingService")
}

/// Returns the `MessagingService` singleton service.
@external(javascript, "roblox:service", "MessagingService")
pub fn service() -> Instance(MessagingService)

/// Calls `MessagingService:PublishAsync`.
@external(javascript, "roblox:yield_method", "PublishAsync")
pub fn publish_async(
  self: Instance(MessagingService),
  topic topic: String,
  message message: Variant,
  yield yield: Yield,
) -> Nil

/// Calls `MessagingService:SubscribeAsync`.
@external(javascript, "roblox:yield_method", "SubscribeAsync")
pub fn subscribe_async(
  self: Instance(MessagingService),
  topic topic: String,
  callback callback: LuauFunction,
  yield yield: Yield,
) -> Connection
