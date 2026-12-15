import roblox/types.{type ClassToken, type Instance, type TutorialService}

/// Class token for narrowing values to `TutorialService`.
pub fn class() -> ClassToken(Instance(TutorialService)) {
  types.class_token("TutorialService")
}

/// Returns the `TutorialService` singleton service.
@external(javascript, "roblox:service", "TutorialService")
pub fn service() -> Instance(TutorialService)
