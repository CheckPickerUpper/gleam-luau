import roblox/types.{
  type BaseCoreGuiConfiguration, type CapturesViewConfiguration, type ClassToken,
  type Instance,
}

/// Class token for narrowing values to `CapturesViewConfiguration`.
pub fn class() -> ClassToken(
  Instance(BaseCoreGuiConfiguration(CapturesViewConfiguration)),
) {
  types.class_token("CapturesViewConfiguration")
}

/// Reads the `Open` property of `CapturesViewConfiguration`.
@external(javascript, "roblox:get", "Open")
pub fn open(
  self: Instance(BaseCoreGuiConfiguration(CapturesViewConfiguration)),
) -> Bool

/// Sets the `Open` property of `CapturesViewConfiguration`.
@external(javascript, "roblox:set", "Open")
pub fn set_open(
  self: Instance(BaseCoreGuiConfiguration(CapturesViewConfiguration)),
  value value: Bool,
) -> Nil
