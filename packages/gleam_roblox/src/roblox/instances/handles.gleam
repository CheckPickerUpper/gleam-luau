import roblox/enums/handles_style
import roblox/enums/normal_id
import roblox/types.{
  type ClassToken, type Connection, type Faces, type GuiBase3d, type Handles,
  type Instance, type PartAdornment, type Yield,
}

/// Class token for narrowing values to `Handles`.
pub fn class() -> ClassToken(Instance(GuiBase3d(PartAdornment(Handles)))) {
  types.class_token("Handles")
}

/// Creates a new `Handles` instance.
@external(javascript, "roblox:new", "Handles")
pub fn new() -> Instance(GuiBase3d(PartAdornment(Handles)))

/// Reads the `Faces` property of `Handles`.
@external(javascript, "roblox:get", "Faces")
pub fn faces(self: Instance(GuiBase3d(PartAdornment(Handles)))) -> Faces

/// Sets the `Faces` property of `Handles`.
@external(javascript, "roblox:set", "Faces")
pub fn set_faces(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  value value: Faces,
) -> Nil

/// Reads the `Style` property of `Handles`.
@external(javascript, "roblox:get", "Style")
pub fn style(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
) -> handles_style.HandlesStyle

/// Sets the `Style` property of `Handles`.
@external(javascript, "roblox:set", "Style")
pub fn set_style(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  value value: handles_style.HandlesStyle,
) -> Nil

/// Connects to the `Handles.MouseButton1Down` event.
@external(javascript, "roblox:event_connect", "MouseButton1Down")
pub fn on_mouse_button1_down(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  notify: fn(normal_id.NormalId) -> Nil,
) -> Connection

/// Connects once to the `Handles.MouseButton1Down` event.
@external(javascript, "roblox:event_once", "MouseButton1Down")
pub fn once_mouse_button1_down(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  notify: fn(normal_id.NormalId) -> Nil,
) -> Connection

/// Yields until `Handles.MouseButton1Down` fires.
@external(javascript, "roblox:event_wait", "MouseButton1Down")
pub fn wait_mouse_button1_down(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  yield: Yield,
) -> normal_id.NormalId

/// Connects to the `Handles.MouseButton1Up` event.
@external(javascript, "roblox:event_connect", "MouseButton1Up")
pub fn on_mouse_button1_up(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  notify: fn(normal_id.NormalId) -> Nil,
) -> Connection

/// Connects once to the `Handles.MouseButton1Up` event.
@external(javascript, "roblox:event_once", "MouseButton1Up")
pub fn once_mouse_button1_up(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  notify: fn(normal_id.NormalId) -> Nil,
) -> Connection

/// Yields until `Handles.MouseButton1Up` fires.
@external(javascript, "roblox:event_wait", "MouseButton1Up")
pub fn wait_mouse_button1_up(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  yield: Yield,
) -> normal_id.NormalId

/// Connects to the `Handles.MouseDrag` event.
@external(javascript, "roblox:event_connect", "MouseDrag")
pub fn on_mouse_drag(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  notify: fn(normal_id.NormalId, Float) -> Nil,
) -> Connection

/// Connects once to the `Handles.MouseDrag` event.
@external(javascript, "roblox:event_once", "MouseDrag")
pub fn once_mouse_drag(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  notify: fn(normal_id.NormalId, Float) -> Nil,
) -> Connection

/// Yields until `Handles.MouseDrag` fires.
@external(javascript, "roblox:event_wait_tuple", "MouseDrag")
pub fn wait_mouse_drag(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  yield: Yield,
) -> #(normal_id.NormalId, Float)

/// Connects to the `Handles.MouseEnter` event.
@external(javascript, "roblox:event_connect", "MouseEnter")
pub fn on_mouse_enter(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  notify: fn(normal_id.NormalId) -> Nil,
) -> Connection

/// Connects once to the `Handles.MouseEnter` event.
@external(javascript, "roblox:event_once", "MouseEnter")
pub fn once_mouse_enter(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  notify: fn(normal_id.NormalId) -> Nil,
) -> Connection

/// Yields until `Handles.MouseEnter` fires.
@external(javascript, "roblox:event_wait", "MouseEnter")
pub fn wait_mouse_enter(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  yield: Yield,
) -> normal_id.NormalId

/// Connects to the `Handles.MouseLeave` event.
@external(javascript, "roblox:event_connect", "MouseLeave")
pub fn on_mouse_leave(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  notify: fn(normal_id.NormalId) -> Nil,
) -> Connection

/// Connects once to the `Handles.MouseLeave` event.
@external(javascript, "roblox:event_once", "MouseLeave")
pub fn once_mouse_leave(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  notify: fn(normal_id.NormalId) -> Nil,
) -> Connection

/// Yields until `Handles.MouseLeave` fires.
@external(javascript, "roblox:event_wait", "MouseLeave")
pub fn wait_mouse_leave(
  self: Instance(GuiBase3d(PartAdornment(Handles))),
  yield: Yield,
) -> normal_id.NormalId
