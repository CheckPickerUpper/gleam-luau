import roblox/types.{type AvatarRules, type ClassToken, type Instance}

/// Class token for narrowing values to `AvatarRules`.
pub fn class() -> ClassToken(Instance(AvatarRules)) {
  types.class_token("AvatarRules")
}

/// Creates a new `AvatarRules` instance.
@external(javascript, "roblox:new", "AvatarRules")
pub fn new() -> Instance(AvatarRules)
