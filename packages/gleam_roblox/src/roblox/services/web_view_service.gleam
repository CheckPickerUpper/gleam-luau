import roblox/types.{type ClassToken, type Instance, type WebViewService}

/// Class token for narrowing values to `WebViewService`.
pub fn class() -> ClassToken(Instance(WebViewService)) {
  types.class_token("WebViewService")
}

/// Returns the `WebViewService` singleton service.
@external(javascript, "roblox:service", "WebViewService")
pub fn service() -> Instance(WebViewService)
