import roblox/types.{
  type ClassToken, type Instance, type ToastNotificationService,
}

/// Class token for narrowing values to `ToastNotificationService`.
pub fn class() -> ClassToken(Instance(ToastNotificationService)) {
  types.class_token("ToastNotificationService")
}

/// Returns the `ToastNotificationService` singleton service.
@external(javascript, "roblox:service", "ToastNotificationService")
pub fn service() -> Instance(ToastNotificationService)
