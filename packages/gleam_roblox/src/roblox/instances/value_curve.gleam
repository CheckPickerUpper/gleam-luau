import gleam/option.{type Option}
import roblox/enums/key_interpolation_mode
import roblox/types.{
  type Array, type ClassToken, type Instance, type ValueCurve,
  type ValueCurveKey, type Variant,
}

/// Class token for narrowing values to `ValueCurve`.
pub fn class() -> ClassToken(Instance(ValueCurve)) {
  types.class_token("ValueCurve")
}

/// Creates a new `ValueCurve` instance.
@external(javascript, "roblox:new", "ValueCurve")
pub fn new() -> Instance(ValueCurve)

/// Reads the `Length` property of `ValueCurve`.
@external(javascript, "roblox:get", "Length")
pub fn length(self: Instance(ValueCurve)) -> Int

/// Reads the `ValueType` property of `ValueCurve`.
@external(javascript, "roblox:get", "ValueType")
pub fn value_type(self: Instance(ValueCurve)) -> String

/// Calls `ValueCurve:GetKeyAtIndex`.
@external(javascript, "roblox:method", "GetKeyAtIndex")
pub fn get_key_at_index(
  self: Instance(ValueCurve),
  index index: Int,
) -> ValueCurveKey

/// Calls `ValueCurve:GetKeyIndicesAtTime`.
@external(javascript, "roblox:method_array", "GetKeyIndicesAtTime")
pub fn get_key_indices_at_time(
  self: Instance(ValueCurve),
  time time: Float,
) -> Array(Variant)

/// Calls `ValueCurve:GetKeys`.
@external(javascript, "roblox:method_array", "GetKeys")
pub fn get_keys(self: Instance(ValueCurve)) -> Array(Variant)

/// Calls `ValueCurve:GetValueAtTime`.
@external(javascript, "roblox:method_option", "GetValueAtTime")
pub fn get_value_at_time(
  self: Instance(ValueCurve),
  time time: Float,
) -> Option(Variant)

/// Calls `ValueCurve:InsertKey`.
@external(javascript, "roblox:method_array", "InsertKey")
pub fn insert_key(
  self: Instance(ValueCurve),
  key key: ValueCurveKey,
) -> Array(Variant)

/// Calls `ValueCurve:InsertKeyValue`.
@external(javascript, "roblox:method_array", "InsertKeyValue")
pub fn insert_key_value(
  self: Instance(ValueCurve),
  time time: Float,
  value value: Variant,
  key_interpolation_mode key_interpolation_mode: key_interpolation_mode.KeyInterpolationMode,
) -> Array(Variant)

/// Calls `ValueCurve:RemoveKeyAtIndex`.
@external(javascript, "roblox:method", "RemoveKeyAtIndex")
pub fn remove_key_at_index(
  self: Instance(ValueCurve),
  starting_index starting_index: Int,
  count count: Int,
) -> Int

/// Calls `ValueCurve:SetKeys`.
@external(javascript, "roblox:method", "SetKeys")
pub fn set_keys(self: Instance(ValueCurve), keys keys: Array(Variant)) -> Int
