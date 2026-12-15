import roblox/types.{
  type ClassToken, type Connection, type ExperienceNotificationService,
  type Instance, type Yield,
}

/// Class token for narrowing values to `ExperienceNotificationService`.
pub fn class() -> ClassToken(Instance(ExperienceNotificationService)) {
  types.class_token("ExperienceNotificationService")
}

/// Returns the `ExperienceNotificationService` singleton service.
@external(javascript, "roblox:service", "ExperienceNotificationService")
pub fn service() -> Instance(ExperienceNotificationService)

/// Calls `ExperienceNotificationService:PromptOptIn`.
@external(javascript, "roblox:method", "PromptOptIn")
pub fn prompt_opt_in(self: Instance(ExperienceNotificationService)) -> Nil

/// Calls `ExperienceNotificationService:CanPromptOptInAsync`.
@external(javascript, "roblox:yield_method", "CanPromptOptInAsync")
pub fn can_prompt_opt_in_async(
  self: Instance(ExperienceNotificationService),
  yield yield: Yield,
) -> Bool

/// Connects to the `ExperienceNotificationService.OptInPromptClosed` event.
@external(javascript, "roblox:event_connect", "OptInPromptClosed")
pub fn on_opt_in_prompt_closed(
  self: Instance(ExperienceNotificationService),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `ExperienceNotificationService.OptInPromptClosed` event.
@external(javascript, "roblox:event_once", "OptInPromptClosed")
pub fn once_opt_in_prompt_closed(
  self: Instance(ExperienceNotificationService),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `ExperienceNotificationService.OptInPromptClosed` fires.
@external(javascript, "roblox:event_wait", "OptInPromptClosed")
pub fn wait_opt_in_prompt_closed(
  self: Instance(ExperienceNotificationService),
  yield: Yield,
) -> Nil
