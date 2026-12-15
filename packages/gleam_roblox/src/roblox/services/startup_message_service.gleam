import roblox/types.{type ClassToken, type Instance, type StartupMessageService}

/// Class token for narrowing values to `StartupMessageService`.
pub fn class() -> ClassToken(Instance(StartupMessageService)) {
  types.class_token("StartupMessageService")
}

/// Returns the `StartupMessageService` singleton service.
@external(javascript, "roblox:service", "StartupMessageService")
pub fn service() -> Instance(StartupMessageService)
