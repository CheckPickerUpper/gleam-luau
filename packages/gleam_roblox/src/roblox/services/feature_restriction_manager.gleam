import roblox/types.{
  type ClassToken, type FeatureRestrictionManager, type Instance,
}

/// Class token for narrowing values to `FeatureRestrictionManager`.
pub fn class() -> ClassToken(Instance(FeatureRestrictionManager)) {
  types.class_token("FeatureRestrictionManager")
}

/// Returns the `FeatureRestrictionManager` singleton service.
@external(javascript, "roblox:service", "FeatureRestrictionManager")
pub fn service() -> Instance(FeatureRestrictionManager)
