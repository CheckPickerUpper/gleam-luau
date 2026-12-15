import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type WebSocketClient, type WebSocketService,
}

/// Class token for narrowing values to `WebSocketService`.
pub fn class() -> ClassToken(Instance(WebSocketService)) {
  types.class_token("WebSocketService")
}

/// Returns the `WebSocketService` singleton service.
@external(javascript, "roblox:service", "WebSocketService")
pub fn service() -> Instance(WebSocketService)

/// Calls `WebSocketService:CreateClient`.
@external(javascript, "roblox:method_option", "CreateClient")
pub fn create_client(
  self: Instance(WebSocketService),
  uri uri: String,
) -> Option(Instance(WebSocketClient))
