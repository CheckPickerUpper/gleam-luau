import roblox/types.{
  type ClassToken, type DataStoreIncrementOptions, type Instance, type Variant,
}

/// Class token for narrowing values to `DataStoreIncrementOptions`.
pub fn class() -> ClassToken(Instance(DataStoreIncrementOptions)) {
  types.class_token("DataStoreIncrementOptions")
}

/// Creates a new `DataStoreIncrementOptions` instance.
@external(javascript, "roblox:new", "DataStoreIncrementOptions")
pub fn new() -> Instance(DataStoreIncrementOptions)

/// Calls `DataStoreIncrementOptions:GetMetadata`.
@external(javascript, "roblox:method", "GetMetadata")
pub fn get_metadata(self: Instance(DataStoreIncrementOptions)) -> Variant

/// Calls `DataStoreIncrementOptions:SetMetadata`.
@external(javascript, "roblox:method", "SetMetadata")
pub fn set_metadata(
  self: Instance(DataStoreIncrementOptions),
  attributes attributes: Variant,
) -> Nil
