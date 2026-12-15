import roblox/types.{type ClassToken, type EditableService, type Instance}

/// Class token for narrowing values to `EditableService`.
pub fn class() -> ClassToken(Instance(EditableService)) {
  types.class_token("EditableService")
}

/// Returns the `EditableService` singleton service.
@external(javascript, "roblox:service", "EditableService")
pub fn service() -> Instance(EditableService)
