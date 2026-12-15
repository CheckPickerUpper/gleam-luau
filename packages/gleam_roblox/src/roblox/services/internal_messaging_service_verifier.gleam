import roblox/types.{
  type ClassToken, type Instance, type InternalMessagingServiceVerifier,
}

/// Class token for narrowing values to `InternalMessagingServiceVerifier`.
pub fn class() -> ClassToken(Instance(InternalMessagingServiceVerifier)) {
  types.class_token("InternalMessagingServiceVerifier")
}

/// Returns the `InternalMessagingServiceVerifier` singleton service.
@external(javascript, "roblox:service", "InternalMessagingServiceVerifier")
pub fn service() -> Instance(InternalMessagingServiceVerifier)
