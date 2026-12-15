import roblox/types.{
  type ClassToken, type FeatureMatchingTable, type Instance, type Variant,
}

/// Class token for narrowing values to `FeatureMatchingTable`.
pub fn class() -> ClassToken(Instance(FeatureMatchingTable)) {
  types.class_token("FeatureMatchingTable")
}

/// Creates a new `FeatureMatchingTable` instance.
@external(javascript, "roblox:new", "FeatureMatchingTable")
pub fn new() -> Instance(FeatureMatchingTable)

/// Reads the `SchemaName` property of `FeatureMatchingTable`.
@external(javascript, "roblox:get", "SchemaName")
pub fn schema_name(self: Instance(FeatureMatchingTable)) -> String

/// Calls `FeatureMatchingTable:GetSchema`.
@external(javascript, "roblox:method", "GetSchema")
pub fn get_schema(self: Instance(FeatureMatchingTable)) -> Variant
