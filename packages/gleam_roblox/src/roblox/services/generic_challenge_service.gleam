import roblox/types.{
  type ClassToken, type GenericChallengeService, type Instance,
}

/// Class token for narrowing values to `GenericChallengeService`.
pub fn class() -> ClassToken(Instance(GenericChallengeService)) {
  types.class_token("GenericChallengeService")
}

/// Returns the `GenericChallengeService` singleton service.
@external(javascript, "roblox:service", "GenericChallengeService")
pub fn service() -> Instance(GenericChallengeService)
