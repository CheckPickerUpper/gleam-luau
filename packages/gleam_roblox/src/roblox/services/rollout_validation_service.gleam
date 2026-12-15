import roblox/types.{
  type ClassToken, type Instance, type RolloutValidationService,
}

/// Class token for narrowing values to `RolloutValidationService`.
pub fn class() -> ClassToken(Instance(RolloutValidationService)) {
  types.class_token("RolloutValidationService")
}

/// Returns the `RolloutValidationService` singleton service.
@external(javascript, "roblox:service", "RolloutValidationService")
pub fn service() -> Instance(RolloutValidationService)
