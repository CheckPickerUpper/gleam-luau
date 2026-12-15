import roblox/types.{type ClassToken, type DialogChoice, type Instance}

/// Class token for narrowing values to `DialogChoice`.
pub fn class() -> ClassToken(Instance(DialogChoice)) {
  types.class_token("DialogChoice")
}

/// Creates a new `DialogChoice` instance.
@external(javascript, "roblox:new", "DialogChoice")
pub fn new() -> Instance(DialogChoice)

/// Reads the `GoodbyeChoiceActive` property of `DialogChoice`.
@external(javascript, "roblox:get", "GoodbyeChoiceActive")
pub fn goodbye_choice_active(self: Instance(DialogChoice)) -> Bool

/// Sets the `GoodbyeChoiceActive` property of `DialogChoice`.
@external(javascript, "roblox:set", "GoodbyeChoiceActive")
pub fn set_goodbye_choice_active(
  self: Instance(DialogChoice),
  value value: Bool,
) -> Nil

/// Reads the `GoodbyeDialog` property of `DialogChoice`.
@external(javascript, "roblox:get", "GoodbyeDialog")
pub fn goodbye_dialog(self: Instance(DialogChoice)) -> String

/// Sets the `GoodbyeDialog` property of `DialogChoice`.
@external(javascript, "roblox:set", "GoodbyeDialog")
pub fn set_goodbye_dialog(
  self: Instance(DialogChoice),
  value value: String,
) -> Nil

/// Reads the `ResponseDialog` property of `DialogChoice`.
@external(javascript, "roblox:get", "ResponseDialog")
pub fn response_dialog(self: Instance(DialogChoice)) -> String

/// Sets the `ResponseDialog` property of `DialogChoice`.
@external(javascript, "roblox:set", "ResponseDialog")
pub fn set_response_dialog(
  self: Instance(DialogChoice),
  value value: String,
) -> Nil

/// Reads the `UserDialog` property of `DialogChoice`.
@external(javascript, "roblox:get", "UserDialog")
pub fn user_dialog(self: Instance(DialogChoice)) -> String

/// Sets the `UserDialog` property of `DialogChoice`.
@external(javascript, "roblox:set", "UserDialog")
pub fn set_user_dialog(self: Instance(DialogChoice), value value: String) -> Nil
