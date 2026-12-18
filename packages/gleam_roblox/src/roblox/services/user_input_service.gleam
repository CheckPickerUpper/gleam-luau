import gleam/option.{type Option}
import roblox/enums/key_code
import roblox/enums/key_code_string_format
import roblox/enums/mouse_behavior
import roblox/enums/preferred_input
import roblox/enums/swipe_direction
import roblox/enums/user_input_state
import roblox/enums/user_input_type
import roblox/types.{
  type Array, type CFrame, type ClassToken, type Connection, type Content,
  type ContentId, type GuiBase2d, type GuiObject, type InputObject,
  type Instance, type Object, type TextBox, type Unknown, type UserInputService,
  type Variant, type Vector2, type Yield,
}

/// Class token for narrowing values to `UserInputService`.
pub fn class() -> ClassToken(Instance(UserInputService)) {
  types.class_token("UserInputService")
}

/// Returns the `UserInputService` singleton service.
@external(javascript, "roblox:service", "UserInputService")
pub fn service() -> Instance(UserInputService)

/// Reads the `AccelerometerEnabled` property of `UserInputService`.
@external(javascript, "roblox:get", "AccelerometerEnabled")
pub fn accelerometer_enabled(self: Instance(UserInputService)) -> Bool

/// Reads the `GamepadEnabled` property of `UserInputService`.
@external(javascript, "roblox:get", "GamepadEnabled")
pub fn gamepad_enabled(self: Instance(UserInputService)) -> Bool

/// Reads the `GyroscopeEnabled` property of `UserInputService`.
@external(javascript, "roblox:get", "GyroscopeEnabled")
pub fn gyroscope_enabled(self: Instance(UserInputService)) -> Bool

/// Reads the `KeyboardEnabled` property of `UserInputService`.
@external(javascript, "roblox:get", "KeyboardEnabled")
pub fn keyboard_enabled(self: Instance(UserInputService)) -> Bool

/// Reads the `MouseBehavior` property of `UserInputService`.
@external(javascript, "roblox:get", "MouseBehavior")
pub fn mouse_behavior(
  self: Instance(UserInputService),
) -> mouse_behavior.MouseBehavior

/// Sets the `MouseBehavior` property of `UserInputService`.
@external(javascript, "roblox:set", "MouseBehavior")
pub fn set_mouse_behavior(
  self: Instance(UserInputService),
  value value: mouse_behavior.MouseBehavior,
) -> Nil

/// Reads the `MouseDeltaSensitivity` property of `UserInputService`.
@external(javascript, "roblox:get", "MouseDeltaSensitivity")
pub fn mouse_delta_sensitivity(self: Instance(UserInputService)) -> Float

/// Sets the `MouseDeltaSensitivity` property of `UserInputService`.
@external(javascript, "roblox:set", "MouseDeltaSensitivity")
pub fn set_mouse_delta_sensitivity(
  self: Instance(UserInputService),
  value value: Float,
) -> Nil

/// Reads the `MouseEnabled` property of `UserInputService`.
@external(javascript, "roblox:get", "MouseEnabled")
pub fn mouse_enabled(self: Instance(UserInputService)) -> Bool

/// Reads the `MouseIcon` property of `UserInputService`.
@external(javascript, "roblox:get", "MouseIcon")
pub fn mouse_icon(self: Instance(UserInputService)) -> ContentId

/// Sets the `MouseIcon` property of `UserInputService`.
@external(javascript, "roblox:set", "MouseIcon")
pub fn set_mouse_icon(
  self: Instance(UserInputService),
  value value: ContentId,
) -> Nil

/// Reads the `MouseIconContent` property of `UserInputService`.
@external(javascript, "roblox:get", "MouseIconContent")
pub fn mouse_icon_content(self: Instance(UserInputService)) -> Content

/// Sets the `MouseIconContent` property of `UserInputService`.
@external(javascript, "roblox:set", "MouseIconContent")
pub fn set_mouse_icon_content(
  self: Instance(UserInputService),
  value value: Content,
) -> Nil

/// Reads the `MouseIconEnabled` property of `UserInputService`.
@external(javascript, "roblox:get", "MouseIconEnabled")
pub fn mouse_icon_enabled(self: Instance(UserInputService)) -> Bool

/// Sets the `MouseIconEnabled` property of `UserInputService`.
@external(javascript, "roblox:set", "MouseIconEnabled")
pub fn set_mouse_icon_enabled(
  self: Instance(UserInputService),
  value value: Bool,
) -> Nil

/// Reads the `OnScreenKeyboardPosition` property of `UserInputService`.
@external(javascript, "roblox:get", "OnScreenKeyboardPosition")
pub fn on_screen_keyboard_position(self: Instance(UserInputService)) -> Vector2

/// Reads the `OnScreenKeyboardSize` property of `UserInputService`.
@external(javascript, "roblox:get", "OnScreenKeyboardSize")
pub fn on_screen_keyboard_size(self: Instance(UserInputService)) -> Vector2

/// Reads the `OnScreenKeyboardVisible` property of `UserInputService`.
@external(javascript, "roblox:get", "OnScreenKeyboardVisible")
pub fn on_screen_keyboard_visible(self: Instance(UserInputService)) -> Bool

/// Reads the `PreferredInput` property of `UserInputService`.
@external(javascript, "roblox:get", "PreferredInput")
pub fn preferred_input(
  self: Instance(UserInputService),
) -> preferred_input.PreferredInput

/// Reads the `TouchEnabled` property of `UserInputService`.
@external(javascript, "roblox:get", "TouchEnabled")
pub fn touch_enabled(self: Instance(UserInputService)) -> Bool

/// Reads the `VREnabled` property of `UserInputService`.
@external(javascript, "roblox:get", "VREnabled")
pub fn vr_enabled(self: Instance(UserInputService)) -> Bool

/// Calls `UserInputService:CreateVirtualInput`.
@external(javascript, "roblox:method_option", "CreateVirtualInput")
pub fn create_virtual_input(
  self: Instance(UserInputService),
  target target: Instance(sub_1),
) -> Option(Object)

/// Calls `UserInputService:GamepadSupports`.
@external(javascript, "roblox:method", "GamepadSupports")
pub fn gamepad_supports(
  self: Instance(UserInputService),
  gamepad_num gamepad_num: user_input_type.UserInputType,
  gamepad_key_code gamepad_key_code: key_code.KeyCode,
) -> Bool

/// Calls `UserInputService:GetConnectedGamepads`.
@external(javascript, "roblox:method_array", "GetConnectedGamepads")
pub fn get_connected_gamepads(
  self: Instance(UserInputService),
) -> Array(Variant)

/// Calls `UserInputService:GetDeviceAcceleration`.
@external(javascript, "roblox:method_option", "GetDeviceAcceleration")
pub fn get_device_acceleration(
  self: Instance(UserInputService),
) -> Option(Instance(InputObject))

/// Calls `UserInputService:GetDeviceGravity`.
@external(javascript, "roblox:method_option", "GetDeviceGravity")
pub fn get_device_gravity(
  self: Instance(UserInputService),
) -> Option(Instance(InputObject))

/// Calls `UserInputService:GetDeviceRotation`.
@external(javascript, "roblox:method", "GetDeviceRotation")
pub fn get_device_rotation(self: Instance(UserInputService)) -> Variant

/// Calls `UserInputService:GetFocusedTextBox`.
@external(javascript, "roblox:method_option", "GetFocusedTextBox")
pub fn get_focused_text_box(
  self: Instance(UserInputService),
) -> Option(Instance(GuiBase2d(GuiObject(TextBox))))

/// Calls `UserInputService:GetGamepadConnected`.
@external(javascript, "roblox:method", "GetGamepadConnected")
pub fn get_gamepad_connected(
  self: Instance(UserInputService),
  gamepad_num gamepad_num: user_input_type.UserInputType,
) -> Bool

/// Calls `UserInputService:GetGamepadState`.
@external(javascript, "roblox:method_array", "GetGamepadState")
pub fn get_gamepad_state(
  self: Instance(UserInputService),
  gamepad_num gamepad_num: user_input_type.UserInputType,
) -> Array(Instance(Unknown))

/// Calls `UserInputService:GetImageForKeyCode`.
@external(javascript, "roblox:method", "GetImageForKeyCode")
pub fn get_image_for_key_code(
  self: Instance(UserInputService),
  key_code key_code: key_code.KeyCode,
) -> ContentId

/// Calls `UserInputService:GetKeysPressed`.
@external(javascript, "roblox:method_array", "GetKeysPressed")
pub fn get_keys_pressed(
  self: Instance(UserInputService),
) -> Array(Instance(Unknown))

/// Calls `UserInputService:GetLastInputType`.
@external(javascript, "roblox:method", "GetLastInputType")
pub fn get_last_input_type(
  self: Instance(UserInputService),
) -> user_input_type.UserInputType

/// Calls `UserInputService:GetMouseButtonsPressed`.
@external(javascript, "roblox:method_array", "GetMouseButtonsPressed")
pub fn get_mouse_buttons_pressed(
  self: Instance(UserInputService),
) -> Array(Instance(Unknown))

/// Calls `UserInputService:GetMouseDelta`.
@external(javascript, "roblox:method", "GetMouseDelta")
pub fn get_mouse_delta(self: Instance(UserInputService)) -> Vector2

/// Calls `UserInputService:GetMouseLocation`.
@external(javascript, "roblox:method", "GetMouseLocation")
pub fn get_mouse_location(self: Instance(UserInputService)) -> Vector2

/// Calls `UserInputService:GetNavigationGamepads`.
@external(javascript, "roblox:method_array", "GetNavigationGamepads")
pub fn get_navigation_gamepads(
  self: Instance(UserInputService),
) -> Array(Variant)

/// Calls `UserInputService:GetStringForKeyCode`.
@external(javascript, "roblox:method", "GetStringForKeyCode")
pub fn get_string_for_key_code(
  self: Instance(UserInputService),
  key_code key_code: key_code.KeyCode,
  format format: key_code_string_format.KeyCodeStringFormat,
) -> String

/// Calls `UserInputService:GetSupportedGamepadKeyCodes`.
@external(javascript, "roblox:method_array", "GetSupportedGamepadKeyCodes")
pub fn get_supported_gamepad_key_codes(
  self: Instance(UserInputService),
  gamepad_num gamepad_num: user_input_type.UserInputType,
) -> Array(Variant)

/// Calls `UserInputService:IsGamepadButtonDown`.
@external(javascript, "roblox:method", "IsGamepadButtonDown")
pub fn is_gamepad_button_down(
  self: Instance(UserInputService),
  gamepad_num gamepad_num: user_input_type.UserInputType,
  gamepad_key_code gamepad_key_code: key_code.KeyCode,
) -> Bool

/// Calls `UserInputService:IsKeyDown`.
@external(javascript, "roblox:method", "IsKeyDown")
pub fn is_key_down(
  self: Instance(UserInputService),
  key_code key_code: key_code.KeyCode,
) -> Bool

/// Calls `UserInputService:IsMouseButtonPressed`.
@external(javascript, "roblox:method", "IsMouseButtonPressed")
pub fn is_mouse_button_pressed(
  self: Instance(UserInputService),
  mouse_button mouse_button: user_input_type.UserInputType,
) -> Bool

/// Calls `UserInputService:IsNavigationGamepad`.
@external(javascript, "roblox:method", "IsNavigationGamepad")
pub fn is_navigation_gamepad(
  self: Instance(UserInputService),
  gamepad_enum gamepad_enum: user_input_type.UserInputType,
) -> Bool

/// Calls `UserInputService:RecenterUserHeadCFrame`.
@external(javascript, "roblox:method", "RecenterUserHeadCFrame")
pub fn recenter_user_head_cframe(self: Instance(UserInputService)) -> Nil

/// Calls `UserInputService:SetNavigationGamepad`.
@external(javascript, "roblox:method", "SetNavigationGamepad")
pub fn set_navigation_gamepad(
  self: Instance(UserInputService),
  gamepad_enum gamepad_enum: user_input_type.UserInputType,
  enabled enabled: Bool,
) -> Nil

/// Connects to the `UserInputService.DeviceAccelerationChanged` event.
@external(javascript, "roblox:event_connect", "DeviceAccelerationChanged")
pub fn on_device_acceleration_changed(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject)) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.DeviceAccelerationChanged` event.
@external(javascript, "roblox:event_once", "DeviceAccelerationChanged")
pub fn once_device_acceleration_changed(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject)) -> Nil,
) -> Connection

/// Yields until `UserInputService.DeviceAccelerationChanged` fires.
@external(javascript, "roblox:event_wait", "DeviceAccelerationChanged")
pub fn wait_device_acceleration_changed(
  self: Instance(UserInputService),
  yield: Yield,
) -> Instance(InputObject)

/// Connects to the `UserInputService.DeviceGravityChanged` event.
@external(javascript, "roblox:event_connect", "DeviceGravityChanged")
pub fn on_device_gravity_changed(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject)) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.DeviceGravityChanged` event.
@external(javascript, "roblox:event_once", "DeviceGravityChanged")
pub fn once_device_gravity_changed(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject)) -> Nil,
) -> Connection

/// Yields until `UserInputService.DeviceGravityChanged` fires.
@external(javascript, "roblox:event_wait", "DeviceGravityChanged")
pub fn wait_device_gravity_changed(
  self: Instance(UserInputService),
  yield: Yield,
) -> Instance(InputObject)

/// Connects to the `UserInputService.DeviceRotationChanged` event.
@external(javascript, "roblox:event_connect", "DeviceRotationChanged")
pub fn on_device_rotation_changed(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), CFrame) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.DeviceRotationChanged` event.
@external(javascript, "roblox:event_once", "DeviceRotationChanged")
pub fn once_device_rotation_changed(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), CFrame) -> Nil,
) -> Connection

/// Yields until `UserInputService.DeviceRotationChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "DeviceRotationChanged")
pub fn wait_device_rotation_changed(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Instance(InputObject), CFrame)

/// Connects to the `UserInputService.GamepadConnected` event.
@external(javascript, "roblox:event_connect", "GamepadConnected")
pub fn on_gamepad_connected(
  self: Instance(UserInputService),
  notify: fn(user_input_type.UserInputType) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.GamepadConnected` event.
@external(javascript, "roblox:event_once", "GamepadConnected")
pub fn once_gamepad_connected(
  self: Instance(UserInputService),
  notify: fn(user_input_type.UserInputType) -> Nil,
) -> Connection

/// Yields until `UserInputService.GamepadConnected` fires.
@external(javascript, "roblox:event_wait", "GamepadConnected")
pub fn wait_gamepad_connected(
  self: Instance(UserInputService),
  yield: Yield,
) -> user_input_type.UserInputType

/// Connects to the `UserInputService.GamepadDisconnected` event.
@external(javascript, "roblox:event_connect", "GamepadDisconnected")
pub fn on_gamepad_disconnected(
  self: Instance(UserInputService),
  notify: fn(user_input_type.UserInputType) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.GamepadDisconnected` event.
@external(javascript, "roblox:event_once", "GamepadDisconnected")
pub fn once_gamepad_disconnected(
  self: Instance(UserInputService),
  notify: fn(user_input_type.UserInputType) -> Nil,
) -> Connection

/// Yields until `UserInputService.GamepadDisconnected` fires.
@external(javascript, "roblox:event_wait", "GamepadDisconnected")
pub fn wait_gamepad_disconnected(
  self: Instance(UserInputService),
  yield: Yield,
) -> user_input_type.UserInputType

/// Connects to the `UserInputService.InputBegan` event.
@external(javascript, "roblox:event_connect", "InputBegan")
pub fn on_input_began(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), Bool) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.InputBegan` event.
@external(javascript, "roblox:event_once", "InputBegan")
pub fn once_input_began(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), Bool) -> Nil,
) -> Connection

/// Yields until `UserInputService.InputBegan` fires.
@external(javascript, "roblox:event_wait_tuple", "InputBegan")
pub fn wait_input_began(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Instance(InputObject), Bool)

/// Connects to the `UserInputService.InputChanged` event.
@external(javascript, "roblox:event_connect", "InputChanged")
pub fn on_input_changed(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), Bool) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.InputChanged` event.
@external(javascript, "roblox:event_once", "InputChanged")
pub fn once_input_changed(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), Bool) -> Nil,
) -> Connection

/// Yields until `UserInputService.InputChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "InputChanged")
pub fn wait_input_changed(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Instance(InputObject), Bool)

/// Connects to the `UserInputService.InputEnded` event.
@external(javascript, "roblox:event_connect", "InputEnded")
pub fn on_input_ended(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), Bool) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.InputEnded` event.
@external(javascript, "roblox:event_once", "InputEnded")
pub fn once_input_ended(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), Bool) -> Nil,
) -> Connection

/// Yields until `UserInputService.InputEnded` fires.
@external(javascript, "roblox:event_wait_tuple", "InputEnded")
pub fn wait_input_ended(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Instance(InputObject), Bool)

/// Connects to the `UserInputService.JumpRequest` event.
@external(javascript, "roblox:event_connect", "JumpRequest")
pub fn on_jump_request(
  self: Instance(UserInputService),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `UserInputService.JumpRequest` event.
@external(javascript, "roblox:event_once", "JumpRequest")
pub fn once_jump_request(
  self: Instance(UserInputService),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `UserInputService.JumpRequest` fires.
@external(javascript, "roblox:event_wait", "JumpRequest")
pub fn wait_jump_request(self: Instance(UserInputService), yield: Yield) -> Nil

/// Connects to the `UserInputService.LastInputTypeChanged` event.
@external(javascript, "roblox:event_connect", "LastInputTypeChanged")
pub fn on_last_input_type_changed(
  self: Instance(UserInputService),
  notify: fn(user_input_type.UserInputType) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.LastInputTypeChanged` event.
@external(javascript, "roblox:event_once", "LastInputTypeChanged")
pub fn once_last_input_type_changed(
  self: Instance(UserInputService),
  notify: fn(user_input_type.UserInputType) -> Nil,
) -> Connection

/// Yields until `UserInputService.LastInputTypeChanged` fires.
@external(javascript, "roblox:event_wait", "LastInputTypeChanged")
pub fn wait_last_input_type_changed(
  self: Instance(UserInputService),
  yield: Yield,
) -> user_input_type.UserInputType

/// Connects to the `UserInputService.PointerAction` event.
@external(javascript, "roblox:event_connect", "PointerAction")
pub fn on_pointer_action(
  self: Instance(UserInputService),
  notify: fn(Float, Vector2, Float, Bool) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.PointerAction` event.
@external(javascript, "roblox:event_once", "PointerAction")
pub fn once_pointer_action(
  self: Instance(UserInputService),
  notify: fn(Float, Vector2, Float, Bool) -> Nil,
) -> Connection

/// Yields until `UserInputService.PointerAction` fires.
@external(javascript, "roblox:event_wait_tuple", "PointerAction")
pub fn wait_pointer_action(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Float, Vector2, Float, Bool)

/// Connects to the `UserInputService.TextBoxFocusReleased` event.
@external(javascript, "roblox:event_connect", "TextBoxFocusReleased")
pub fn on_text_box_focus_released(
  self: Instance(UserInputService),
  notify: fn(Instance(GuiBase2d(GuiObject(TextBox)))) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.TextBoxFocusReleased` event.
@external(javascript, "roblox:event_once", "TextBoxFocusReleased")
pub fn once_text_box_focus_released(
  self: Instance(UserInputService),
  notify: fn(Instance(GuiBase2d(GuiObject(TextBox)))) -> Nil,
) -> Connection

/// Yields until `UserInputService.TextBoxFocusReleased` fires.
@external(javascript, "roblox:event_wait", "TextBoxFocusReleased")
pub fn wait_text_box_focus_released(
  self: Instance(UserInputService),
  yield: Yield,
) -> Instance(GuiBase2d(GuiObject(TextBox)))

/// Connects to the `UserInputService.TextBoxFocused` event.
@external(javascript, "roblox:event_connect", "TextBoxFocused")
pub fn on_text_box_focused(
  self: Instance(UserInputService),
  notify: fn(Instance(GuiBase2d(GuiObject(TextBox)))) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.TextBoxFocused` event.
@external(javascript, "roblox:event_once", "TextBoxFocused")
pub fn once_text_box_focused(
  self: Instance(UserInputService),
  notify: fn(Instance(GuiBase2d(GuiObject(TextBox)))) -> Nil,
) -> Connection

/// Yields until `UserInputService.TextBoxFocused` fires.
@external(javascript, "roblox:event_wait", "TextBoxFocused")
pub fn wait_text_box_focused(
  self: Instance(UserInputService),
  yield: Yield,
) -> Instance(GuiBase2d(GuiObject(TextBox)))

/// Connects to the `UserInputService.TouchDrag` event.
@external(javascript, "roblox:event_connect", "TouchDrag")
pub fn on_touch_drag(
  self: Instance(UserInputService),
  notify: fn(swipe_direction.SwipeDirection, Int, Bool) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.TouchDrag` event.
@external(javascript, "roblox:event_once", "TouchDrag")
pub fn once_touch_drag(
  self: Instance(UserInputService),
  notify: fn(swipe_direction.SwipeDirection, Int, Bool) -> Nil,
) -> Connection

/// Yields until `UserInputService.TouchDrag` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchDrag")
pub fn wait_touch_drag(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(swipe_direction.SwipeDirection, Int, Bool)

/// Connects to the `UserInputService.TouchEnded` event.
@external(javascript, "roblox:event_connect", "TouchEnded")
pub fn on_touch_ended(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), Bool) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.TouchEnded` event.
@external(javascript, "roblox:event_once", "TouchEnded")
pub fn once_touch_ended(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), Bool) -> Nil,
) -> Connection

/// Yields until `UserInputService.TouchEnded` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchEnded")
pub fn wait_touch_ended(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Instance(InputObject), Bool)

/// Connects to the `UserInputService.TouchLongPress` event.
@external(javascript, "roblox:event_connect", "TouchLongPress")
pub fn on_touch_long_press(
  self: Instance(UserInputService),
  notify: fn(Array(Variant), user_input_state.UserInputState, Bool) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.TouchLongPress` event.
@external(javascript, "roblox:event_once", "TouchLongPress")
pub fn once_touch_long_press(
  self: Instance(UserInputService),
  notify: fn(Array(Variant), user_input_state.UserInputState, Bool) -> Nil,
) -> Connection

/// Yields until `UserInputService.TouchLongPress` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchLongPress")
pub fn wait_touch_long_press(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Array(Variant), user_input_state.UserInputState, Bool)

/// Connects to the `UserInputService.TouchMoved` event.
@external(javascript, "roblox:event_connect", "TouchMoved")
pub fn on_touch_moved(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), Bool) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.TouchMoved` event.
@external(javascript, "roblox:event_once", "TouchMoved")
pub fn once_touch_moved(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), Bool) -> Nil,
) -> Connection

/// Yields until `UserInputService.TouchMoved` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchMoved")
pub fn wait_touch_moved(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Instance(InputObject), Bool)

/// Connects to the `UserInputService.TouchPan` event.
@external(javascript, "roblox:event_connect", "TouchPan")
pub fn on_touch_pan(
  self: Instance(UserInputService),
  notify: fn(
    Array(Variant),
    Vector2,
    Vector2,
    user_input_state.UserInputState,
    Bool,
  ) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.TouchPan` event.
@external(javascript, "roblox:event_once", "TouchPan")
pub fn once_touch_pan(
  self: Instance(UserInputService),
  notify: fn(
    Array(Variant),
    Vector2,
    Vector2,
    user_input_state.UserInputState,
    Bool,
  ) -> Nil,
) -> Connection

/// Yields until `UserInputService.TouchPan` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchPan")
pub fn wait_touch_pan(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Array(Variant), Vector2, Vector2, user_input_state.UserInputState, Bool)

/// Connects to the `UserInputService.TouchPinch` event.
@external(javascript, "roblox:event_connect", "TouchPinch")
pub fn on_touch_pinch(
  self: Instance(UserInputService),
  notify: fn(
    Array(Variant),
    Float,
    Float,
    user_input_state.UserInputState,
    Bool,
  ) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.TouchPinch` event.
@external(javascript, "roblox:event_once", "TouchPinch")
pub fn once_touch_pinch(
  self: Instance(UserInputService),
  notify: fn(
    Array(Variant),
    Float,
    Float,
    user_input_state.UserInputState,
    Bool,
  ) -> Nil,
) -> Connection

/// Yields until `UserInputService.TouchPinch` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchPinch")
pub fn wait_touch_pinch(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Array(Variant), Float, Float, user_input_state.UserInputState, Bool)

/// Connects to the `UserInputService.TouchRotate` event.
@external(javascript, "roblox:event_connect", "TouchRotate")
pub fn on_touch_rotate(
  self: Instance(UserInputService),
  notify: fn(
    Array(Variant),
    Float,
    Float,
    user_input_state.UserInputState,
    Bool,
  ) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.TouchRotate` event.
@external(javascript, "roblox:event_once", "TouchRotate")
pub fn once_touch_rotate(
  self: Instance(UserInputService),
  notify: fn(
    Array(Variant),
    Float,
    Float,
    user_input_state.UserInputState,
    Bool,
  ) -> Nil,
) -> Connection

/// Yields until `UserInputService.TouchRotate` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchRotate")
pub fn wait_touch_rotate(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Array(Variant), Float, Float, user_input_state.UserInputState, Bool)

/// Connects to the `UserInputService.TouchStarted` event.
@external(javascript, "roblox:event_connect", "TouchStarted")
pub fn on_touch_started(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), Bool) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.TouchStarted` event.
@external(javascript, "roblox:event_once", "TouchStarted")
pub fn once_touch_started(
  self: Instance(UserInputService),
  notify: fn(Instance(InputObject), Bool) -> Nil,
) -> Connection

/// Yields until `UserInputService.TouchStarted` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchStarted")
pub fn wait_touch_started(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Instance(InputObject), Bool)

/// Connects to the `UserInputService.TouchSwipe` event.
@external(javascript, "roblox:event_connect", "TouchSwipe")
pub fn on_touch_swipe(
  self: Instance(UserInputService),
  notify: fn(swipe_direction.SwipeDirection, Int, Bool) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.TouchSwipe` event.
@external(javascript, "roblox:event_once", "TouchSwipe")
pub fn once_touch_swipe(
  self: Instance(UserInputService),
  notify: fn(swipe_direction.SwipeDirection, Int, Bool) -> Nil,
) -> Connection

/// Yields until `UserInputService.TouchSwipe` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchSwipe")
pub fn wait_touch_swipe(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(swipe_direction.SwipeDirection, Int, Bool)

/// Connects to the `UserInputService.TouchTap` event.
@external(javascript, "roblox:event_connect", "TouchTap")
pub fn on_touch_tap(
  self: Instance(UserInputService),
  notify: fn(Array(Variant), Bool) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.TouchTap` event.
@external(javascript, "roblox:event_once", "TouchTap")
pub fn once_touch_tap(
  self: Instance(UserInputService),
  notify: fn(Array(Variant), Bool) -> Nil,
) -> Connection

/// Yields until `UserInputService.TouchTap` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchTap")
pub fn wait_touch_tap(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Array(Variant), Bool)

/// Connects to the `UserInputService.TouchTapInWorld` event.
@external(javascript, "roblox:event_connect", "TouchTapInWorld")
pub fn on_touch_tap_in_world(
  self: Instance(UserInputService),
  notify: fn(Vector2, Bool) -> Nil,
) -> Connection

/// Connects once to the `UserInputService.TouchTapInWorld` event.
@external(javascript, "roblox:event_once", "TouchTapInWorld")
pub fn once_touch_tap_in_world(
  self: Instance(UserInputService),
  notify: fn(Vector2, Bool) -> Nil,
) -> Connection

/// Yields until `UserInputService.TouchTapInWorld` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchTapInWorld")
pub fn wait_touch_tap_in_world(
  self: Instance(UserInputService),
  yield: Yield,
) -> #(Vector2, Bool)

/// Connects to the `UserInputService.WindowFocusReleased` event.
@external(javascript, "roblox:event_connect", "WindowFocusReleased")
pub fn on_window_focus_released(
  self: Instance(UserInputService),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `UserInputService.WindowFocusReleased` event.
@external(javascript, "roblox:event_once", "WindowFocusReleased")
pub fn once_window_focus_released(
  self: Instance(UserInputService),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `UserInputService.WindowFocusReleased` fires.
@external(javascript, "roblox:event_wait", "WindowFocusReleased")
pub fn wait_window_focus_released(
  self: Instance(UserInputService),
  yield: Yield,
) -> Nil

/// Connects to the `UserInputService.WindowFocused` event.
@external(javascript, "roblox:event_connect", "WindowFocused")
pub fn on_window_focused(
  self: Instance(UserInputService),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `UserInputService.WindowFocused` event.
@external(javascript, "roblox:event_once", "WindowFocused")
pub fn once_window_focused(
  self: Instance(UserInputService),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `UserInputService.WindowFocused` fires.
@external(javascript, "roblox:event_wait", "WindowFocused")
pub fn wait_window_focused(
  self: Instance(UserInputService),
  yield: Yield,
) -> Nil
