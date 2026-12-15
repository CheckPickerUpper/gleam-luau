import roblox/types.{
  type ClassToken, type ILegacyStudioBridge, type Instance,
  type LegacyStudioBridge,
}

/// Class token for narrowing values to `LegacyStudioBridge`.
pub fn class() -> ClassToken(Instance(ILegacyStudioBridge(LegacyStudioBridge))) {
  types.class_token("LegacyStudioBridge")
}

/// Returns the `LegacyStudioBridge` singleton service.
@external(javascript, "roblox:service", "LegacyStudioBridge")
pub fn service() -> Instance(ILegacyStudioBridge(LegacyStudioBridge))
