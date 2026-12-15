import roblox/types.{type ClassToken, type IXPService, type Instance}

/// Class token for narrowing values to `IXPService`.
pub fn class() -> ClassToken(Instance(IXPService)) {
  types.class_token("IXPService")
}

/// Returns the `IXPService` singleton service.
@external(javascript, "roblox:service", "IXPService")
pub fn service() -> Instance(IXPService)
