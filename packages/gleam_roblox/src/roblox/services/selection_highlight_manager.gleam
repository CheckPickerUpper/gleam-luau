import roblox/types.{
  type ClassToken, type Instance, type SelectionHighlightManager,
}

/// Class token for narrowing values to `SelectionHighlightManager`.
pub fn class() -> ClassToken(Instance(SelectionHighlightManager)) {
  types.class_token("SelectionHighlightManager")
}

/// Returns the `SelectionHighlightManager` singleton service.
@external(javascript, "roblox:service", "SelectionHighlightManager")
pub fn service() -> Instance(SelectionHighlightManager)
