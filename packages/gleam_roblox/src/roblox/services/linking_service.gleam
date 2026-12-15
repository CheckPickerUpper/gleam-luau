import roblox/types.{type ClassToken, type Instance, type LinkingService}

/// Class token for narrowing values to `LinkingService`.
pub fn class() -> ClassToken(Instance(LinkingService)) {
  types.class_token("LinkingService")
}

/// Returns the `LinkingService` singleton service.
@external(javascript, "roblox:service", "LinkingService")
pub fn service() -> Instance(LinkingService)
