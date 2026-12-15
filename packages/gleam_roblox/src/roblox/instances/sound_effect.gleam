import roblox/types.{
  type ClassToken, type Instance, type SoundEffect, type Unknown,
}

/// Class token for narrowing values to `SoundEffect`.
pub fn class() -> ClassToken(Instance(SoundEffect(Unknown))) {
  types.class_token("SoundEffect")
}

/// Reads the `Enabled` property of `SoundEffect`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(SoundEffect(sub))) -> Bool

/// Sets the `Enabled` property of `SoundEffect`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(SoundEffect(sub)), value value: Bool) -> Nil

/// Reads the `Priority` property of `SoundEffect`.
@external(javascript, "roblox:get", "Priority")
pub fn priority(self: Instance(SoundEffect(sub))) -> Int

/// Sets the `Priority` property of `SoundEffect`.
@external(javascript, "roblox:set", "Priority")
pub fn set_priority(self: Instance(SoundEffect(sub)), value value: Int) -> Nil
