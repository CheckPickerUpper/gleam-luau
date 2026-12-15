import roblox/types.{
  type ClassToken, type Instance, type PostEffect, type Unknown,
}

/// Class token for narrowing values to `PostEffect`.
pub fn class() -> ClassToken(Instance(PostEffect(Unknown))) {
  types.class_token("PostEffect")
}

/// Reads the `Enabled` property of `PostEffect`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(PostEffect(sub))) -> Bool

/// Sets the `Enabled` property of `PostEffect`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(PostEffect(sub)), value value: Bool) -> Nil
