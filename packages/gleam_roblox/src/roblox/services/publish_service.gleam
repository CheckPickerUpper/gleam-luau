import roblox/types.{type ClassToken, type Instance, type PublishService}

/// Class token for narrowing values to `PublishService`.
pub fn class() -> ClassToken(Instance(PublishService)) {
  types.class_token("PublishService")
}

/// Returns the `PublishService` singleton service.
@external(javascript, "roblox:service", "PublishService")
pub fn service() -> Instance(PublishService)
