import gleam/option.{type Option}
import roblox/enums/ui_drag_detector_bounding_behavior
import roblox/enums/ui_drag_detector_drag_relativity
import roblox/enums/ui_drag_detector_drag_space
import roblox/enums/ui_drag_detector_drag_style
import roblox/enums/ui_drag_detector_response_style
import roblox/enums/ui_drag_speed_axis_mapping
import roblox/types.{
  type ClassToken, type Connection, type Content, type ContentId, type GuiBase2d,
  type GuiObject, type Instance, type LuauFunction, type UDim2,
  type UIDragDetector, type Unknown, type Vector2, type Yield,
}

/// Class token for narrowing values to `UIDragDetector`.
pub fn class() -> ClassToken(Instance(UIDragDetector)) {
  types.class_token("UIDragDetector")
}

/// Creates a new `UIDragDetector` instance.
@external(javascript, "roblox:new", "UIDragDetector")
pub fn new() -> Instance(UIDragDetector)

/// Reads the `ActivatedCursorIcon` property of `UIDragDetector`.
@external(javascript, "roblox:get", "ActivatedCursorIcon")
pub fn activated_cursor_icon(self: Instance(UIDragDetector)) -> ContentId

/// Sets the `ActivatedCursorIcon` property of `UIDragDetector`.
@external(javascript, "roblox:set", "ActivatedCursorIcon")
pub fn set_activated_cursor_icon(
  self: Instance(UIDragDetector),
  value value: ContentId,
) -> Nil

/// Reads the `ActivatedCursorIconContent` property of `UIDragDetector`.
@external(javascript, "roblox:get", "ActivatedCursorIconContent")
pub fn activated_cursor_icon_content(self: Instance(UIDragDetector)) -> Content

/// Sets the `ActivatedCursorIconContent` property of `UIDragDetector`.
@external(javascript, "roblox:set", "ActivatedCursorIconContent")
pub fn set_activated_cursor_icon_content(
  self: Instance(UIDragDetector),
  value value: Content,
) -> Nil

/// Reads the `BoundingBehavior` property of `UIDragDetector`.
@external(javascript, "roblox:get", "BoundingBehavior")
pub fn bounding_behavior(
  self: Instance(UIDragDetector),
) -> ui_drag_detector_bounding_behavior.UIDragDetectorBoundingBehavior

/// Sets the `BoundingBehavior` property of `UIDragDetector`.
@external(javascript, "roblox:set", "BoundingBehavior")
pub fn set_bounding_behavior(
  self: Instance(UIDragDetector),
  value value: ui_drag_detector_bounding_behavior.UIDragDetectorBoundingBehavior,
) -> Nil

/// Reads the `BoundingUI` property of `UIDragDetector`.
@external(javascript, "roblox:get_option", "BoundingUI")
pub fn bounding_ui(
  self: Instance(UIDragDetector),
) -> Option(Instance(GuiBase2d(Unknown)))

/// Sets the `BoundingUI` property of `UIDragDetector`.
@external(javascript, "roblox:set_option", "BoundingUI")
pub fn set_bounding_ui(
  self: Instance(UIDragDetector),
  value value: Option(Instance(GuiBase2d(sub_1))),
) -> Nil

/// Reads the `CursorIcon` property of `UIDragDetector`.
@external(javascript, "roblox:get", "CursorIcon")
pub fn cursor_icon(self: Instance(UIDragDetector)) -> ContentId

/// Sets the `CursorIcon` property of `UIDragDetector`.
@external(javascript, "roblox:set", "CursorIcon")
pub fn set_cursor_icon(
  self: Instance(UIDragDetector),
  value value: ContentId,
) -> Nil

/// Reads the `CursorIconContent` property of `UIDragDetector`.
@external(javascript, "roblox:get", "CursorIconContent")
pub fn cursor_icon_content(self: Instance(UIDragDetector)) -> Content

/// Sets the `CursorIconContent` property of `UIDragDetector`.
@external(javascript, "roblox:set", "CursorIconContent")
pub fn set_cursor_icon_content(
  self: Instance(UIDragDetector),
  value value: Content,
) -> Nil

/// Reads the `DragAxis` property of `UIDragDetector`.
@external(javascript, "roblox:get", "DragAxis")
pub fn drag_axis(self: Instance(UIDragDetector)) -> Vector2

/// Sets the `DragAxis` property of `UIDragDetector`.
@external(javascript, "roblox:set", "DragAxis")
pub fn set_drag_axis(
  self: Instance(UIDragDetector),
  value value: Vector2,
) -> Nil

/// Reads the `DragRelativity` property of `UIDragDetector`.
@external(javascript, "roblox:get", "DragRelativity")
pub fn drag_relativity(
  self: Instance(UIDragDetector),
) -> ui_drag_detector_drag_relativity.UIDragDetectorDragRelativity

/// Sets the `DragRelativity` property of `UIDragDetector`.
@external(javascript, "roblox:set", "DragRelativity")
pub fn set_drag_relativity(
  self: Instance(UIDragDetector),
  value value: ui_drag_detector_drag_relativity.UIDragDetectorDragRelativity,
) -> Nil

/// Reads the `DragRotation` property of `UIDragDetector`.
@external(javascript, "roblox:get", "DragRotation")
pub fn drag_rotation(self: Instance(UIDragDetector)) -> Float

/// Sets the `DragRotation` property of `UIDragDetector`.
@external(javascript, "roblox:set", "DragRotation")
pub fn set_drag_rotation(
  self: Instance(UIDragDetector),
  value value: Float,
) -> Nil

/// Reads the `DragSpace` property of `UIDragDetector`.
@external(javascript, "roblox:get", "DragSpace")
pub fn drag_space(
  self: Instance(UIDragDetector),
) -> ui_drag_detector_drag_space.UIDragDetectorDragSpace

/// Sets the `DragSpace` property of `UIDragDetector`.
@external(javascript, "roblox:set", "DragSpace")
pub fn set_drag_space(
  self: Instance(UIDragDetector),
  value value: ui_drag_detector_drag_space.UIDragDetectorDragSpace,
) -> Nil

/// Reads the `DragStyle` property of `UIDragDetector`.
@external(javascript, "roblox:get", "DragStyle")
pub fn drag_style(
  self: Instance(UIDragDetector),
) -> ui_drag_detector_drag_style.UIDragDetectorDragStyle

/// Sets the `DragStyle` property of `UIDragDetector`.
@external(javascript, "roblox:set", "DragStyle")
pub fn set_drag_style(
  self: Instance(UIDragDetector),
  value value: ui_drag_detector_drag_style.UIDragDetectorDragStyle,
) -> Nil

/// Reads the `DragUDim2` property of `UIDragDetector`.
@external(javascript, "roblox:get", "DragUDim2")
pub fn drag_udim2(self: Instance(UIDragDetector)) -> UDim2

/// Sets the `DragUDim2` property of `UIDragDetector`.
@external(javascript, "roblox:set", "DragUDim2")
pub fn set_drag_udim2(self: Instance(UIDragDetector), value value: UDim2) -> Nil

/// Reads the `Enabled` property of `UIDragDetector`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(UIDragDetector)) -> Bool

/// Sets the `Enabled` property of `UIDragDetector`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(UIDragDetector), value value: Bool) -> Nil

/// Reads the `MaxDragAngle` property of `UIDragDetector`.
@external(javascript, "roblox:get", "MaxDragAngle")
pub fn max_drag_angle(self: Instance(UIDragDetector)) -> Float

/// Sets the `MaxDragAngle` property of `UIDragDetector`.
@external(javascript, "roblox:set", "MaxDragAngle")
pub fn set_max_drag_angle(
  self: Instance(UIDragDetector),
  value value: Float,
) -> Nil

/// Reads the `MaxDragTranslation` property of `UIDragDetector`.
@external(javascript, "roblox:get", "MaxDragTranslation")
pub fn max_drag_translation(self: Instance(UIDragDetector)) -> UDim2

/// Sets the `MaxDragTranslation` property of `UIDragDetector`.
@external(javascript, "roblox:set", "MaxDragTranslation")
pub fn set_max_drag_translation(
  self: Instance(UIDragDetector),
  value value: UDim2,
) -> Nil

/// Reads the `MinDragAngle` property of `UIDragDetector`.
@external(javascript, "roblox:get", "MinDragAngle")
pub fn min_drag_angle(self: Instance(UIDragDetector)) -> Float

/// Sets the `MinDragAngle` property of `UIDragDetector`.
@external(javascript, "roblox:set", "MinDragAngle")
pub fn set_min_drag_angle(
  self: Instance(UIDragDetector),
  value value: Float,
) -> Nil

/// Reads the `MinDragTranslation` property of `UIDragDetector`.
@external(javascript, "roblox:get", "MinDragTranslation")
pub fn min_drag_translation(self: Instance(UIDragDetector)) -> UDim2

/// Sets the `MinDragTranslation` property of `UIDragDetector`.
@external(javascript, "roblox:set", "MinDragTranslation")
pub fn set_min_drag_translation(
  self: Instance(UIDragDetector),
  value value: UDim2,
) -> Nil

/// Reads the `ReferenceUIInstance` property of `UIDragDetector`.
@external(javascript, "roblox:get_option", "ReferenceUIInstance")
pub fn reference_ui_instance(
  self: Instance(UIDragDetector),
) -> Option(Instance(GuiBase2d(GuiObject(Unknown))))

/// Sets the `ReferenceUIInstance` property of `UIDragDetector`.
@external(javascript, "roblox:set_option", "ReferenceUIInstance")
pub fn set_reference_ui_instance(
  self: Instance(UIDragDetector),
  value value: Option(Instance(GuiBase2d(GuiObject(sub_1)))),
) -> Nil

/// Reads the `ResponseStyle` property of `UIDragDetector`.
@external(javascript, "roblox:get", "ResponseStyle")
pub fn response_style(
  self: Instance(UIDragDetector),
) -> ui_drag_detector_response_style.UIDragDetectorResponseStyle

/// Sets the `ResponseStyle` property of `UIDragDetector`.
@external(javascript, "roblox:set", "ResponseStyle")
pub fn set_response_style(
  self: Instance(UIDragDetector),
  value value: ui_drag_detector_response_style.UIDragDetectorResponseStyle,
) -> Nil

/// Reads the `Selectable` property of `UIDragDetector`.
@external(javascript, "roblox:get", "Selectable")
pub fn selectable(self: Instance(UIDragDetector)) -> Bool

/// Sets the `Selectable` property of `UIDragDetector`.
@external(javascript, "roblox:set", "Selectable")
pub fn set_selectable(self: Instance(UIDragDetector), value value: Bool) -> Nil

/// Reads the `SelectionModeDragSpeed` property of `UIDragDetector`.
@external(javascript, "roblox:get", "SelectionModeDragSpeed")
pub fn selection_mode_drag_speed(self: Instance(UIDragDetector)) -> UDim2

/// Sets the `SelectionModeDragSpeed` property of `UIDragDetector`.
@external(javascript, "roblox:set", "SelectionModeDragSpeed")
pub fn set_selection_mode_drag_speed(
  self: Instance(UIDragDetector),
  value value: UDim2,
) -> Nil

/// Reads the `SelectionModeRotateSpeed` property of `UIDragDetector`.
@external(javascript, "roblox:get", "SelectionModeRotateSpeed")
pub fn selection_mode_rotate_speed(self: Instance(UIDragDetector)) -> Float

/// Sets the `SelectionModeRotateSpeed` property of `UIDragDetector`.
@external(javascript, "roblox:set", "SelectionModeRotateSpeed")
pub fn set_selection_mode_rotate_speed(
  self: Instance(UIDragDetector),
  value value: Float,
) -> Nil

/// Reads the `UIDragSpeedAxisMapping` property of `UIDragDetector`.
@external(javascript, "roblox:get", "UIDragSpeedAxisMapping")
pub fn ui_drag_speed_axis_mapping(
  self: Instance(UIDragDetector),
) -> ui_drag_speed_axis_mapping.UIDragSpeedAxisMapping

/// Sets the `UIDragSpeedAxisMapping` property of `UIDragDetector`.
@external(javascript, "roblox:set", "UIDragSpeedAxisMapping")
pub fn set_ui_drag_speed_axis_mapping(
  self: Instance(UIDragDetector),
  value value: ui_drag_speed_axis_mapping.UIDragSpeedAxisMapping,
) -> Nil

/// Calls `UIDragDetector:AddConstraintFunction`.
@external(javascript, "roblox:method", "AddConstraintFunction")
pub fn add_constraint_function(
  self: Instance(UIDragDetector),
  priority priority: Int,
  function function: LuauFunction,
) -> Connection

/// Calls `UIDragDetector:GetReferencePosition`.
@external(javascript, "roblox:method", "GetReferencePosition")
pub fn get_reference_position(self: Instance(UIDragDetector)) -> UDim2

/// Calls `UIDragDetector:GetReferenceRotation`.
@external(javascript, "roblox:method", "GetReferenceRotation")
pub fn get_reference_rotation(self: Instance(UIDragDetector)) -> Float

/// Calls `UIDragDetector:SetDragStyleFunction`.
@external(javascript, "roblox:method", "SetDragStyleFunction")
pub fn set_drag_style_function(
  self: Instance(UIDragDetector),
  function function: LuauFunction,
) -> Nil

/// Connects to the `UIDragDetector.DragContinue` event.
@external(javascript, "roblox:event_connect", "DragContinue")
pub fn on_drag_continue(
  self: Instance(UIDragDetector),
  notify: fn(Vector2) -> Nil,
) -> Connection

/// Connects once to the `UIDragDetector.DragContinue` event.
@external(javascript, "roblox:event_once", "DragContinue")
pub fn once_drag_continue(
  self: Instance(UIDragDetector),
  notify: fn(Vector2) -> Nil,
) -> Connection

/// Yields until `UIDragDetector.DragContinue` fires.
@external(javascript, "roblox:event_wait", "DragContinue")
pub fn wait_drag_continue(
  self: Instance(UIDragDetector),
  yield: Yield,
) -> Vector2

/// Connects to the `UIDragDetector.DragEnd` event.
@external(javascript, "roblox:event_connect", "DragEnd")
pub fn on_drag_end(
  self: Instance(UIDragDetector),
  notify: fn(Vector2) -> Nil,
) -> Connection

/// Connects once to the `UIDragDetector.DragEnd` event.
@external(javascript, "roblox:event_once", "DragEnd")
pub fn once_drag_end(
  self: Instance(UIDragDetector),
  notify: fn(Vector2) -> Nil,
) -> Connection

/// Yields until `UIDragDetector.DragEnd` fires.
@external(javascript, "roblox:event_wait", "DragEnd")
pub fn wait_drag_end(self: Instance(UIDragDetector), yield: Yield) -> Vector2

/// Connects to the `UIDragDetector.DragStart` event.
@external(javascript, "roblox:event_connect", "DragStart")
pub fn on_drag_start(
  self: Instance(UIDragDetector),
  notify: fn(Vector2) -> Nil,
) -> Connection

/// Connects once to the `UIDragDetector.DragStart` event.
@external(javascript, "roblox:event_once", "DragStart")
pub fn once_drag_start(
  self: Instance(UIDragDetector),
  notify: fn(Vector2) -> Nil,
) -> Connection

/// Yields until `UIDragDetector.DragStart` fires.
@external(javascript, "roblox:event_wait", "DragStart")
pub fn wait_drag_start(self: Instance(UIDragDetector), yield: Yield) -> Vector2
