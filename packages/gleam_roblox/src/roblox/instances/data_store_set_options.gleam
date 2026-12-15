import roblox/types.{
  type ClassToken, type DataStoreSetOptions, type Instance, type Variant,
}

/// Class token for narrowing values to `DataStoreSetOptions`.
pub fn class() -> ClassToken(Instance(DataStoreSetOptions)) {
  types.class_token("DataStoreSetOptions")
}

/// Creates a new `DataStoreSetOptions` instance.
@external(javascript, "roblox:new", "DataStoreSetOptions")
pub fn new() -> Instance(DataStoreSetOptions)

/// Calls `DataStoreSetOptions:GetMetadata`.
@external(javascript, "roblox:method", "GetMetadata")
pub fn get_metadata(self: Instance(DataStoreSetOptions)) -> Variant

/// Calls `DataStoreSetOptions:SetMetadata`.
@external(javascript, "roblox:method", "SetMetadata")
pub fn set_metadata(
  self: Instance(DataStoreSetOptions),
  attributes attributes: Variant,
) -> Nil
