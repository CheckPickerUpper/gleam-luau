import roblox/types.{
  type Array, type ClassToken, type DataStoreGetOptions,
  type DataStoreIncrementOptions, type DataStoreSetOptions, type GlobalDataStore,
  type Instance, type LuauFunction, type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `GlobalDataStore`.
pub fn class() -> ClassToken(Instance(GlobalDataStore(Unknown))) {
  types.class_token("GlobalDataStore")
}

/// Calls `GlobalDataStore:BatchGetAsync`.
@external(javascript, "roblox:yield_method", "BatchGetAsync")
pub fn batch_get_async(
  self: Instance(GlobalDataStore(sub)),
  keys keys: Array(Variant),
  options options: Variant,
  yield yield: Yield,
) -> Variant

/// Calls `GlobalDataStore:GetAsync`.
@external(javascript, "roblox:yield_method", "GetAsync")
pub fn get_async(
  self: Instance(GlobalDataStore(sub)),
  key key: String,
  options options: Instance(DataStoreGetOptions),
  yield yield: Yield,
) -> Variant

/// Calls `GlobalDataStore:IncrementAsync`.
@external(javascript, "roblox:yield_method", "IncrementAsync")
pub fn increment_async(
  self: Instance(GlobalDataStore(sub)),
  key key: String,
  delta delta: Int,
  user_ids user_ids: Array(Variant),
  options options: Instance(DataStoreIncrementOptions),
  yield yield: Yield,
) -> Variant

/// Calls `GlobalDataStore:RemoveAsync`.
@external(javascript, "roblox:yield_method", "RemoveAsync")
pub fn remove_async(
  self: Instance(GlobalDataStore(sub)),
  key key: String,
  yield yield: Yield,
) -> Variant

/// Calls `GlobalDataStore:SetAsync`.
@external(javascript, "roblox:yield_method", "SetAsync")
pub fn set_async(
  self: Instance(GlobalDataStore(sub)),
  key key: String,
  value value: Variant,
  user_ids user_ids: Array(Variant),
  options options: Instance(DataStoreSetOptions),
  yield yield: Yield,
) -> Variant

/// Calls `GlobalDataStore:UpdateAsync`.
@external(javascript, "roblox:yield_method", "UpdateAsync")
pub fn update_async(
  self: Instance(GlobalDataStore(sub)),
  key key: String,
  transform_function transform_function: LuauFunction,
  yield yield: Yield,
) -> Variant
