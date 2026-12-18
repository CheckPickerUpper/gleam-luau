import gleam/option.{type Option}
import roblox/types.{
  type Array, type ClassToken, type FloatCurve, type Instance, type Variant,
  type Vector3Curve,
}

/// Class token for narrowing values to `Vector3Curve`.
pub fn class() -> ClassToken(Instance(Vector3Curve)) {
  types.class_token("Vector3Curve")
}

/// Creates a new `Vector3Curve` instance.
@external(javascript, "roblox:new", "Vector3Curve")
pub fn new() -> Instance(Vector3Curve)

/// Calls `Vector3Curve:GetValueAtTime`.
@external(javascript, "roblox:method_array", "GetValueAtTime")
pub fn get_value_at_time(
  self: Instance(Vector3Curve),
  time time: Float,
) -> Array(Variant)

/// Calls `Vector3Curve:X`.
@external(javascript, "roblox:method_option", "X")
pub fn x(self: Instance(Vector3Curve)) -> Option(Instance(FloatCurve))

/// Calls `Vector3Curve:Y`.
@external(javascript, "roblox:method_option", "Y")
pub fn y(self: Instance(Vector3Curve)) -> Option(Instance(FloatCurve))

/// Calls `Vector3Curve:Z`.
@external(javascript, "roblox:method_option", "Z")
pub fn z(self: Instance(Vector3Curve)) -> Option(Instance(FloatCurve))
