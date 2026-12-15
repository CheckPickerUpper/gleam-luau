import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Content, type FeatureMatchingService,
  type FeatureMatchingSession, type FeatureMatchingTable,
  type FeatureSearchParams, type Instance, type Variant, type Yield,
}

/// Class token for narrowing values to `FeatureMatchingService`.
pub fn class() -> ClassToken(Instance(FeatureMatchingService)) {
  types.class_token("FeatureMatchingService")
}

/// Returns the `FeatureMatchingService` singleton service.
@external(javascript, "roblox:service", "FeatureMatchingService")
pub fn service() -> Instance(FeatureMatchingService)

/// Calls `FeatureMatchingService:CreateSearchParams`.
@external(javascript, "roblox:method_option", "CreateSearchParams")
pub fn create_search_params(
  self: Instance(FeatureMatchingService),
) -> Option(FeatureSearchParams)

/// Calls `FeatureMatchingService:CreateTable`.
@external(javascript, "roblox:method_option", "CreateTable")
pub fn create_table(
  self: Instance(FeatureMatchingService),
  schema schema: Variant,
  raw_features raw_features: Variant,
  offset offset: Variant,
  scale scale: Variant,
  metadata_columns metadata_columns: Variant,
) -> Option(Instance(FeatureMatchingTable))

/// Calls `FeatureMatchingService:Load`.
@external(javascript, "roblox:method_option", "Load")
pub fn load(
  self: Instance(FeatureMatchingService),
  feature_table feature_table: Instance(FeatureMatchingTable),
) -> Option(FeatureMatchingSession)

/// Calls `FeatureMatchingService:LoadAsync`.
@external(javascript, "roblox:yield_method_option", "LoadAsync")
pub fn load_async(
  self: Instance(FeatureMatchingService),
  source source: Content,
  yield yield: Yield,
) -> Option(FeatureMatchingSession)
