import gleam/option.{type Option}
import roblox/enums/automatic_size
import roblox/enums/border_mode
import roblox/enums/gui_navigation_direction
import roblox/enums/gui_state
import roblox/enums/input_sink
import roblox/enums/size_constraint
import roblox/enums/swipe_direction
import roblox/enums/user_input_state
import roblox/types.{
  type Array, type ClassToken, type Color3, type Connection, type GuiBase2d,
  type GuiObject, type InputObject, type Instance, type UDim2, type Unknown,
  type Variant, type Vector2, type Yield,
}

/// Class token for narrowing values to `GuiObject`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(Unknown)))) {
  types.class_token("GuiObject")
}

/// Reads the `Active` property of `GuiObject`.
@external(javascript, "roblox:get", "Active")
pub fn active(self: Instance(GuiBase2d(GuiObject(sub)))) -> Bool

/// Sets the `Active` property of `GuiObject`.
@external(javascript, "roblox:set", "Active")
pub fn set_active(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Bool,
) -> Nil

/// Reads the `AnchorPoint` property of `GuiObject`.
@external(javascript, "roblox:get", "AnchorPoint")
pub fn anchor_point(self: Instance(GuiBase2d(GuiObject(sub)))) -> Vector2

/// Sets the `AnchorPoint` property of `GuiObject`.
@external(javascript, "roblox:set", "AnchorPoint")
pub fn set_anchor_point(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Vector2,
) -> Nil

/// Reads the `AutomaticSize` property of `GuiObject`.
@external(javascript, "roblox:get", "AutomaticSize")
pub fn automatic_size(
  self: Instance(GuiBase2d(GuiObject(sub))),
) -> automatic_size.AutomaticSize

/// Sets the `AutomaticSize` property of `GuiObject`.
@external(javascript, "roblox:set", "AutomaticSize")
pub fn set_automatic_size(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: automatic_size.AutomaticSize,
) -> Nil

/// Reads the `BackgroundColor3` property of `GuiObject`.
@external(javascript, "roblox:get", "BackgroundColor3")
pub fn background_color3(self: Instance(GuiBase2d(GuiObject(sub)))) -> Color3

/// Sets the `BackgroundColor3` property of `GuiObject`.
@external(javascript, "roblox:set", "BackgroundColor3")
pub fn set_background_color3(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Color3,
) -> Nil

/// Reads the `BackgroundTransparency` property of `GuiObject`.
@external(javascript, "roblox:get", "BackgroundTransparency")
pub fn background_transparency(
  self: Instance(GuiBase2d(GuiObject(sub))),
) -> Float

/// Sets the `BackgroundTransparency` property of `GuiObject`.
@external(javascript, "roblox:set", "BackgroundTransparency")
pub fn set_background_transparency(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Float,
) -> Nil

/// Reads the `BorderColor3` property of `GuiObject`.
@external(javascript, "roblox:get", "BorderColor3")
pub fn border_color3(self: Instance(GuiBase2d(GuiObject(sub)))) -> Color3

/// Sets the `BorderColor3` property of `GuiObject`.
@external(javascript, "roblox:set", "BorderColor3")
pub fn set_border_color3(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Color3,
) -> Nil

/// Reads the `BorderMode` property of `GuiObject`.
@external(javascript, "roblox:get", "BorderMode")
pub fn border_mode(
  self: Instance(GuiBase2d(GuiObject(sub))),
) -> border_mode.BorderMode

/// Sets the `BorderMode` property of `GuiObject`.
@external(javascript, "roblox:set", "BorderMode")
pub fn set_border_mode(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: border_mode.BorderMode,
) -> Nil

/// Reads the `BorderSizePixel` property of `GuiObject`.
@external(javascript, "roblox:get", "BorderSizePixel")
pub fn border_size_pixel(self: Instance(GuiBase2d(GuiObject(sub)))) -> Int

/// Sets the `BorderSizePixel` property of `GuiObject`.
@external(javascript, "roblox:set", "BorderSizePixel")
pub fn set_border_size_pixel(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Int,
) -> Nil

/// Reads the `ClipsDescendants` property of `GuiObject`.
@external(javascript, "roblox:get", "ClipsDescendants")
pub fn clips_descendants(self: Instance(GuiBase2d(GuiObject(sub)))) -> Bool

/// Sets the `ClipsDescendants` property of `GuiObject`.
@external(javascript, "roblox:set", "ClipsDescendants")
pub fn set_clips_descendants(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Bool,
) -> Nil

/// Reads the `GuiState` property of `GuiObject`.
@external(javascript, "roblox:get", "GuiState")
pub fn gui_state(
  self: Instance(GuiBase2d(GuiObject(sub))),
) -> gui_state.GuiState

/// Reads the `InputSink` property of `GuiObject`.
@external(javascript, "roblox:get", "InputSink")
pub fn input_sink(
  self: Instance(GuiBase2d(GuiObject(sub))),
) -> input_sink.InputSink

/// Sets the `InputSink` property of `GuiObject`.
@external(javascript, "roblox:set", "InputSink")
pub fn set_input_sink(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: input_sink.InputSink,
) -> Nil

/// Reads the `Interactable` property of `GuiObject`.
@external(javascript, "roblox:get", "Interactable")
pub fn interactable(self: Instance(GuiBase2d(GuiObject(sub)))) -> Bool

/// Sets the `Interactable` property of `GuiObject`.
@external(javascript, "roblox:set", "Interactable")
pub fn set_interactable(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Bool,
) -> Nil

/// Reads the `LayoutOrder` property of `GuiObject`.
@external(javascript, "roblox:get", "LayoutOrder")
pub fn layout_order(self: Instance(GuiBase2d(GuiObject(sub)))) -> Int

/// Sets the `LayoutOrder` property of `GuiObject`.
@external(javascript, "roblox:set", "LayoutOrder")
pub fn set_layout_order(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Int,
) -> Nil

/// Reads the `NextSelectionDown` property of `GuiObject`.
@external(javascript, "roblox:get_option", "NextSelectionDown")
pub fn next_selection_down(
  self: Instance(GuiBase2d(GuiObject(sub))),
) -> Option(Instance(GuiBase2d(GuiObject(Unknown))))

/// Sets the `NextSelectionDown` property of `GuiObject`.
@external(javascript, "roblox:set_option", "NextSelectionDown")
pub fn set_next_selection_down(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Option(Instance(GuiBase2d(GuiObject(sub_1)))),
) -> Nil

/// Reads the `NextSelectionLeft` property of `GuiObject`.
@external(javascript, "roblox:get_option", "NextSelectionLeft")
pub fn next_selection_left(
  self: Instance(GuiBase2d(GuiObject(sub))),
) -> Option(Instance(GuiBase2d(GuiObject(Unknown))))

/// Sets the `NextSelectionLeft` property of `GuiObject`.
@external(javascript, "roblox:set_option", "NextSelectionLeft")
pub fn set_next_selection_left(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Option(Instance(GuiBase2d(GuiObject(sub_1)))),
) -> Nil

/// Reads the `NextSelectionRight` property of `GuiObject`.
@external(javascript, "roblox:get_option", "NextSelectionRight")
pub fn next_selection_right(
  self: Instance(GuiBase2d(GuiObject(sub))),
) -> Option(Instance(GuiBase2d(GuiObject(Unknown))))

/// Sets the `NextSelectionRight` property of `GuiObject`.
@external(javascript, "roblox:set_option", "NextSelectionRight")
pub fn set_next_selection_right(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Option(Instance(GuiBase2d(GuiObject(sub_1)))),
) -> Nil

/// Reads the `NextSelectionUp` property of `GuiObject`.
@external(javascript, "roblox:get_option", "NextSelectionUp")
pub fn next_selection_up(
  self: Instance(GuiBase2d(GuiObject(sub))),
) -> Option(Instance(GuiBase2d(GuiObject(Unknown))))

/// Sets the `NextSelectionUp` property of `GuiObject`.
@external(javascript, "roblox:set_option", "NextSelectionUp")
pub fn set_next_selection_up(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Option(Instance(GuiBase2d(GuiObject(sub_1)))),
) -> Nil

/// Reads the `Position` property of `GuiObject`.
@external(javascript, "roblox:get", "Position")
pub fn position(self: Instance(GuiBase2d(GuiObject(sub)))) -> UDim2

/// Sets the `Position` property of `GuiObject`.
@external(javascript, "roblox:set", "Position")
pub fn set_position(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: UDim2,
) -> Nil

/// Reads the `Rotation` property of `GuiObject`.
@external(javascript, "roblox:get", "Rotation")
pub fn rotation(self: Instance(GuiBase2d(GuiObject(sub)))) -> Float

/// Sets the `Rotation` property of `GuiObject`.
@external(javascript, "roblox:set", "Rotation")
pub fn set_rotation(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Float,
) -> Nil

/// Reads the `Selectable` property of `GuiObject`.
@external(javascript, "roblox:get", "Selectable")
pub fn selectable(self: Instance(GuiBase2d(GuiObject(sub)))) -> Bool

/// Sets the `Selectable` property of `GuiObject`.
@external(javascript, "roblox:set", "Selectable")
pub fn set_selectable(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Bool,
) -> Nil

/// Reads the `SelectionImageObject` property of `GuiObject`.
@external(javascript, "roblox:get_option", "SelectionImageObject")
pub fn selection_image_object(
  self: Instance(GuiBase2d(GuiObject(sub))),
) -> Option(Instance(GuiBase2d(GuiObject(Unknown))))

/// Sets the `SelectionImageObject` property of `GuiObject`.
@external(javascript, "roblox:set_option", "SelectionImageObject")
pub fn set_selection_image_object(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Option(Instance(GuiBase2d(GuiObject(sub_1)))),
) -> Nil

/// Reads the `SelectionOrder` property of `GuiObject`.
@external(javascript, "roblox:get", "SelectionOrder")
pub fn selection_order(self: Instance(GuiBase2d(GuiObject(sub)))) -> Int

/// Sets the `SelectionOrder` property of `GuiObject`.
@external(javascript, "roblox:set", "SelectionOrder")
pub fn set_selection_order(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Int,
) -> Nil

/// Reads the `Size` property of `GuiObject`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Instance(GuiBase2d(GuiObject(sub)))) -> UDim2

/// Sets the `Size` property of `GuiObject`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: UDim2,
) -> Nil

/// Reads the `SizeConstraint` property of `GuiObject`.
@external(javascript, "roblox:get", "SizeConstraint")
pub fn size_constraint(
  self: Instance(GuiBase2d(GuiObject(sub))),
) -> size_constraint.SizeConstraint

/// Sets the `SizeConstraint` property of `GuiObject`.
@external(javascript, "roblox:set", "SizeConstraint")
pub fn set_size_constraint(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: size_constraint.SizeConstraint,
) -> Nil

/// Reads the `Visible` property of `GuiObject`.
@external(javascript, "roblox:get", "Visible")
pub fn visible(self: Instance(GuiBase2d(GuiObject(sub)))) -> Bool

/// Sets the `Visible` property of `GuiObject`.
@external(javascript, "roblox:set", "Visible")
pub fn set_visible(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Bool,
) -> Nil

/// Reads the `ZIndex` property of `GuiObject`.
@external(javascript, "roblox:get", "ZIndex")
pub fn z_index(self: Instance(GuiBase2d(GuiObject(sub)))) -> Int

/// Sets the `ZIndex` property of `GuiObject`.
@external(javascript, "roblox:set", "ZIndex")
pub fn set_z_index(
  self: Instance(GuiBase2d(GuiObject(sub))),
  value value: Int,
) -> Nil

/// Connects to the `GuiObject.InputBegan` event.
@external(javascript, "roblox:event_connect", "InputBegan")
pub fn on_input_began(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Instance(InputObject)) -> Nil,
) -> Connection

/// Connects once to the `GuiObject.InputBegan` event.
@external(javascript, "roblox:event_once", "InputBegan")
pub fn once_input_began(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Instance(InputObject)) -> Nil,
) -> Connection

/// Yields until `GuiObject.InputBegan` fires.
@external(javascript, "roblox:event_wait", "InputBegan")
pub fn wait_input_began(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> Instance(InputObject)

/// Connects to the `GuiObject.InputChanged` event.
@external(javascript, "roblox:event_connect", "InputChanged")
pub fn on_input_changed(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Instance(InputObject)) -> Nil,
) -> Connection

/// Connects once to the `GuiObject.InputChanged` event.
@external(javascript, "roblox:event_once", "InputChanged")
pub fn once_input_changed(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Instance(InputObject)) -> Nil,
) -> Connection

/// Yields until `GuiObject.InputChanged` fires.
@external(javascript, "roblox:event_wait", "InputChanged")
pub fn wait_input_changed(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> Instance(InputObject)

/// Connects to the `GuiObject.InputEnded` event.
@external(javascript, "roblox:event_connect", "InputEnded")
pub fn on_input_ended(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Instance(InputObject)) -> Nil,
) -> Connection

/// Connects once to the `GuiObject.InputEnded` event.
@external(javascript, "roblox:event_once", "InputEnded")
pub fn once_input_ended(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Instance(InputObject)) -> Nil,
) -> Connection

/// Yields until `GuiObject.InputEnded` fires.
@external(javascript, "roblox:event_wait", "InputEnded")
pub fn wait_input_ended(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> Instance(InputObject)

/// Connects to the `GuiObject.MouseEnter` event.
@external(javascript, "roblox:event_connect", "MouseEnter")
pub fn on_mouse_enter(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Connects once to the `GuiObject.MouseEnter` event.
@external(javascript, "roblox:event_once", "MouseEnter")
pub fn once_mouse_enter(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Yields until `GuiObject.MouseEnter` fires.
@external(javascript, "roblox:event_wait_tuple", "MouseEnter")
pub fn wait_mouse_enter(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> #(Int, Int)

/// Connects to the `GuiObject.MouseLeave` event.
@external(javascript, "roblox:event_connect", "MouseLeave")
pub fn on_mouse_leave(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Connects once to the `GuiObject.MouseLeave` event.
@external(javascript, "roblox:event_once", "MouseLeave")
pub fn once_mouse_leave(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Yields until `GuiObject.MouseLeave` fires.
@external(javascript, "roblox:event_wait_tuple", "MouseLeave")
pub fn wait_mouse_leave(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> #(Int, Int)

/// Connects to the `GuiObject.MouseMoved` event.
@external(javascript, "roblox:event_connect", "MouseMoved")
pub fn on_mouse_moved(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Connects once to the `GuiObject.MouseMoved` event.
@external(javascript, "roblox:event_once", "MouseMoved")
pub fn once_mouse_moved(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Yields until `GuiObject.MouseMoved` fires.
@external(javascript, "roblox:event_wait_tuple", "MouseMoved")
pub fn wait_mouse_moved(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> #(Int, Int)

/// Connects to the `GuiObject.MouseWheelBackward` event.
@external(javascript, "roblox:event_connect", "MouseWheelBackward")
pub fn on_mouse_wheel_backward(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Connects once to the `GuiObject.MouseWheelBackward` event.
@external(javascript, "roblox:event_once", "MouseWheelBackward")
pub fn once_mouse_wheel_backward(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Yields until `GuiObject.MouseWheelBackward` fires.
@external(javascript, "roblox:event_wait_tuple", "MouseWheelBackward")
pub fn wait_mouse_wheel_backward(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> #(Int, Int)

/// Connects to the `GuiObject.MouseWheelForward` event.
@external(javascript, "roblox:event_connect", "MouseWheelForward")
pub fn on_mouse_wheel_forward(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Connects once to the `GuiObject.MouseWheelForward` event.
@external(javascript, "roblox:event_once", "MouseWheelForward")
pub fn once_mouse_wheel_forward(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Yields until `GuiObject.MouseWheelForward` fires.
@external(javascript, "roblox:event_wait_tuple", "MouseWheelForward")
pub fn wait_mouse_wheel_forward(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> #(Int, Int)

/// Connects to the `GuiObject.SelectionGained` event.
@external(javascript, "roblox:event_connect", "SelectionGained")
pub fn on_selection_gained(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(gui_navigation_direction.GuiNavigationDirection) -> Nil,
) -> Connection

/// Connects once to the `GuiObject.SelectionGained` event.
@external(javascript, "roblox:event_once", "SelectionGained")
pub fn once_selection_gained(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(gui_navigation_direction.GuiNavigationDirection) -> Nil,
) -> Connection

/// Yields until `GuiObject.SelectionGained` fires.
@external(javascript, "roblox:event_wait", "SelectionGained")
pub fn wait_selection_gained(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> gui_navigation_direction.GuiNavigationDirection

/// Connects to the `GuiObject.SelectionLost` event.
@external(javascript, "roblox:event_connect", "SelectionLost")
pub fn on_selection_lost(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(gui_navigation_direction.GuiNavigationDirection) -> Nil,
) -> Connection

/// Connects once to the `GuiObject.SelectionLost` event.
@external(javascript, "roblox:event_once", "SelectionLost")
pub fn once_selection_lost(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(gui_navigation_direction.GuiNavigationDirection) -> Nil,
) -> Connection

/// Yields until `GuiObject.SelectionLost` fires.
@external(javascript, "roblox:event_wait", "SelectionLost")
pub fn wait_selection_lost(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> gui_navigation_direction.GuiNavigationDirection

/// Connects to the `GuiObject.TouchLongPress` event.
@external(javascript, "roblox:event_connect", "TouchLongPress")
pub fn on_touch_long_press(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Array(Variant), user_input_state.UserInputState) -> Nil,
) -> Connection

/// Connects once to the `GuiObject.TouchLongPress` event.
@external(javascript, "roblox:event_once", "TouchLongPress")
pub fn once_touch_long_press(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Array(Variant), user_input_state.UserInputState) -> Nil,
) -> Connection

/// Yields until `GuiObject.TouchLongPress` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchLongPress")
pub fn wait_touch_long_press(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> #(Array(Variant), user_input_state.UserInputState)

/// Connects to the `GuiObject.TouchPan` event.
@external(javascript, "roblox:event_connect", "TouchPan")
pub fn on_touch_pan(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Array(Variant), Vector2, Vector2, user_input_state.UserInputState) ->
    Nil,
) -> Connection

/// Connects once to the `GuiObject.TouchPan` event.
@external(javascript, "roblox:event_once", "TouchPan")
pub fn once_touch_pan(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Array(Variant), Vector2, Vector2, user_input_state.UserInputState) ->
    Nil,
) -> Connection

/// Yields until `GuiObject.TouchPan` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchPan")
pub fn wait_touch_pan(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> #(Array(Variant), Vector2, Vector2, user_input_state.UserInputState)

/// Connects to the `GuiObject.TouchPinch` event.
@external(javascript, "roblox:event_connect", "TouchPinch")
pub fn on_touch_pinch(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Array(Variant), Float, Float, user_input_state.UserInputState) ->
    Nil,
) -> Connection

/// Connects once to the `GuiObject.TouchPinch` event.
@external(javascript, "roblox:event_once", "TouchPinch")
pub fn once_touch_pinch(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Array(Variant), Float, Float, user_input_state.UserInputState) ->
    Nil,
) -> Connection

/// Yields until `GuiObject.TouchPinch` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchPinch")
pub fn wait_touch_pinch(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> #(Array(Variant), Float, Float, user_input_state.UserInputState)

/// Connects to the `GuiObject.TouchRotate` event.
@external(javascript, "roblox:event_connect", "TouchRotate")
pub fn on_touch_rotate(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Array(Variant), Float, Float, user_input_state.UserInputState) ->
    Nil,
) -> Connection

/// Connects once to the `GuiObject.TouchRotate` event.
@external(javascript, "roblox:event_once", "TouchRotate")
pub fn once_touch_rotate(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Array(Variant), Float, Float, user_input_state.UserInputState) ->
    Nil,
) -> Connection

/// Yields until `GuiObject.TouchRotate` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchRotate")
pub fn wait_touch_rotate(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> #(Array(Variant), Float, Float, user_input_state.UserInputState)

/// Connects to the `GuiObject.TouchSwipe` event.
@external(javascript, "roblox:event_connect", "TouchSwipe")
pub fn on_touch_swipe(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(swipe_direction.SwipeDirection, Int) -> Nil,
) -> Connection

/// Connects once to the `GuiObject.TouchSwipe` event.
@external(javascript, "roblox:event_once", "TouchSwipe")
pub fn once_touch_swipe(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(swipe_direction.SwipeDirection, Int) -> Nil,
) -> Connection

/// Yields until `GuiObject.TouchSwipe` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchSwipe")
pub fn wait_touch_swipe(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> #(swipe_direction.SwipeDirection, Int)

/// Connects to the `GuiObject.TouchTap` event.
@external(javascript, "roblox:event_connect", "TouchTap")
pub fn on_touch_tap(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Array(Variant)) -> Nil,
) -> Connection

/// Connects once to the `GuiObject.TouchTap` event.
@external(javascript, "roblox:event_once", "TouchTap")
pub fn once_touch_tap(
  self: Instance(GuiBase2d(GuiObject(sub))),
  notify: fn(Array(Variant)) -> Nil,
) -> Connection

/// Yields until `GuiObject.TouchTap` fires.
@external(javascript, "roblox:event_wait", "TouchTap")
pub fn wait_touch_tap(
  self: Instance(GuiBase2d(GuiObject(sub))),
  yield: Yield,
) -> Array(Variant)
