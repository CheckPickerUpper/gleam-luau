import gleam/option.{type Option}
import roblox/types.{
  type Array, type CFrame, type ClassToken, type Instance, type RotationCurve,
  type RotationCurveKey, type Variant,
}

/// Class token for narrowing values to `RotationCurve`.
pub fn class() -> ClassToken(Instance(RotationCurve)) {
  types.class_token("RotationCurve")
}

/// Creates a new `RotationCurve` instance.
@external(javascript, "roblox:new", "RotationCurve")
pub fn new() -> Instance(RotationCurve)

/// Reads the `Length` property of `RotationCurve`.
@external(javascript, "roblox:get", "Length")
pub fn length(self: Instance(RotationCurve)) -> Int

/// Calls `RotationCurve:GetKeyAtIndex`.
@external(javascript, "roblox:method", "GetKeyAtIndex")
pub fn get_key_at_index(
  self: Instance(RotationCurve),
  index index: Int,
) -> RotationCurveKey

/// Calls `RotationCurve:GetKeyIndicesAtTime`.
@external(javascript, "roblox:method_array", "GetKeyIndicesAtTime")
pub fn get_key_indices_at_time(
  self: Instance(RotationCurve),
  time time: Float,
) -> Array(Variant)

/// Calls `RotationCurve:GetKeys`.
@external(javascript, "roblox:method_array", "GetKeys")
pub fn get_keys(self: Instance(RotationCurve)) -> Array(Variant)

/// Calls `RotationCurve:GetValueAtTime`.
@external(javascript, "roblox:method_option", "GetValueAtTime")
pub fn get_value_at_time(
  self: Instance(RotationCurve),
  time time: Float,
) -> Option(CFrame)

/// Calls `RotationCurve:InsertKey`.
@external(javascript, "roblox:method_array", "InsertKey")
pub fn insert_key(
  self: Instance(RotationCurve),
  key key: RotationCurveKey,
) -> Array(Variant)

/// Calls `RotationCurve:RemoveKeyAtIndex`.
@external(javascript, "roblox:method", "RemoveKeyAtIndex")
pub fn remove_key_at_index(
  self: Instance(RotationCurve),
  starting_index starting_index: Int,
  count count: Int,
) -> Int

/// Calls `RotationCurve:SetKeys`.
@external(javascript, "roblox:method", "SetKeys")
pub fn set_keys(self: Instance(RotationCurve), keys keys: Array(Variant)) -> Int
