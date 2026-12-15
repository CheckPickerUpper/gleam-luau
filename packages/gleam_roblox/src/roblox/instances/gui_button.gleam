import gleam/option.{type Option}
import roblox/enums/button_style
import roblox/types.{
  type ClassToken, type Connection, type GuiBase2d, type GuiButton,
  type GuiObject, type HapticEffect, type InputObject, type Instance,
  type Unknown, type Yield,
}

/// Class token for narrowing values to `GuiButton`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(GuiButton(Unknown))))) {
  types.class_token("GuiButton")
}

/// Reads the `AutoButtonColor` property of `GuiButton`.
@external(javascript, "roblox:get", "AutoButtonColor")
pub fn auto_button_color(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
) -> Bool

/// Sets the `AutoButtonColor` property of `GuiButton`.
@external(javascript, "roblox:set", "AutoButtonColor")
pub fn set_auto_button_color(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  value value: Bool,
) -> Nil

/// Reads the `HoverHapticEffect` property of `GuiButton`.
@external(javascript, "roblox:get_option", "HoverHapticEffect")
pub fn hover_haptic_effect(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
) -> Option(Instance(HapticEffect))

/// Sets the `HoverHapticEffect` property of `GuiButton`.
@external(javascript, "roblox:set_option", "HoverHapticEffect")
pub fn set_hover_haptic_effect(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  value value: Option(Instance(HapticEffect)),
) -> Nil

/// Reads the `Modal` property of `GuiButton`.
@external(javascript, "roblox:get", "Modal")
pub fn modal(self: Instance(GuiBase2d(GuiObject(GuiButton(sub))))) -> Bool

/// Sets the `Modal` property of `GuiButton`.
@external(javascript, "roblox:set", "Modal")
pub fn set_modal(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  value value: Bool,
) -> Nil

/// Reads the `PressHapticEffect` property of `GuiButton`.
@external(javascript, "roblox:get_option", "PressHapticEffect")
pub fn press_haptic_effect(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
) -> Option(Instance(HapticEffect))

/// Sets the `PressHapticEffect` property of `GuiButton`.
@external(javascript, "roblox:set_option", "PressHapticEffect")
pub fn set_press_haptic_effect(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  value value: Option(Instance(HapticEffect)),
) -> Nil

/// Reads the `Selected` property of `GuiButton`.
@external(javascript, "roblox:get", "Selected")
pub fn selected(self: Instance(GuiBase2d(GuiObject(GuiButton(sub))))) -> Bool

/// Sets the `Selected` property of `GuiButton`.
@external(javascript, "roblox:set", "Selected")
pub fn set_selected(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  value value: Bool,
) -> Nil

/// Reads the `Style` property of `GuiButton`.
@external(javascript, "roblox:get", "Style")
pub fn style(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
) -> button_style.ButtonStyle

/// Sets the `Style` property of `GuiButton`.
@external(javascript, "roblox:set", "Style")
pub fn set_style(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  value value: button_style.ButtonStyle,
) -> Nil

/// Connects to the `GuiButton.Activated` event.
@external(javascript, "roblox:event_connect", "Activated")
pub fn on_activated(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn(Instance(InputObject), Int) -> Nil,
) -> Connection

/// Connects once to the `GuiButton.Activated` event.
@external(javascript, "roblox:event_once", "Activated")
pub fn once_activated(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn(Instance(InputObject), Int) -> Nil,
) -> Connection

/// Yields until `GuiButton.Activated` fires.
@external(javascript, "roblox:event_wait_tuple", "Activated")
pub fn wait_activated(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  yield: Yield,
) -> #(Instance(InputObject), Int)

/// Connects to the `GuiButton.MouseButton1Click` event.
@external(javascript, "roblox:event_connect", "MouseButton1Click")
pub fn on_mouse_button1_click(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `GuiButton.MouseButton1Click` event.
@external(javascript, "roblox:event_once", "MouseButton1Click")
pub fn once_mouse_button1_click(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `GuiButton.MouseButton1Click` fires.
@external(javascript, "roblox:event_wait", "MouseButton1Click")
pub fn wait_mouse_button1_click(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  yield: Yield,
) -> Nil

/// Connects to the `GuiButton.MouseButton1Down` event.
@external(javascript, "roblox:event_connect", "MouseButton1Down")
pub fn on_mouse_button1_down(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Connects once to the `GuiButton.MouseButton1Down` event.
@external(javascript, "roblox:event_once", "MouseButton1Down")
pub fn once_mouse_button1_down(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Yields until `GuiButton.MouseButton1Down` fires.
@external(javascript, "roblox:event_wait_tuple", "MouseButton1Down")
pub fn wait_mouse_button1_down(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  yield: Yield,
) -> #(Int, Int)

/// Connects to the `GuiButton.MouseButton1Up` event.
@external(javascript, "roblox:event_connect", "MouseButton1Up")
pub fn on_mouse_button1_up(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Connects once to the `GuiButton.MouseButton1Up` event.
@external(javascript, "roblox:event_once", "MouseButton1Up")
pub fn once_mouse_button1_up(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Yields until `GuiButton.MouseButton1Up` fires.
@external(javascript, "roblox:event_wait_tuple", "MouseButton1Up")
pub fn wait_mouse_button1_up(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  yield: Yield,
) -> #(Int, Int)

/// Connects to the `GuiButton.MouseButton2Click` event.
@external(javascript, "roblox:event_connect", "MouseButton2Click")
pub fn on_mouse_button2_click(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `GuiButton.MouseButton2Click` event.
@external(javascript, "roblox:event_once", "MouseButton2Click")
pub fn once_mouse_button2_click(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `GuiButton.MouseButton2Click` fires.
@external(javascript, "roblox:event_wait", "MouseButton2Click")
pub fn wait_mouse_button2_click(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  yield: Yield,
) -> Nil

/// Connects to the `GuiButton.MouseButton2Down` event.
@external(javascript, "roblox:event_connect", "MouseButton2Down")
pub fn on_mouse_button2_down(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Connects once to the `GuiButton.MouseButton2Down` event.
@external(javascript, "roblox:event_once", "MouseButton2Down")
pub fn once_mouse_button2_down(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Yields until `GuiButton.MouseButton2Down` fires.
@external(javascript, "roblox:event_wait_tuple", "MouseButton2Down")
pub fn wait_mouse_button2_down(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  yield: Yield,
) -> #(Int, Int)

/// Connects to the `GuiButton.MouseButton2Up` event.
@external(javascript, "roblox:event_connect", "MouseButton2Up")
pub fn on_mouse_button2_up(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Connects once to the `GuiButton.MouseButton2Up` event.
@external(javascript, "roblox:event_once", "MouseButton2Up")
pub fn once_mouse_button2_up(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Yields until `GuiButton.MouseButton2Up` fires.
@external(javascript, "roblox:event_wait_tuple", "MouseButton2Up")
pub fn wait_mouse_button2_up(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  yield: Yield,
) -> #(Int, Int)

/// Connects to the `GuiButton.SecondaryActivated` event.
@external(javascript, "roblox:event_connect", "SecondaryActivated")
pub fn on_secondary_activated(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn(Instance(InputObject)) -> Nil,
) -> Connection

/// Connects once to the `GuiButton.SecondaryActivated` event.
@external(javascript, "roblox:event_once", "SecondaryActivated")
pub fn once_secondary_activated(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  notify: fn(Instance(InputObject)) -> Nil,
) -> Connection

/// Yields until `GuiButton.SecondaryActivated` fires.
@external(javascript, "roblox:event_wait", "SecondaryActivated")
pub fn wait_secondary_activated(
  self: Instance(GuiBase2d(GuiObject(GuiButton(sub)))),
  yield: Yield,
) -> Instance(InputObject)
