import roblox/types.{
  type ClassToken, type DataStoreOptions, type Instance, type Variant,
}

/// Class token for narrowing values to `DataStoreOptions`.
pub fn class() -> ClassToken(Instance(DataStoreOptions)) {
  types.class_token("DataStoreOptions")
}

/// Creates a new `DataStoreOptions` instance.
@external(javascript, "roblox:new", "DataStoreOptions")
pub fn new() -> Instance(DataStoreOptions)

/// Reads the `AllScopes` property of `DataStoreOptions`.
@external(javascript, "roblox:get", "AllScopes")
pub fn all_scopes(self: Instance(DataStoreOptions)) -> Bool

/// Sets the `AllScopes` property of `DataStoreOptions`.
@external(javascript, "roblox:set", "AllScopes")
pub fn set_all_scopes(
  self: Instance(DataStoreOptions),
  value value: Bool,
) -> Nil

/// Calls `DataStoreOptions:SetExperimentalFeatures`.
@external(javascript, "roblox:method", "SetExperimentalFeatures")
pub fn set_experimental_features(
  self: Instance(DataStoreOptions),
  experimental_features experimental_features: Variant,
) -> Nil
