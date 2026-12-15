import roblox/types.{
  type ClassToken, type Connection, type Instance, type Selection, type Yield,
}

/// Class token for narrowing values to `Selection`.
pub fn class() -> ClassToken(Instance(Selection)) {
  types.class_token("Selection")
}

/// Returns the `Selection` singleton service.
@external(javascript, "roblox:service", "Selection")
pub fn service() -> Instance(Selection)

/// Reads the `SelectionThickness` property of `Selection`.
@external(javascript, "roblox:get", "SelectionThickness")
pub fn selection_thickness(self: Instance(Selection)) -> Float

/// Connects to the `Selection.SelectionChanged` event.
@external(javascript, "roblox:event_connect", "SelectionChanged")
pub fn on_selection_changed(
  self: Instance(Selection),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `Selection.SelectionChanged` event.
@external(javascript, "roblox:event_once", "SelectionChanged")
pub fn once_selection_changed(
  self: Instance(Selection),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `Selection.SelectionChanged` fires.
@external(javascript, "roblox:event_wait", "SelectionChanged")
pub fn wait_selection_changed(self: Instance(Selection), yield: Yield) -> Nil
