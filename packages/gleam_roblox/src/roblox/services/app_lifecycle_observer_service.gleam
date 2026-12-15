import roblox/types.{
  type AppLifecycleObserverService, type ClassToken, type Instance,
}

/// Class token for narrowing values to `AppLifecycleObserverService`.
pub fn class() -> ClassToken(Instance(AppLifecycleObserverService)) {
  types.class_token("AppLifecycleObserverService")
}

/// Returns the `AppLifecycleObserverService` singleton service.
@external(javascript, "roblox:service", "AppLifecycleObserverService")
pub fn service() -> Instance(AppLifecycleObserverService)
