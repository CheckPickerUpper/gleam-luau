import roblox/types.{
  type Array, type ClassToken, type Instance, type MarkerCurve, type Variant,
}

/// Class token for narrowing values to `MarkerCurve`.
pub fn class() -> ClassToken(Instance(MarkerCurve)) {
  types.class_token("MarkerCurve")
}

/// Creates a new `MarkerCurve` instance.
@external(javascript, "roblox:new", "MarkerCurve")
pub fn new() -> Instance(MarkerCurve)

/// Reads the `Length` property of `MarkerCurve`.
@external(javascript, "roblox:get", "Length")
pub fn length(self: Instance(MarkerCurve)) -> Int

/// Calls `MarkerCurve:GetMarkerAtIndex`.
@external(javascript, "roblox:method", "GetMarkerAtIndex")
pub fn get_marker_at_index(
  self: Instance(MarkerCurve),
  index index: Int,
) -> Variant

/// Calls `MarkerCurve:GetMarkers`.
@external(javascript, "roblox:method_array", "GetMarkers")
pub fn get_markers(self: Instance(MarkerCurve)) -> Array(Variant)

/// Calls `MarkerCurve:InsertMarkerAtTime`.
@external(javascript, "roblox:method_array", "InsertMarkerAtTime")
pub fn insert_marker_at_time(
  self: Instance(MarkerCurve),
  time time: Float,
  marker marker: String,
) -> Array(Variant)

/// Calls `MarkerCurve:RemoveMarkerAtIndex`.
@external(javascript, "roblox:method", "RemoveMarkerAtIndex")
pub fn remove_marker_at_index(
  self: Instance(MarkerCurve),
  starting_index starting_index: Int,
  count count: Int,
) -> Int
