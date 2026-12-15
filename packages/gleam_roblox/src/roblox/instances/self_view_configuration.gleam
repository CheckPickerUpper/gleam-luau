import roblox/types.{
  type BaseCoreGuiConfiguration, type ClassToken, type Instance,
  type SelfViewConfiguration,
}

/// Class token for narrowing values to `SelfViewConfiguration`.
pub fn class() -> ClassToken(
  Instance(BaseCoreGuiConfiguration(SelfViewConfiguration)),
) {
  types.class_token("SelfViewConfiguration")
}

/// Reads the `Open` property of `SelfViewConfiguration`.
@external(javascript, "roblox:get", "Open")
pub fn open(
  self: Instance(BaseCoreGuiConfiguration(SelfViewConfiguration)),
) -> Bool

/// Sets the `Open` property of `SelfViewConfiguration`.
@external(javascript, "roblox:set", "Open")
pub fn set_open(
  self: Instance(BaseCoreGuiConfiguration(SelfViewConfiguration)),
  value value: Bool,
) -> Nil
