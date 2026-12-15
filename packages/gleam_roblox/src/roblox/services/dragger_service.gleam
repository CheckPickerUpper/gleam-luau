import roblox/enums/dragger_coordinate_space
import roblox/enums/dragger_movement_mode
import roblox/types.{
  type ClassToken, type Color3, type DraggerService, type Instance,
}

/// Class token for narrowing values to `DraggerService`.
pub fn class() -> ClassToken(Instance(DraggerService)) {
  types.class_token("DraggerService")
}

/// Returns the `DraggerService` singleton service.
@external(javascript, "roblox:service", "DraggerService")
pub fn service() -> Instance(DraggerService)

/// Reads the `AlignDraggedObjects` property of `DraggerService`.
@external(javascript, "roblox:get", "AlignDraggedObjects")
pub fn align_dragged_objects(self: Instance(DraggerService)) -> Bool

/// Sets the `AlignDraggedObjects` property of `DraggerService`.
@external(javascript, "roblox:set", "AlignDraggedObjects")
pub fn set_align_dragged_objects(
  self: Instance(DraggerService),
  value value: Bool,
) -> Nil

/// Reads the `AngleSnapEnabled` property of `DraggerService`.
@external(javascript, "roblox:get", "AngleSnapEnabled")
pub fn angle_snap_enabled(self: Instance(DraggerService)) -> Bool

/// Sets the `AngleSnapEnabled` property of `DraggerService`.
@external(javascript, "roblox:set", "AngleSnapEnabled")
pub fn set_angle_snap_enabled(
  self: Instance(DraggerService),
  value value: Bool,
) -> Nil

/// Reads the `AngleSnapIncrement` property of `DraggerService`.
@external(javascript, "roblox:get", "AngleSnapIncrement")
pub fn angle_snap_increment(self: Instance(DraggerService)) -> Float

/// Sets the `AngleSnapIncrement` property of `DraggerService`.
@external(javascript, "roblox:set", "AngleSnapIncrement")
pub fn set_angle_snap_increment(
  self: Instance(DraggerService),
  value value: Float,
) -> Nil

/// Reads the `AnimateHover` property of `DraggerService`.
@external(javascript, "roblox:get", "AnimateHover")
pub fn animate_hover(self: Instance(DraggerService)) -> Bool

/// Sets the `AnimateHover` property of `DraggerService`.
@external(javascript, "roblox:set", "AnimateHover")
pub fn set_animate_hover(
  self: Instance(DraggerService),
  value value: Bool,
) -> Nil

/// Reads the `CollisionsEnabled` property of `DraggerService`.
@external(javascript, "roblox:get", "CollisionsEnabled")
pub fn collisions_enabled(self: Instance(DraggerService)) -> Bool

/// Sets the `CollisionsEnabled` property of `DraggerService`.
@external(javascript, "roblox:set", "CollisionsEnabled")
pub fn set_collisions_enabled(
  self: Instance(DraggerService),
  value value: Bool,
) -> Nil

/// Reads the `DraggerCoordinateSpace` property of `DraggerService`.
@external(javascript, "roblox:get", "DraggerCoordinateSpace")
pub fn dragger_coordinate_space(
  self: Instance(DraggerService),
) -> dragger_coordinate_space.DraggerCoordinateSpace

/// Sets the `DraggerCoordinateSpace` property of `DraggerService`.
@external(javascript, "roblox:set", "DraggerCoordinateSpace")
pub fn set_dragger_coordinate_space(
  self: Instance(DraggerService),
  value value: dragger_coordinate_space.DraggerCoordinateSpace,
) -> Nil

/// Reads the `DraggerMovementMode` property of `DraggerService`.
@external(javascript, "roblox:get", "DraggerMovementMode")
pub fn dragger_movement_mode(
  self: Instance(DraggerService),
) -> dragger_movement_mode.DraggerMovementMode

/// Sets the `DraggerMovementMode` property of `DraggerService`.
@external(javascript, "roblox:set", "DraggerMovementMode")
pub fn set_dragger_movement_mode(
  self: Instance(DraggerService),
  value value: dragger_movement_mode.DraggerMovementMode,
) -> Nil

/// Reads the `GeometrySnapColor` property of `DraggerService`.
@external(javascript, "roblox:get", "GeometrySnapColor")
pub fn geometry_snap_color(self: Instance(DraggerService)) -> Color3

/// Sets the `GeometrySnapColor` property of `DraggerService`.
@external(javascript, "roblox:set", "GeometrySnapColor")
pub fn set_geometry_snap_color(
  self: Instance(DraggerService),
  value value: Color3,
) -> Nil

/// Reads the `HoverAnimateFrequency` property of `DraggerService`.
@external(javascript, "roblox:get", "HoverAnimateFrequency")
pub fn hover_animate_frequency(self: Instance(DraggerService)) -> Float

/// Sets the `HoverAnimateFrequency` property of `DraggerService`.
@external(javascript, "roblox:set", "HoverAnimateFrequency")
pub fn set_hover_animate_frequency(
  self: Instance(DraggerService),
  value value: Float,
) -> Nil

/// Reads the `HoverThickness` property of `DraggerService`.
@external(javascript, "roblox:get", "HoverThickness")
pub fn hover_thickness(self: Instance(DraggerService)) -> Float

/// Sets the `HoverThickness` property of `DraggerService`.
@external(javascript, "roblox:set", "HoverThickness")
pub fn set_hover_thickness(
  self: Instance(DraggerService),
  value value: Float,
) -> Nil

/// Reads the `JointsEnabled` property of `DraggerService`.
@external(javascript, "roblox:get", "JointsEnabled")
pub fn joints_enabled(self: Instance(DraggerService)) -> Bool

/// Sets the `JointsEnabled` property of `DraggerService`.
@external(javascript, "roblox:set", "JointsEnabled")
pub fn set_joints_enabled(
  self: Instance(DraggerService),
  value value: Bool,
) -> Nil

/// Reads the `LinearSnapEnabled` property of `DraggerService`.
@external(javascript, "roblox:get", "LinearSnapEnabled")
pub fn linear_snap_enabled(self: Instance(DraggerService)) -> Bool

/// Sets the `LinearSnapEnabled` property of `DraggerService`.
@external(javascript, "roblox:set", "LinearSnapEnabled")
pub fn set_linear_snap_enabled(
  self: Instance(DraggerService),
  value value: Bool,
) -> Nil

/// Reads the `LinearSnapIncrement` property of `DraggerService`.
@external(javascript, "roblox:get", "LinearSnapIncrement")
pub fn linear_snap_increment(self: Instance(DraggerService)) -> Float

/// Sets the `LinearSnapIncrement` property of `DraggerService`.
@external(javascript, "roblox:set", "LinearSnapIncrement")
pub fn set_linear_snap_increment(
  self: Instance(DraggerService),
  value value: Float,
) -> Nil

/// Reads the `ShowHover` property of `DraggerService`.
@external(javascript, "roblox:get", "ShowHover")
pub fn show_hover(self: Instance(DraggerService)) -> Bool

/// Sets the `ShowHover` property of `DraggerService`.
@external(javascript, "roblox:set", "ShowHover")
pub fn set_show_hover(self: Instance(DraggerService), value value: Bool) -> Nil

/// Reads the `ShowPivotIndicator` property of `DraggerService`.
@external(javascript, "roblox:get", "ShowPivotIndicator")
pub fn show_pivot_indicator(self: Instance(DraggerService)) -> Bool

/// Sets the `ShowPivotIndicator` property of `DraggerService`.
@external(javascript, "roblox:set", "ShowPivotIndicator")
pub fn set_show_pivot_indicator(
  self: Instance(DraggerService),
  value value: Bool,
) -> Nil
