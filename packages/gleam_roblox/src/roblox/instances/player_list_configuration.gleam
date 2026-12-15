import roblox/types.{
  type BaseCoreGuiConfiguration, type ClassToken, type Instance,
  type PlayerListConfiguration,
}

/// Class token for narrowing values to `PlayerListConfiguration`.
pub fn class() -> ClassToken(
  Instance(BaseCoreGuiConfiguration(PlayerListConfiguration)),
) {
  types.class_token("PlayerListConfiguration")
}

/// Reads the `Open` property of `PlayerListConfiguration`.
@external(javascript, "roblox:get", "Open")
pub fn open(
  self: Instance(BaseCoreGuiConfiguration(PlayerListConfiguration)),
) -> Bool

/// Sets the `Open` property of `PlayerListConfiguration`.
@external(javascript, "roblox:set", "Open")
pub fn set_open(
  self: Instance(BaseCoreGuiConfiguration(PlayerListConfiguration)),
  value value: Bool,
) -> Nil
