import roblox/types.{type ClassToken, type DataStoreGetOptions, type Instance}

/// Class token for narrowing values to `DataStoreGetOptions`.
pub fn class() -> ClassToken(Instance(DataStoreGetOptions)) {
  types.class_token("DataStoreGetOptions")
}

/// Creates a new `DataStoreGetOptions` instance.
@external(javascript, "roblox:new", "DataStoreGetOptions")
pub fn new() -> Instance(DataStoreGetOptions)

/// Reads the `UseCache` property of `DataStoreGetOptions`.
@external(javascript, "roblox:get", "UseCache")
pub fn use_cache(self: Instance(DataStoreGetOptions)) -> Bool

/// Sets the `UseCache` property of `DataStoreGetOptions`.
@external(javascript, "roblox:set", "UseCache")
pub fn set_use_cache(
  self: Instance(DataStoreGetOptions),
  value value: Bool,
) -> Nil
