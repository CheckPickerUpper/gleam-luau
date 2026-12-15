import roblox/types.{
  type ClassToken, type Instance, type ScriptRegistrationService,
}

/// Class token for narrowing values to `ScriptRegistrationService`.
pub fn class() -> ClassToken(Instance(ScriptRegistrationService)) {
  types.class_token("ScriptRegistrationService")
}

/// Returns the `ScriptRegistrationService` singleton service.
@external(javascript, "roblox:service", "ScriptRegistrationService")
pub fn service() -> Instance(ScriptRegistrationService)
