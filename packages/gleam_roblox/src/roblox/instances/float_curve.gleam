import gleam/option.{type Option}
import roblox/types.{
  type Array, type ClassToken, type FloatCurve, type FloatCurveKey,
  type Instance, type Variant,
}

/// Class token for narrowing values to `FloatCurve`.
pub fn class() -> ClassToken(Instance(FloatCurve)) {
  types.class_token("FloatCurve")
}

/// Creates a new `FloatCurve` instance.
@external(javascript, "roblox:new", "FloatCurve")
pub fn new() -> Instance(FloatCurve)

/// Reads the `Length` property of `FloatCurve`.
@external(javascript, "roblox:get", "Length")
pub fn length(self: Instance(FloatCurve)) -> Int

/// Calls `FloatCurve:GetKeyAtIndex`.
@external(javascript, "roblox:method", "GetKeyAtIndex")
pub fn get_key_at_index(
  self: Instance(FloatCurve),
  index index: Int,
) -> FloatCurveKey

/// Calls `FloatCurve:GetKeyIndicesAtTime`.
@external(javascript, "roblox:method_array", "GetKeyIndicesAtTime")
pub fn get_key_indices_at_time(
  self: Instance(FloatCurve),
  time time: Float,
) -> Array(Variant)

/// Calls `FloatCurve:GetKeys`.
@external(javascript, "roblox:method_array", "GetKeys")
pub fn get_keys(self: Instance(FloatCurve)) -> Array(Variant)

/// Calls `FloatCurve:GetValueAtTime`.
@external(javascript, "roblox:method_option", "GetValueAtTime")
pub fn get_value_at_time(
  self: Instance(FloatCurve),
  time time: Float,
) -> Option(Float)

/// Calls `FloatCurve:InsertKey`.
@external(javascript, "roblox:method_array", "InsertKey")
pub fn insert_key(
  self: Instance(FloatCurve),
  key key: FloatCurveKey,
) -> Array(Variant)

/// Calls `FloatCurve:RemoveKeyAtIndex`.
@external(javascript, "roblox:method", "RemoveKeyAtIndex")
pub fn remove_key_at_index(
  self: Instance(FloatCurve),
  starting_index starting_index: Int,
  count count: Int,
) -> Int

/// Calls `FloatCurve:SetKeys`.
@external(javascript, "roblox:method", "SetKeys")
pub fn set_keys(self: Instance(FloatCurve), keys keys: Array(Variant)) -> Int
