import roblox/types.{type ClassToken, type Instance, type MessageBusService}

/// Class token for narrowing values to `MessageBusService`.
pub fn class() -> ClassToken(Instance(MessageBusService)) {
  types.class_token("MessageBusService")
}

/// Returns the `MessageBusService` singleton service.
@external(javascript, "roblox:service", "MessageBusService")
pub fn service() -> Instance(MessageBusService)
