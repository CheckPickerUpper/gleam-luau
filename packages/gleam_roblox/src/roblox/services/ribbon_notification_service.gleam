import roblox/types.{
  type ClassToken, type Instance, type RibbonNotificationService,
}

/// Class token for narrowing values to `RibbonNotificationService`.
pub fn class() -> ClassToken(Instance(RibbonNotificationService)) {
  types.class_token("RibbonNotificationService")
}

/// Returns the `RibbonNotificationService` singleton service.
@external(javascript, "roblox:service", "RibbonNotificationService")
pub fn service() -> Instance(RibbonNotificationService)
