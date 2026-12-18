import roblox/types.{
  type Array, type ClassToken, type Color3, type Connection, type Instance,
  type Path2D, type Path2DControlPoint, type Rect, type UDim2, type Variant,
  type Vector2, type Yield,
}

/// Class token for narrowing values to `Path2D`.
pub fn class() -> ClassToken(Instance(Path2D)) {
  types.class_token("Path2D")
}

/// Creates a new `Path2D` instance.
@external(javascript, "roblox:new", "Path2D")
pub fn new() -> Instance(Path2D)

/// Reads the `Closed` property of `Path2D`.
@external(javascript, "roblox:get", "Closed")
pub fn closed(self: Instance(Path2D)) -> Bool

/// Sets the `Closed` property of `Path2D`.
@external(javascript, "roblox:set", "Closed")
pub fn set_closed(self: Instance(Path2D), value value: Bool) -> Nil

/// Reads the `Color3` property of `Path2D`.
@external(javascript, "roblox:get", "Color3")
pub fn color3(self: Instance(Path2D)) -> Color3

/// Sets the `Color3` property of `Path2D`.
@external(javascript, "roblox:set", "Color3")
pub fn set_color3(self: Instance(Path2D), value value: Color3) -> Nil

/// Reads the `Thickness` property of `Path2D`.
@external(javascript, "roblox:get", "Thickness")
pub fn thickness(self: Instance(Path2D)) -> Float

/// Sets the `Thickness` property of `Path2D`.
@external(javascript, "roblox:set", "Thickness")
pub fn set_thickness(self: Instance(Path2D), value value: Float) -> Nil

/// Reads the `Visible` property of `Path2D`.
@external(javascript, "roblox:get", "Visible")
pub fn visible(self: Instance(Path2D)) -> Bool

/// Sets the `Visible` property of `Path2D`.
@external(javascript, "roblox:set", "Visible")
pub fn set_visible(self: Instance(Path2D), value value: Bool) -> Nil

/// Reads the `ZIndex` property of `Path2D`.
@external(javascript, "roblox:get", "ZIndex")
pub fn z_index(self: Instance(Path2D)) -> Int

/// Sets the `ZIndex` property of `Path2D`.
@external(javascript, "roblox:set", "ZIndex")
pub fn set_z_index(self: Instance(Path2D), value value: Int) -> Nil

/// Calls `Path2D:GetBoundingRect`.
@external(javascript, "roblox:method", "GetBoundingRect")
pub fn get_bounding_rect(self: Instance(Path2D)) -> Rect

/// Calls `Path2D:GetControlPoint`.
@external(javascript, "roblox:method", "GetControlPoint")
pub fn get_control_point(
  self: Instance(Path2D),
  index index: Int,
) -> Path2DControlPoint

/// Calls `Path2D:GetControlPoints`.
@external(javascript, "roblox:method_array", "GetControlPoints")
pub fn get_control_points(self: Instance(Path2D)) -> Array(Variant)

/// Calls `Path2D:GetLength`.
@external(javascript, "roblox:method", "GetLength")
pub fn get_length(self: Instance(Path2D)) -> Float

/// Calls `Path2D:GetMaxControlPoints`.
@external(javascript, "roblox:method", "GetMaxControlPoints")
pub fn get_max_control_points(self: Instance(Path2D)) -> Int

/// Calls `Path2D:GetPositionOnCurve`.
@external(javascript, "roblox:method", "GetPositionOnCurve")
pub fn get_position_on_curve(self: Instance(Path2D), t t: Float) -> UDim2

/// Calls `Path2D:GetPositionOnCurveArcLength`.
@external(javascript, "roblox:method", "GetPositionOnCurveArcLength")
pub fn get_position_on_curve_arc_length(
  self: Instance(Path2D),
  t t: Float,
) -> UDim2

/// Calls `Path2D:GetTangentOnCurve`.
@external(javascript, "roblox:method", "GetTangentOnCurve")
pub fn get_tangent_on_curve(self: Instance(Path2D), t t: Float) -> Vector2

/// Calls `Path2D:GetTangentOnCurveArcLength`.
@external(javascript, "roblox:method", "GetTangentOnCurveArcLength")
pub fn get_tangent_on_curve_arc_length(
  self: Instance(Path2D),
  t t: Float,
) -> Vector2

/// Calls `Path2D:InsertControlPoint`.
@external(javascript, "roblox:method", "InsertControlPoint")
pub fn insert_control_point(
  self: Instance(Path2D),
  index index: Int,
  point point: Path2DControlPoint,
) -> Nil

/// Calls `Path2D:RemoveControlPoint`.
@external(javascript, "roblox:method", "RemoveControlPoint")
pub fn remove_control_point(self: Instance(Path2D), index index: Int) -> Nil

/// Calls `Path2D:SetControlPoints`.
@external(javascript, "roblox:method", "SetControlPoints")
pub fn set_control_points(
  self: Instance(Path2D),
  control_points control_points: Array(Variant),
) -> Nil

/// Calls `Path2D:UpdateControlPoint`.
@external(javascript, "roblox:method", "UpdateControlPoint")
pub fn update_control_point(
  self: Instance(Path2D),
  index index: Int,
  point point: Path2DControlPoint,
) -> Nil

/// Connects to the `Path2D.ControlPointChanged` event.
@external(javascript, "roblox:event_connect", "ControlPointChanged")
pub fn on_control_point_changed(
  self: Instance(Path2D),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `Path2D.ControlPointChanged` event.
@external(javascript, "roblox:event_once", "ControlPointChanged")
pub fn once_control_point_changed(
  self: Instance(Path2D),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `Path2D.ControlPointChanged` fires.
@external(javascript, "roblox:event_wait", "ControlPointChanged")
pub fn wait_control_point_changed(self: Instance(Path2D), yield: Yield) -> Nil
