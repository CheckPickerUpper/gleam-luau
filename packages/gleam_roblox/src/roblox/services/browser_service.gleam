import roblox/types.{type BrowserService, type ClassToken, type Instance}

/// Class token for narrowing values to `BrowserService`.
pub fn class() -> ClassToken(Instance(BrowserService)) {
  types.class_token("BrowserService")
}

/// Returns the `BrowserService` singleton service.
@external(javascript, "roblox:service", "BrowserService")
pub fn service() -> Instance(BrowserService)
