import gleam/option.{type Option}
import roblox/enums/easing_direction
import roblox/enums/easing_style
import roblox/types.{
  type ClassToken, type Connection, type GuiBase2d, type GuiObject,
  type Instance, type UDim, type UIGridStyleLayout, type UIPageLayout,
  type Unknown, type Yield,
}

/// Class token for narrowing values to `UIPageLayout`.
pub fn class() -> ClassToken(Instance(UIGridStyleLayout(UIPageLayout))) {
  types.class_token("UIPageLayout")
}

/// Creates a new `UIPageLayout` instance.
@external(javascript, "roblox:new", "UIPageLayout")
pub fn new() -> Instance(UIGridStyleLayout(UIPageLayout))

/// Reads the `Animated` property of `UIPageLayout`.
@external(javascript, "roblox:get", "Animated")
pub fn animated(self: Instance(UIGridStyleLayout(UIPageLayout))) -> Bool

/// Sets the `Animated` property of `UIPageLayout`.
@external(javascript, "roblox:set", "Animated")
pub fn set_animated(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  value value: Bool,
) -> Nil

/// Reads the `Circular` property of `UIPageLayout`.
@external(javascript, "roblox:get", "Circular")
pub fn circular(self: Instance(UIGridStyleLayout(UIPageLayout))) -> Bool

/// Sets the `Circular` property of `UIPageLayout`.
@external(javascript, "roblox:set", "Circular")
pub fn set_circular(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  value value: Bool,
) -> Nil

/// Reads the `CurrentPage` property of `UIPageLayout`.
@external(javascript, "roblox:get_option", "CurrentPage")
pub fn current_page(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
) -> Option(Instance(GuiBase2d(GuiObject(Unknown))))

/// Reads the `EasingDirection` property of `UIPageLayout`.
@external(javascript, "roblox:get", "EasingDirection")
pub fn easing_direction(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
) -> easing_direction.EasingDirection

/// Sets the `EasingDirection` property of `UIPageLayout`.
@external(javascript, "roblox:set", "EasingDirection")
pub fn set_easing_direction(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  value value: easing_direction.EasingDirection,
) -> Nil

/// Reads the `EasingStyle` property of `UIPageLayout`.
@external(javascript, "roblox:get", "EasingStyle")
pub fn easing_style(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
) -> easing_style.EasingStyle

/// Sets the `EasingStyle` property of `UIPageLayout`.
@external(javascript, "roblox:set", "EasingStyle")
pub fn set_easing_style(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  value value: easing_style.EasingStyle,
) -> Nil

/// Reads the `GamepadInputEnabled` property of `UIPageLayout`.
@external(javascript, "roblox:get", "GamepadInputEnabled")
pub fn gamepad_input_enabled(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
) -> Bool

/// Sets the `GamepadInputEnabled` property of `UIPageLayout`.
@external(javascript, "roblox:set", "GamepadInputEnabled")
pub fn set_gamepad_input_enabled(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  value value: Bool,
) -> Nil

/// Reads the `Padding` property of `UIPageLayout`.
@external(javascript, "roblox:get", "Padding")
pub fn padding(self: Instance(UIGridStyleLayout(UIPageLayout))) -> UDim

/// Sets the `Padding` property of `UIPageLayout`.
@external(javascript, "roblox:set", "Padding")
pub fn set_padding(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  value value: UDim,
) -> Nil

/// Reads the `ScrollWheelInputEnabled` property of `UIPageLayout`.
@external(javascript, "roblox:get", "ScrollWheelInputEnabled")
pub fn scroll_wheel_input_enabled(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
) -> Bool

/// Sets the `ScrollWheelInputEnabled` property of `UIPageLayout`.
@external(javascript, "roblox:set", "ScrollWheelInputEnabled")
pub fn set_scroll_wheel_input_enabled(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  value value: Bool,
) -> Nil

/// Reads the `TouchInputEnabled` property of `UIPageLayout`.
@external(javascript, "roblox:get", "TouchInputEnabled")
pub fn touch_input_enabled(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
) -> Bool

/// Sets the `TouchInputEnabled` property of `UIPageLayout`.
@external(javascript, "roblox:set", "TouchInputEnabled")
pub fn set_touch_input_enabled(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  value value: Bool,
) -> Nil

/// Reads the `TweenTime` property of `UIPageLayout`.
@external(javascript, "roblox:get", "TweenTime")
pub fn tween_time(self: Instance(UIGridStyleLayout(UIPageLayout))) -> Float

/// Sets the `TweenTime` property of `UIPageLayout`.
@external(javascript, "roblox:set", "TweenTime")
pub fn set_tween_time(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  value value: Float,
) -> Nil

/// Calls `UIPageLayout:JumpTo`.
@external(javascript, "roblox:method", "JumpTo")
pub fn jump_to(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  page page: Instance(sub_1),
) -> Nil

/// Calls `UIPageLayout:JumpToIndex`.
@external(javascript, "roblox:method", "JumpToIndex")
pub fn jump_to_index(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  index index: Int,
) -> Nil

/// Calls `UIPageLayout:Next`.
@external(javascript, "roblox:method", "Next")
pub fn next(self: Instance(UIGridStyleLayout(UIPageLayout))) -> Nil

/// Calls `UIPageLayout:Previous`.
@external(javascript, "roblox:method", "Previous")
pub fn previous(self: Instance(UIGridStyleLayout(UIPageLayout))) -> Nil

/// Connects to the `UIPageLayout.PageEnter` event.
@external(javascript, "roblox:event_connect", "PageEnter")
pub fn on_page_enter(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `UIPageLayout.PageEnter` event.
@external(javascript, "roblox:event_once", "PageEnter")
pub fn once_page_enter(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `UIPageLayout.PageEnter` fires.
@external(javascript, "roblox:event_wait", "PageEnter")
pub fn wait_page_enter(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  yield: Yield,
) -> Instance(Unknown)

/// Connects to the `UIPageLayout.PageLeave` event.
@external(javascript, "roblox:event_connect", "PageLeave")
pub fn on_page_leave(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `UIPageLayout.PageLeave` event.
@external(javascript, "roblox:event_once", "PageLeave")
pub fn once_page_leave(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `UIPageLayout.PageLeave` fires.
@external(javascript, "roblox:event_wait", "PageLeave")
pub fn wait_page_leave(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  yield: Yield,
) -> Instance(Unknown)

/// Connects to the `UIPageLayout.Stopped` event.
@external(javascript, "roblox:event_connect", "Stopped")
pub fn on_stopped(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `UIPageLayout.Stopped` event.
@external(javascript, "roblox:event_once", "Stopped")
pub fn once_stopped(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `UIPageLayout.Stopped` fires.
@external(javascript, "roblox:event_wait", "Stopped")
pub fn wait_stopped(
  self: Instance(UIGridStyleLayout(UIPageLayout)),
  yield: Yield,
) -> Instance(Unknown)
