import roblox/enums/composite_value_curve_type
import roblox/types.{
  type Array, type ClassToken, type CompositeValueCurve, type Instance,
  type Unknown, type Variant,
}

/// Class token for narrowing values to `CompositeValueCurve`.
pub fn class() -> ClassToken(Instance(CompositeValueCurve)) {
  types.class_token("CompositeValueCurve")
}

/// Creates a new `CompositeValueCurve` instance.
@external(javascript, "roblox:new", "CompositeValueCurve")
pub fn new() -> Instance(CompositeValueCurve)

/// Reads the `CurveType` property of `CompositeValueCurve`.
@external(javascript, "roblox:get", "CurveType")
pub fn curve_type(
  self: Instance(CompositeValueCurve),
) -> composite_value_curve_type.CompositeValueCurveType

/// Sets the `CurveType` property of `CompositeValueCurve`.
@external(javascript, "roblox:set", "CurveType")
pub fn set_curve_type(
  self: Instance(CompositeValueCurve),
  value value: composite_value_curve_type.CompositeValueCurveType,
) -> Nil

/// Calls `CompositeValueCurve:GetComponentCurves`.
@external(javascript, "roblox:method_array", "GetComponentCurves")
pub fn get_component_curves(
  self: Instance(CompositeValueCurve),
) -> Array(Instance(Unknown))

/// Calls `CompositeValueCurve:GetValueAtTime`.
@external(javascript, "roblox:method", "GetValueAtTime")
pub fn get_value_at_time(
  self: Instance(CompositeValueCurve),
  time time: Float,
) -> Variant
