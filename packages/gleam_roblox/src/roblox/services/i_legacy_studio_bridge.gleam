import roblox/types.{
  type ClassToken, type Exact, type ILegacyStudioBridge, type Instance,
  type Unknown,
}

/// Class token for narrowing values to `ILegacyStudioBridge`.
pub fn class() -> ClassToken(Instance(ILegacyStudioBridge(Unknown))) {
  types.class_token("ILegacyStudioBridge")
}

/// Returns the `ILegacyStudioBridge` singleton service.
@external(javascript, "roblox:service", "ILegacyStudioBridge")
pub fn service() -> Instance(ILegacyStudioBridge(Exact))
