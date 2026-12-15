import roblox/types.{type ClassToken, type Instance, type RtMessagingService}

/// Class token for narrowing values to `RtMessagingService`.
pub fn class() -> ClassToken(Instance(RtMessagingService)) {
  types.class_token("RtMessagingService")
}

/// Returns the `RtMessagingService` singleton service.
@external(javascript, "roblox:service", "RtMessagingService")
pub fn service() -> Instance(RtMessagingService)
