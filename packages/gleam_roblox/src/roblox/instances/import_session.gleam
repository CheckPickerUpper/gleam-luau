import roblox/types.{
  type ClassToken, type Connection, type ImportSession, type Instance,
  type Variant, type Yield,
}

/// Class token for narrowing values to `ImportSession`.
pub fn class() -> ClassToken(Instance(ImportSession)) {
  types.class_token("ImportSession")
}

/// Connects to the `ImportSession.UploadComplete` event.
@external(javascript, "roblox:event_connect", "UploadComplete")
pub fn on_upload_complete(
  self: Instance(ImportSession),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Connects once to the `ImportSession.UploadComplete` event.
@external(javascript, "roblox:event_once", "UploadComplete")
pub fn once_upload_complete(
  self: Instance(ImportSession),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Yields until `ImportSession.UploadComplete` fires.
@external(javascript, "roblox:event_wait", "UploadComplete")
pub fn wait_upload_complete(
  self: Instance(ImportSession),
  yield: Yield,
) -> Variant

/// Connects to the `ImportSession.UploadProgress` event.
@external(javascript, "roblox:event_connect", "UploadProgress")
pub fn on_upload_progress(
  self: Instance(ImportSession),
  notify: fn(Float) -> Nil,
) -> Connection

/// Connects once to the `ImportSession.UploadProgress` event.
@external(javascript, "roblox:event_once", "UploadProgress")
pub fn once_upload_progress(
  self: Instance(ImportSession),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `ImportSession.UploadProgress` fires.
@external(javascript, "roblox:event_wait", "UploadProgress")
pub fn wait_upload_progress(
  self: Instance(ImportSession),
  yield: Yield,
) -> Float
