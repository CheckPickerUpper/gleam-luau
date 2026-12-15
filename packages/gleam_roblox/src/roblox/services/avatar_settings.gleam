import roblox/types.{type AvatarSettings, type ClassToken, type Instance}

/// Class token for narrowing values to `AvatarSettings`.
pub fn class() -> ClassToken(Instance(AvatarSettings)) {
  types.class_token("AvatarSettings")
}

/// Returns the `AvatarSettings` singleton service.
@external(javascript, "roblox:service", "AvatarSettings")
pub fn service() -> Instance(AvatarSettings)
