import roblox/types.{
  type Array, type ClassToken, type Instance, type LanguageService, type Variant,
  type Yield,
}

/// Class token for narrowing values to `LanguageService`.
pub fn class() -> ClassToken(Instance(LanguageService)) {
  types.class_token("LanguageService")
}

/// Returns the `LanguageService` singleton service.
@external(javascript, "roblox:service", "LanguageService")
pub fn service() -> Instance(LanguageService)

/// Calls `LanguageService:GetCapabilitiesUsedInPackageAsync`.
@external(javascript, "roblox:yield_method", "GetCapabilitiesUsedInPackageAsync")
pub fn get_capabilities_used_in_package_async(
  self: Instance(LanguageService),
  instances instances: Array(Instance(sub_1)),
  yield yield: Yield,
) -> Variant
