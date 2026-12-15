import roblox/types.{
  type ClassToken, type Connection, type Instance, type RuntimeContentService,
  type Yield,
}

/// Class token for narrowing values to `RuntimeContentService`.
pub fn class() -> ClassToken(Instance(RuntimeContentService)) {
  types.class_token("RuntimeContentService")
}

/// Returns the `RuntimeContentService` singleton service.
@external(javascript, "roblox:service", "RuntimeContentService")
pub fn service() -> Instance(RuntimeContentService)

/// Connects to the `RuntimeContentService.RuntimeContentFail` event.
@external(javascript, "roblox:event_connect", "RuntimeContentFail")
pub fn on_runtime_content_fail(
  self: Instance(RuntimeContentService),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `RuntimeContentService.RuntimeContentFail` event.
@external(javascript, "roblox:event_once", "RuntimeContentFail")
pub fn once_runtime_content_fail(
  self: Instance(RuntimeContentService),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `RuntimeContentService.RuntimeContentFail` fires.
@external(javascript, "roblox:event_wait", "RuntimeContentFail")
pub fn wait_runtime_content_fail(
  self: Instance(RuntimeContentService),
  yield: Yield,
) -> String

/// Connects to the `RuntimeContentService.RuntimeContentQuery` event.
@external(javascript, "roblox:event_connect", "RuntimeContentQuery")
pub fn on_runtime_content_query(
  self: Instance(RuntimeContentService),
  notify: fn(String, String, String) -> Nil,
) -> Connection

/// Connects once to the `RuntimeContentService.RuntimeContentQuery` event.
@external(javascript, "roblox:event_once", "RuntimeContentQuery")
pub fn once_runtime_content_query(
  self: Instance(RuntimeContentService),
  notify: fn(String, String, String) -> Nil,
) -> Connection

/// Yields until `RuntimeContentService.RuntimeContentQuery` fires.
@external(javascript, "roblox:event_wait_tuple", "RuntimeContentQuery")
pub fn wait_runtime_content_query(
  self: Instance(RuntimeContentService),
  yield: Yield,
) -> #(String, String, String)

/// Connects to the `RuntimeContentService.RuntimeContentShare` event.
@external(javascript, "roblox:event_connect", "RuntimeContentShare")
pub fn on_runtime_content_share(
  self: Instance(RuntimeContentService),
  notify: fn(String, String, String) -> Nil,
) -> Connection

/// Connects once to the `RuntimeContentService.RuntimeContentShare` event.
@external(javascript, "roblox:event_once", "RuntimeContentShare")
pub fn once_runtime_content_share(
  self: Instance(RuntimeContentService),
  notify: fn(String, String, String) -> Nil,
) -> Connection

/// Yields until `RuntimeContentService.RuntimeContentShare` fires.
@external(javascript, "roblox:event_wait_tuple", "RuntimeContentShare")
pub fn wait_runtime_content_share(
  self: Instance(RuntimeContentService),
  yield: Yield,
) -> #(String, String, String)
