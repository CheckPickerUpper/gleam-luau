import roblox/types.{
  type ClassToken, type ClickDetector, type Connection, type Content,
  type ContentId, type Exact, type Instance, type Player, type Unknown,
  type Yield,
}

/// Class token for narrowing values to `ClickDetector`.
pub fn class() -> ClassToken(Instance(ClickDetector(Unknown))) {
  types.class_token("ClickDetector")
}

/// Creates a new `ClickDetector` instance.
@external(javascript, "roblox:new", "ClickDetector")
pub fn new() -> Instance(ClickDetector(Exact))

/// Reads the `CursorIcon` property of `ClickDetector`.
@external(javascript, "roblox:get", "CursorIcon")
pub fn cursor_icon(self: Instance(ClickDetector(sub))) -> ContentId

/// Sets the `CursorIcon` property of `ClickDetector`.
@external(javascript, "roblox:set", "CursorIcon")
pub fn set_cursor_icon(
  self: Instance(ClickDetector(sub)),
  value value: ContentId,
) -> Nil

/// Reads the `CursorIconContent` property of `ClickDetector`.
@external(javascript, "roblox:get", "CursorIconContent")
pub fn cursor_icon_content(self: Instance(ClickDetector(sub))) -> Content

/// Sets the `CursorIconContent` property of `ClickDetector`.
@external(javascript, "roblox:set", "CursorIconContent")
pub fn set_cursor_icon_content(
  self: Instance(ClickDetector(sub)),
  value value: Content,
) -> Nil

/// Reads the `MaxActivationDistance` property of `ClickDetector`.
@external(javascript, "roblox:get", "MaxActivationDistance")
pub fn max_activation_distance(self: Instance(ClickDetector(sub))) -> Float

/// Sets the `MaxActivationDistance` property of `ClickDetector`.
@external(javascript, "roblox:set", "MaxActivationDistance")
pub fn set_max_activation_distance(
  self: Instance(ClickDetector(sub)),
  value value: Float,
) -> Nil

/// Connects to the `ClickDetector.MouseClick` event.
@external(javascript, "roblox:event_connect", "MouseClick")
pub fn on_mouse_click(
  self: Instance(ClickDetector(sub)),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `ClickDetector.MouseClick` event.
@external(javascript, "roblox:event_once", "MouseClick")
pub fn once_mouse_click(
  self: Instance(ClickDetector(sub)),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `ClickDetector.MouseClick` fires.
@external(javascript, "roblox:event_wait", "MouseClick")
pub fn wait_mouse_click(
  self: Instance(ClickDetector(sub)),
  yield: Yield,
) -> Instance(Player)

/// Connects to the `ClickDetector.MouseHoverEnter` event.
@external(javascript, "roblox:event_connect", "MouseHoverEnter")
pub fn on_mouse_hover_enter(
  self: Instance(ClickDetector(sub)),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `ClickDetector.MouseHoverEnter` event.
@external(javascript, "roblox:event_once", "MouseHoverEnter")
pub fn once_mouse_hover_enter(
  self: Instance(ClickDetector(sub)),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `ClickDetector.MouseHoverEnter` fires.
@external(javascript, "roblox:event_wait", "MouseHoverEnter")
pub fn wait_mouse_hover_enter(
  self: Instance(ClickDetector(sub)),
  yield: Yield,
) -> Instance(Player)

/// Connects to the `ClickDetector.MouseHoverLeave` event.
@external(javascript, "roblox:event_connect", "MouseHoverLeave")
pub fn on_mouse_hover_leave(
  self: Instance(ClickDetector(sub)),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `ClickDetector.MouseHoverLeave` event.
@external(javascript, "roblox:event_once", "MouseHoverLeave")
pub fn once_mouse_hover_leave(
  self: Instance(ClickDetector(sub)),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `ClickDetector.MouseHoverLeave` fires.
@external(javascript, "roblox:event_wait", "MouseHoverLeave")
pub fn wait_mouse_hover_leave(
  self: Instance(ClickDetector(sub)),
  yield: Yield,
) -> Instance(Player)

/// Connects to the `ClickDetector.RightMouseClick` event.
@external(javascript, "roblox:event_connect", "RightMouseClick")
pub fn on_right_mouse_click(
  self: Instance(ClickDetector(sub)),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `ClickDetector.RightMouseClick` event.
@external(javascript, "roblox:event_once", "RightMouseClick")
pub fn once_right_mouse_click(
  self: Instance(ClickDetector(sub)),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `ClickDetector.RightMouseClick` fires.
@external(javascript, "roblox:event_wait", "RightMouseClick")
pub fn wait_right_mouse_click(
  self: Instance(ClickDetector(sub)),
  yield: Yield,
) -> Instance(Player)
