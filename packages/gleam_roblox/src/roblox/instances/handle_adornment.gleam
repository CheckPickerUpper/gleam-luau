import roblox/enums/adorn_culling_mode
import roblox/types.{
  type CFrame, type ClassToken, type Connection, type GuiBase3d,
  type HandleAdornment, type Instance, type PVAdornment, type Unknown,
  type Vector3, type Yield,
}

/// Class token for narrowing values to `HandleAdornment`.
pub fn class() -> ClassToken(
  Instance(GuiBase3d(PVAdornment(HandleAdornment(Unknown)))),
) {
  types.class_token("HandleAdornment")
}

/// Reads the `AdornCullingMode` property of `HandleAdornment`.
@external(javascript, "roblox:get", "AdornCullingMode")
pub fn adorn_culling_mode(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
) -> adorn_culling_mode.AdornCullingMode

/// Sets the `AdornCullingMode` property of `HandleAdornment`.
@external(javascript, "roblox:set", "AdornCullingMode")
pub fn set_adorn_culling_mode(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  value value: adorn_culling_mode.AdornCullingMode,
) -> Nil

/// Reads the `AlwaysOnTop` property of `HandleAdornment`.
@external(javascript, "roblox:get", "AlwaysOnTop")
pub fn always_on_top(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
) -> Bool

/// Sets the `AlwaysOnTop` property of `HandleAdornment`.
@external(javascript, "roblox:set", "AlwaysOnTop")
pub fn set_always_on_top(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  value value: Bool,
) -> Nil

/// Reads the `CFrame` property of `HandleAdornment`.
@external(javascript, "roblox:get", "CFrame")
pub fn cframe(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
) -> CFrame

/// Sets the `CFrame` property of `HandleAdornment`.
@external(javascript, "roblox:set", "CFrame")
pub fn set_cframe(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  value value: CFrame,
) -> Nil

/// Reads the `SizeRelativeOffset` property of `HandleAdornment`.
@external(javascript, "roblox:get", "SizeRelativeOffset")
pub fn size_relative_offset(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
) -> Vector3

/// Sets the `SizeRelativeOffset` property of `HandleAdornment`.
@external(javascript, "roblox:set", "SizeRelativeOffset")
pub fn set_size_relative_offset(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  value value: Vector3,
) -> Nil

/// Reads the `ZIndex` property of `HandleAdornment`.
@external(javascript, "roblox:get", "ZIndex")
pub fn z_index(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
) -> Int

/// Sets the `ZIndex` property of `HandleAdornment`.
@external(javascript, "roblox:set", "ZIndex")
pub fn set_z_index(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  value value: Int,
) -> Nil

/// Connects to the `HandleAdornment.MouseButton1Down` event.
@external(javascript, "roblox:event_connect", "MouseButton1Down")
pub fn on_mouse_button1_down(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `HandleAdornment.MouseButton1Down` event.
@external(javascript, "roblox:event_once", "MouseButton1Down")
pub fn once_mouse_button1_down(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `HandleAdornment.MouseButton1Down` fires.
@external(javascript, "roblox:event_wait", "MouseButton1Down")
pub fn wait_mouse_button1_down(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  yield: Yield,
) -> Nil

/// Connects to the `HandleAdornment.MouseButton1Up` event.
@external(javascript, "roblox:event_connect", "MouseButton1Up")
pub fn on_mouse_button1_up(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `HandleAdornment.MouseButton1Up` event.
@external(javascript, "roblox:event_once", "MouseButton1Up")
pub fn once_mouse_button1_up(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `HandleAdornment.MouseButton1Up` fires.
@external(javascript, "roblox:event_wait", "MouseButton1Up")
pub fn wait_mouse_button1_up(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  yield: Yield,
) -> Nil

/// Connects to the `HandleAdornment.MouseEnter` event.
@external(javascript, "roblox:event_connect", "MouseEnter")
pub fn on_mouse_enter(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `HandleAdornment.MouseEnter` event.
@external(javascript, "roblox:event_once", "MouseEnter")
pub fn once_mouse_enter(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `HandleAdornment.MouseEnter` fires.
@external(javascript, "roblox:event_wait", "MouseEnter")
pub fn wait_mouse_enter(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  yield: Yield,
) -> Nil

/// Connects to the `HandleAdornment.MouseLeave` event.
@external(javascript, "roblox:event_connect", "MouseLeave")
pub fn on_mouse_leave(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `HandleAdornment.MouseLeave` event.
@external(javascript, "roblox:event_once", "MouseLeave")
pub fn once_mouse_leave(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `HandleAdornment.MouseLeave` fires.
@external(javascript, "roblox:event_wait", "MouseLeave")
pub fn wait_mouse_leave(
  self: Instance(GuiBase3d(PVAdornment(HandleAdornment(sub)))),
  yield: Yield,
) -> Nil
