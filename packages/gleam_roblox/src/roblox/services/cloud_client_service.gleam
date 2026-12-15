import roblox/types.{type ClassToken, type CloudClientService, type Instance}

/// Class token for narrowing values to `CloudClientService`.
pub fn class() -> ClassToken(Instance(CloudClientService)) {
  types.class_token("CloudClientService")
}

/// Returns the `CloudClientService` singleton service.
@external(javascript, "roblox:service", "CloudClientService")
pub fn service() -> Instance(CloudClientService)
