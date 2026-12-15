import roblox/types.{type ClassToken, type Instance, type RemoteCursorService}

/// Class token for narrowing values to `RemoteCursorService`.
pub fn class() -> ClassToken(Instance(RemoteCursorService)) {
  types.class_token("RemoteCursorService")
}

/// Returns the `RemoteCursorService` singleton service.
@external(javascript, "roblox:service", "RemoteCursorService")
pub fn service() -> Instance(RemoteCursorService)
