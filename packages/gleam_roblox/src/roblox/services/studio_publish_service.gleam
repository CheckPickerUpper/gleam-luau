import roblox/types.{type ClassToken, type Instance, type StudioPublishService}

/// Class token for narrowing values to `StudioPublishService`.
pub fn class() -> ClassToken(Instance(StudioPublishService)) {
  types.class_token("StudioPublishService")
}

/// Returns the `StudioPublishService` singleton service.
@external(javascript, "roblox:service", "StudioPublishService")
pub fn service() -> Instance(StudioPublishService)
