import roblox/types.{type ClassToken, type CloudCRUDService, type Instance}

/// Class token for narrowing values to `CloudCRUDService`.
pub fn class() -> ClassToken(Instance(CloudCRUDService)) {
  types.class_token("CloudCRUDService")
}

/// Returns the `CloudCRUDService` singleton service.
@external(javascript, "roblox:service", "CloudCRUDService")
pub fn service() -> Instance(CloudCRUDService)
