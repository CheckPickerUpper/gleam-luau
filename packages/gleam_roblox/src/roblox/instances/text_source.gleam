import roblox/types.{type ClassToken, type Instance, type TextSource}

/// Class token for narrowing values to `TextSource`.
pub fn class() -> ClassToken(Instance(TextSource)) {
  types.class_token("TextSource")
}

/// Reads the `CanSend` property of `TextSource`.
@external(javascript, "roblox:get", "CanSend")
pub fn can_send(self: Instance(TextSource)) -> Bool

/// Sets the `CanSend` property of `TextSource`.
@external(javascript, "roblox:set", "CanSend")
pub fn set_can_send(self: Instance(TextSource), value value: Bool) -> Nil

/// Reads the `UserId` property of `TextSource`.
@external(javascript, "roblox:get", "UserId")
pub fn user_id(self: Instance(TextSource)) -> Int
