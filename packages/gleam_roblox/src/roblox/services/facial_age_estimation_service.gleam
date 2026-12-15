import roblox/types.{
  type ClassToken, type FacialAgeEstimationService, type Instance,
}

/// Class token for narrowing values to `FacialAgeEstimationService`.
pub fn class() -> ClassToken(Instance(FacialAgeEstimationService)) {
  types.class_token("FacialAgeEstimationService")
}

/// Returns the `FacialAgeEstimationService` singleton service.
@external(javascript, "roblox:service", "FacialAgeEstimationService")
pub fn service() -> Instance(FacialAgeEstimationService)
