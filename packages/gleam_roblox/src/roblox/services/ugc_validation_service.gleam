import roblox/types.{type ClassToken, type Instance, type UGCValidationService}

/// Class token for narrowing values to `UGCValidationService`.
pub fn class() -> ClassToken(Instance(UGCValidationService)) {
  types.class_token("UGCValidationService")
}

/// Returns the `UGCValidationService` singleton service.
@external(javascript, "roblox:service", "UGCValidationService")
pub fn service() -> Instance(UGCValidationService)
