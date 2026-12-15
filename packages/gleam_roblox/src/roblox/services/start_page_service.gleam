import roblox/types.{type ClassToken, type Instance, type StartPageService}

/// Class token for narrowing values to `StartPageService`.
pub fn class() -> ClassToken(Instance(StartPageService)) {
  types.class_token("StartPageService")
}

/// Returns the `StartPageService` singleton service.
@external(javascript, "roblox:service", "StartPageService")
pub fn service() -> Instance(StartPageService)
