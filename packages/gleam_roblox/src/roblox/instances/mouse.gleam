import gleam/option.{type Option}
import roblox/enums/normal_id
import roblox/types.{
  type BasePart, type CFrame, type ClassToken, type Connection, type Content,
  type ContentId, type Instance, type Mouse, type PVInstance, type Ray,
  type Unknown, type Yield,
}

/// Class token for narrowing values to `Mouse`.
pub fn class() -> ClassToken(Instance(Mouse)) {
  types.class_token("Mouse")
}

/// Reads the `Hit` property of `Mouse`.
@external(javascript, "roblox:get", "Hit")
pub fn hit(self: Instance(Mouse)) -> CFrame

/// Reads the `Icon` property of `Mouse`.
@external(javascript, "roblox:get", "Icon")
pub fn icon(self: Instance(Mouse)) -> ContentId

/// Sets the `Icon` property of `Mouse`.
@external(javascript, "roblox:set", "Icon")
pub fn set_icon(self: Instance(Mouse), value value: ContentId) -> Nil

/// Reads the `IconContent` property of `Mouse`.
@external(javascript, "roblox:get", "IconContent")
pub fn icon_content(self: Instance(Mouse)) -> Content

/// Sets the `IconContent` property of `Mouse`.
@external(javascript, "roblox:set", "IconContent")
pub fn set_icon_content(self: Instance(Mouse), value value: Content) -> Nil

/// Reads the `Origin` property of `Mouse`.
@external(javascript, "roblox:get", "Origin")
pub fn origin(self: Instance(Mouse)) -> CFrame

/// Reads the `Target` property of `Mouse`.
@external(javascript, "roblox:get_option", "Target")
pub fn target(
  self: Instance(Mouse),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Reads the `TargetFilter` property of `Mouse`.
@external(javascript, "roblox:get_option", "TargetFilter")
pub fn target_filter(self: Instance(Mouse)) -> Option(Instance(Unknown))

/// Sets the `TargetFilter` property of `Mouse`.
@external(javascript, "roblox:set_option", "TargetFilter")
pub fn set_target_filter(
  self: Instance(Mouse),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `TargetSurface` property of `Mouse`.
@external(javascript, "roblox:get", "TargetSurface")
pub fn target_surface(self: Instance(Mouse)) -> normal_id.NormalId

/// Reads the `UnitRay` property of `Mouse`.
@external(javascript, "roblox:get", "UnitRay")
pub fn unit_ray(self: Instance(Mouse)) -> Ray

/// Reads the `ViewSizeX` property of `Mouse`.
@external(javascript, "roblox:get", "ViewSizeX")
pub fn view_size_x(self: Instance(Mouse)) -> Int

/// Reads the `ViewSizeY` property of `Mouse`.
@external(javascript, "roblox:get", "ViewSizeY")
pub fn view_size_y(self: Instance(Mouse)) -> Int

/// Reads the `X` property of `Mouse`.
@external(javascript, "roblox:get", "X")
pub fn x(self: Instance(Mouse)) -> Int

/// Reads the `Y` property of `Mouse`.
@external(javascript, "roblox:get", "Y")
pub fn y(self: Instance(Mouse)) -> Int

/// Connects to the `Mouse.Button1Down` event.
@external(javascript, "roblox:event_connect", "Button1Down")
pub fn on_button1_down(self: Instance(Mouse), notify: fn() -> Nil) -> Connection

/// Connects once to the `Mouse.Button1Down` event.
@external(javascript, "roblox:event_once", "Button1Down")
pub fn once_button1_down(
  self: Instance(Mouse),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `Mouse.Button1Down` fires.
@external(javascript, "roblox:event_wait", "Button1Down")
pub fn wait_button1_down(self: Instance(Mouse), yield: Yield) -> Nil

/// Connects to the `Mouse.Button1Up` event.
@external(javascript, "roblox:event_connect", "Button1Up")
pub fn on_button1_up(self: Instance(Mouse), notify: fn() -> Nil) -> Connection

/// Connects once to the `Mouse.Button1Up` event.
@external(javascript, "roblox:event_once", "Button1Up")
pub fn once_button1_up(self: Instance(Mouse), notify: fn() -> Nil) -> Connection

/// Yields until `Mouse.Button1Up` fires.
@external(javascript, "roblox:event_wait", "Button1Up")
pub fn wait_button1_up(self: Instance(Mouse), yield: Yield) -> Nil

/// Connects to the `Mouse.Button2Down` event.
@external(javascript, "roblox:event_connect", "Button2Down")
pub fn on_button2_down(self: Instance(Mouse), notify: fn() -> Nil) -> Connection

/// Connects once to the `Mouse.Button2Down` event.
@external(javascript, "roblox:event_once", "Button2Down")
pub fn once_button2_down(
  self: Instance(Mouse),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `Mouse.Button2Down` fires.
@external(javascript, "roblox:event_wait", "Button2Down")
pub fn wait_button2_down(self: Instance(Mouse), yield: Yield) -> Nil

/// Connects to the `Mouse.Button2Up` event.
@external(javascript, "roblox:event_connect", "Button2Up")
pub fn on_button2_up(self: Instance(Mouse), notify: fn() -> Nil) -> Connection

/// Connects once to the `Mouse.Button2Up` event.
@external(javascript, "roblox:event_once", "Button2Up")
pub fn once_button2_up(self: Instance(Mouse), notify: fn() -> Nil) -> Connection

/// Yields until `Mouse.Button2Up` fires.
@external(javascript, "roblox:event_wait", "Button2Up")
pub fn wait_button2_up(self: Instance(Mouse), yield: Yield) -> Nil

/// Connects to the `Mouse.Idle` event.
@external(javascript, "roblox:event_connect", "Idle")
pub fn on_idle(self: Instance(Mouse), notify: fn() -> Nil) -> Connection

/// Connects once to the `Mouse.Idle` event.
@external(javascript, "roblox:event_once", "Idle")
pub fn once_idle(self: Instance(Mouse), notify: fn() -> Nil) -> Connection

/// Yields until `Mouse.Idle` fires.
@external(javascript, "roblox:event_wait", "Idle")
pub fn wait_idle(self: Instance(Mouse), yield: Yield) -> Nil

/// Connects to the `Mouse.Move` event.
@external(javascript, "roblox:event_connect", "Move")
pub fn on_move(self: Instance(Mouse), notify: fn() -> Nil) -> Connection

/// Connects once to the `Mouse.Move` event.
@external(javascript, "roblox:event_once", "Move")
pub fn once_move(self: Instance(Mouse), notify: fn() -> Nil) -> Connection

/// Yields until `Mouse.Move` fires.
@external(javascript, "roblox:event_wait", "Move")
pub fn wait_move(self: Instance(Mouse), yield: Yield) -> Nil

/// Connects to the `Mouse.WheelBackward` event.
@external(javascript, "roblox:event_connect", "WheelBackward")
pub fn on_wheel_backward(
  self: Instance(Mouse),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `Mouse.WheelBackward` event.
@external(javascript, "roblox:event_once", "WheelBackward")
pub fn once_wheel_backward(
  self: Instance(Mouse),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `Mouse.WheelBackward` fires.
@external(javascript, "roblox:event_wait", "WheelBackward")
pub fn wait_wheel_backward(self: Instance(Mouse), yield: Yield) -> Nil

/// Connects to the `Mouse.WheelForward` event.
@external(javascript, "roblox:event_connect", "WheelForward")
pub fn on_wheel_forward(
  self: Instance(Mouse),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `Mouse.WheelForward` event.
@external(javascript, "roblox:event_once", "WheelForward")
pub fn once_wheel_forward(
  self: Instance(Mouse),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `Mouse.WheelForward` fires.
@external(javascript, "roblox:event_wait", "WheelForward")
pub fn wait_wheel_forward(self: Instance(Mouse), yield: Yield) -> Nil
