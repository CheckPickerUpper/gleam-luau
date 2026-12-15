import roblox/types.{
  type ClassToken, type ExperienceInviteOptions, type Instance,
}

/// Class token for narrowing values to `ExperienceInviteOptions`.
pub fn class() -> ClassToken(Instance(ExperienceInviteOptions)) {
  types.class_token("ExperienceInviteOptions")
}

/// Creates a new `ExperienceInviteOptions` instance.
@external(javascript, "roblox:new", "ExperienceInviteOptions")
pub fn new() -> Instance(ExperienceInviteOptions)

/// Reads the `InviteMessageId` property of `ExperienceInviteOptions`.
@external(javascript, "roblox:get", "InviteMessageId")
pub fn invite_message_id(self: Instance(ExperienceInviteOptions)) -> String

/// Sets the `InviteMessageId` property of `ExperienceInviteOptions`.
@external(javascript, "roblox:set", "InviteMessageId")
pub fn set_invite_message_id(
  self: Instance(ExperienceInviteOptions),
  value value: String,
) -> Nil

/// Reads the `InviteUser` property of `ExperienceInviteOptions`.
@external(javascript, "roblox:get", "InviteUser")
pub fn invite_user(self: Instance(ExperienceInviteOptions)) -> Int

/// Sets the `InviteUser` property of `ExperienceInviteOptions`.
@external(javascript, "roblox:set", "InviteUser")
pub fn set_invite_user(
  self: Instance(ExperienceInviteOptions),
  value value: Int,
) -> Nil

/// Reads the `LaunchData` property of `ExperienceInviteOptions`.
@external(javascript, "roblox:get", "LaunchData")
pub fn launch_data(self: Instance(ExperienceInviteOptions)) -> String

/// Sets the `LaunchData` property of `ExperienceInviteOptions`.
@external(javascript, "roblox:set", "LaunchData")
pub fn set_launch_data(
  self: Instance(ExperienceInviteOptions),
  value value: String,
) -> Nil

/// Reads the `PromptMessage` property of `ExperienceInviteOptions`.
@external(javascript, "roblox:get", "PromptMessage")
pub fn prompt_message(self: Instance(ExperienceInviteOptions)) -> String

/// Sets the `PromptMessage` property of `ExperienceInviteOptions`.
@external(javascript, "roblox:set", "PromptMessage")
pub fn set_prompt_message(
  self: Instance(ExperienceInviteOptions),
  value value: String,
) -> Nil
