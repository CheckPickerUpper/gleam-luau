import roblox/enums/axis
import roblox/types.{
  type ArcHandles, type Axes, type ClassToken, type Connection, type GuiBase3d,
  type Instance, type PartAdornment, type Yield,
}

/// Class token for narrowing values to `ArcHandles`.
pub fn class() -> ClassToken(Instance(GuiBase3d(PartAdornment(ArcHandles)))) {
  types.class_token("ArcHandles")
}

/// Creates a new `ArcHandles` instance.
@external(javascript, "roblox:new", "ArcHandles")
pub fn new() -> Instance(GuiBase3d(PartAdornment(ArcHandles)))

/// Reads the `Axes` property of `ArcHandles`.
@external(javascript, "roblox:get", "Axes")
pub fn axes(self: Instance(GuiBase3d(PartAdornment(ArcHandles)))) -> Axes

/// Sets the `Axes` property of `ArcHandles`.
@external(javascript, "roblox:set", "Axes")
pub fn set_axes(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  value value: Axes,
) -> Nil

/// Connects to the `ArcHandles.MouseButton1Down` event.
@external(javascript, "roblox:event_connect", "MouseButton1Down")
pub fn on_mouse_button1_down(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  notify: fn(axis.Axis) -> Nil,
) -> Connection

/// Connects once to the `ArcHandles.MouseButton1Down` event.
@external(javascript, "roblox:event_once", "MouseButton1Down")
pub fn once_mouse_button1_down(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  notify: fn(axis.Axis) -> Nil,
) -> Connection

/// Yields until `ArcHandles.MouseButton1Down` fires.
@external(javascript, "roblox:event_wait", "MouseButton1Down")
pub fn wait_mouse_button1_down(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  yield: Yield,
) -> axis.Axis

/// Connects to the `ArcHandles.MouseButton1Up` event.
@external(javascript, "roblox:event_connect", "MouseButton1Up")
pub fn on_mouse_button1_up(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  notify: fn(axis.Axis) -> Nil,
) -> Connection

/// Connects once to the `ArcHandles.MouseButton1Up` event.
@external(javascript, "roblox:event_once", "MouseButton1Up")
pub fn once_mouse_button1_up(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  notify: fn(axis.Axis) -> Nil,
) -> Connection

/// Yields until `ArcHandles.MouseButton1Up` fires.
@external(javascript, "roblox:event_wait", "MouseButton1Up")
pub fn wait_mouse_button1_up(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  yield: Yield,
) -> axis.Axis

/// Connects to the `ArcHandles.MouseDrag` event.
@external(javascript, "roblox:event_connect", "MouseDrag")
pub fn on_mouse_drag(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  notify: fn(axis.Axis, Float, Float) -> Nil,
) -> Connection

/// Connects once to the `ArcHandles.MouseDrag` event.
@external(javascript, "roblox:event_once", "MouseDrag")
pub fn once_mouse_drag(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  notify: fn(axis.Axis, Float, Float) -> Nil,
) -> Connection

/// Yields until `ArcHandles.MouseDrag` fires.
@external(javascript, "roblox:event_wait_tuple", "MouseDrag")
pub fn wait_mouse_drag(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  yield: Yield,
) -> #(axis.Axis, Float, Float)

/// Connects to the `ArcHandles.MouseEnter` event.
@external(javascript, "roblox:event_connect", "MouseEnter")
pub fn on_mouse_enter(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  notify: fn(axis.Axis) -> Nil,
) -> Connection

/// Connects once to the `ArcHandles.MouseEnter` event.
@external(javascript, "roblox:event_once", "MouseEnter")
pub fn once_mouse_enter(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  notify: fn(axis.Axis) -> Nil,
) -> Connection

/// Yields until `ArcHandles.MouseEnter` fires.
@external(javascript, "roblox:event_wait", "MouseEnter")
pub fn wait_mouse_enter(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  yield: Yield,
) -> axis.Axis

/// Connects to the `ArcHandles.MouseLeave` event.
@external(javascript, "roblox:event_connect", "MouseLeave")
pub fn on_mouse_leave(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  notify: fn(axis.Axis) -> Nil,
) -> Connection

/// Connects once to the `ArcHandles.MouseLeave` event.
@external(javascript, "roblox:event_once", "MouseLeave")
pub fn once_mouse_leave(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  notify: fn(axis.Axis) -> Nil,
) -> Connection

/// Yields until `ArcHandles.MouseLeave` fires.
@external(javascript, "roblox:event_wait", "MouseLeave")
pub fn wait_mouse_leave(
  self: Instance(GuiBase3d(PartAdornment(ArcHandles))),
  yield: Yield,
) -> axis.Axis
