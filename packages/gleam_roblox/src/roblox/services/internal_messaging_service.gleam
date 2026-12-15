import roblox/types.{
  type ClassToken, type Instance, type InternalMessagingService,
}

/// Class token for narrowing values to `InternalMessagingService`.
pub fn class() -> ClassToken(Instance(InternalMessagingService)) {
  types.class_token("InternalMessagingService")
}

/// Returns the `InternalMessagingService` singleton service.
@external(javascript, "roblox:service", "InternalMessagingService")
pub fn service() -> Instance(InternalMessagingService)
