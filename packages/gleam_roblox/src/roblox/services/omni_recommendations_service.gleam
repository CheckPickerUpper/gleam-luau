import roblox/types.{
  type ClassToken, type Instance, type OmniRecommendationsService,
}

/// Class token for narrowing values to `OmniRecommendationsService`.
pub fn class() -> ClassToken(Instance(OmniRecommendationsService)) {
  types.class_token("OmniRecommendationsService")
}

/// Returns the `OmniRecommendationsService` singleton service.
@external(javascript, "roblox:service", "OmniRecommendationsService")
pub fn service() -> Instance(OmniRecommendationsService)
