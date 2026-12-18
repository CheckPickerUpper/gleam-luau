import gleam/option.{type Option}
import roblox/enums/rotation_order
import roblox/types.{
  type Array, type CFrame, type ClassToken, type EulerRotationCurve,
  type FloatCurve, type Instance, type Variant,
}

/// Class token for narrowing values to `EulerRotationCurve`.
pub fn class() -> ClassToken(Instance(EulerRotationCurve)) {
  types.class_token("EulerRotationCurve")
}

/// Creates a new `EulerRotationCurve` instance.
@external(javascript, "roblox:new", "EulerRotationCurve")
pub fn new() -> Instance(EulerRotationCurve)

/// Reads the `RotationOrder` property of `EulerRotationCurve`.
@external(javascript, "roblox:get", "RotationOrder")
pub fn rotation_order(
  self: Instance(EulerRotationCurve),
) -> rotation_order.RotationOrder

/// Sets the `RotationOrder` property of `EulerRotationCurve`.
@external(javascript, "roblox:set", "RotationOrder")
pub fn set_rotation_order(
  self: Instance(EulerRotationCurve),
  value value: rotation_order.RotationOrder,
) -> Nil

/// Calls `EulerRotationCurve:GetAnglesAtTime`.
@external(javascript, "roblox:method_array", "GetAnglesAtTime")
pub fn get_angles_at_time(
  self: Instance(EulerRotationCurve),
  time time: Float,
) -> Array(Variant)

/// Calls `EulerRotationCurve:GetRotationAtTime`.
@external(javascript, "roblox:method", "GetRotationAtTime")
pub fn get_rotation_at_time(
  self: Instance(EulerRotationCurve),
  time time: Float,
) -> CFrame

/// Calls `EulerRotationCurve:X`.
@external(javascript, "roblox:method_option", "X")
pub fn x(self: Instance(EulerRotationCurve)) -> Option(Instance(FloatCurve))

/// Calls `EulerRotationCurve:Y`.
@external(javascript, "roblox:method_option", "Y")
pub fn y(self: Instance(EulerRotationCurve)) -> Option(Instance(FloatCurve))

/// Calls `EulerRotationCurve:Z`.
@external(javascript, "roblox:method_option", "Z")
pub fn z(self: Instance(EulerRotationCurve)) -> Option(Instance(FloatCurve))
