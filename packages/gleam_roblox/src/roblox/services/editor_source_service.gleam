import roblox/types.{type ClassToken, type EditorSourceService, type Instance}

/// Class token for narrowing values to `EditorSourceService`.
pub fn class() -> ClassToken(Instance(EditorSourceService)) {
  types.class_token("EditorSourceService")
}

/// Returns the `EditorSourceService` singleton service.
@external(javascript, "roblox:service", "EditorSourceService")
pub fn service() -> Instance(EditorSourceService)
