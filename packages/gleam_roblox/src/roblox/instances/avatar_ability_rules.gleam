import roblox/types.{type AvatarAbilityRules, type ClassToken, type Instance}

/// Class token for narrowing values to `AvatarAbilityRules`.
pub fn class() -> ClassToken(Instance(AvatarAbilityRules)) {
  types.class_token("AvatarAbilityRules")
}

/// Creates a new `AvatarAbilityRules` instance.
@external(javascript, "roblox:new", "AvatarAbilityRules")
pub fn new() -> Instance(AvatarAbilityRules)
