import roblox/types.{
  type BaseCoreGuiConfiguration, type ClassToken, type Instance, type Unknown,
}

/// Class token for narrowing values to `BaseCoreGuiConfiguration`.
pub fn class() -> ClassToken(Instance(BaseCoreGuiConfiguration(Unknown))) {
  types.class_token("BaseCoreGuiConfiguration")
}

/// Reads the `Enabled` property of `BaseCoreGuiConfiguration`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(BaseCoreGuiConfiguration(sub))) -> Bool

/// Sets the `Enabled` property of `BaseCoreGuiConfiguration`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(BaseCoreGuiConfiguration(sub)),
  value value: Bool,
) -> Nil
