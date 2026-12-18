import gleam/option.{type Option}
import roblox/enums/experience_rating_result
import roblox/enums/rsvp_status
import roblox/enums/self_view_position
import roblox/types.{
  type Array, type ClassToken, type Connection, type Instance, type Player,
  type SocialService, type Unknown, type User, type Variant, type Yield,
}

/// Class token for narrowing values to `SocialService`.
pub fn class() -> ClassToken(Instance(SocialService)) {
  types.class_token("SocialService")
}

/// Returns the `SocialService` singleton service.
@external(javascript, "roblox:service", "SocialService")
pub fn service() -> Instance(SocialService)

/// Calls `SocialService:GetPlayersByPartyId`.
@external(javascript, "roblox:method_array", "GetPlayersByPartyId")
pub fn get_players_by_party_id(
  self: Instance(SocialService),
  party_id party_id: String,
) -> Array(Instance(Unknown))

/// Calls `SocialService:HideSelfView`.
@external(javascript, "roblox:method", "HideSelfView")
pub fn hide_self_view(self: Instance(SocialService)) -> Nil

/// Calls `SocialService:PromptGameInvite`.
@external(javascript, "roblox:method", "PromptGameInvite")
pub fn prompt_game_invite(
  self: Instance(SocialService),
  player player: Instance(sub_1),
  experience_invite_options experience_invite_options: Instance(sub_2),
) -> Nil

/// Calls `SocialService:ShowSelfView`.
@external(javascript, "roblox:method", "ShowSelfView")
pub fn show_self_view(
  self: Instance(SocialService),
  self_view_position self_view_position: self_view_position.SelfViewPosition,
) -> Nil

/// Calls `SocialService:CanSendGameInviteAsync`.
@external(javascript, "roblox:yield_method", "CanSendGameInviteAsync")
pub fn can_send_game_invite_async(
  self: Instance(SocialService),
  player player: Instance(sub_1),
  recipient_id recipient_id: User,
  yield yield: Yield,
) -> Bool

/// Calls `SocialService:GetEventRsvpStatusAsync`.
@external(javascript, "roblox:yield_method", "GetEventRsvpStatusAsync")
pub fn get_event_rsvp_status_async(
  self: Instance(SocialService),
  event_id event_id: String,
  yield yield: Yield,
) -> rsvp_status.RsvpStatus

/// Calls `SocialService:GetExperienceEventAsync`.
@external(javascript, "roblox:yield_method_option", "GetExperienceEventAsync")
pub fn get_experience_event_async(
  self: Instance(SocialService),
  event_id event_id: String,
  yield yield: Yield,
) -> Option(Variant)

/// Calls `SocialService:GetPartyAsync`.
@external(javascript, "roblox:yield_method_array", "GetPartyAsync")
pub fn get_party_async(
  self: Instance(SocialService),
  party_id party_id: String,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `SocialService:GetUpcomingExperienceEventsAsync`.
@external(javascript, "roblox:yield_method_array", "GetUpcomingExperienceEventsAsync")
pub fn get_upcoming_experience_events_async(
  self: Instance(SocialService),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `SocialService:PromptFeedbackSubmissionAsync`.
@external(javascript, "roblox:yield_method", "PromptFeedbackSubmissionAsync")
pub fn prompt_feedback_submission_async(
  self: Instance(SocialService),
  options options: Option(Variant),
  yield yield: Yield,
) -> Nil

/// Calls `SocialService:PromptLinkSharingAsync`.
@external(javascript, "roblox:yield_method", "PromptLinkSharingAsync")
pub fn prompt_link_sharing_async(
  self: Instance(SocialService),
  player player: Instance(Player),
  options options: Variant,
  yield yield: Yield,
) -> Variant

/// Calls `SocialService:PromptRateExperienceAsync`.
@external(javascript, "roblox:yield_method", "PromptRateExperienceAsync")
pub fn prompt_rate_experience_async(
  self: Instance(SocialService),
  yield yield: Yield,
) -> experience_rating_result.ExperienceRatingResult

/// Calls `SocialService:PromptRsvpToEventAsync`.
@external(javascript, "roblox:yield_method", "PromptRsvpToEventAsync")
pub fn prompt_rsvp_to_event_async(
  self: Instance(SocialService),
  event_id event_id: String,
  yield yield: Yield,
) -> rsvp_status.RsvpStatus

/// Connects to the `SocialService.GameInvitePromptClosed` event.
@external(javascript, "roblox:event_connect", "GameInvitePromptClosed")
pub fn on_game_invite_prompt_closed(
  self: Instance(SocialService),
  notify: fn(Instance(Unknown), Array(Variant)) -> Nil,
) -> Connection

/// Connects once to the `SocialService.GameInvitePromptClosed` event.
@external(javascript, "roblox:event_once", "GameInvitePromptClosed")
pub fn once_game_invite_prompt_closed(
  self: Instance(SocialService),
  notify: fn(Instance(Unknown), Array(Variant)) -> Nil,
) -> Connection

/// Yields until `SocialService.GameInvitePromptClosed` fires.
@external(javascript, "roblox:event_wait_tuple", "GameInvitePromptClosed")
pub fn wait_game_invite_prompt_closed(
  self: Instance(SocialService),
  yield: Yield,
) -> #(Instance(Unknown), Array(Variant))

/// Connects to the `SocialService.ShareSheetClosed` event.
@external(javascript, "roblox:event_connect", "ShareSheetClosed")
pub fn on_share_sheet_closed(
  self: Instance(SocialService),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `SocialService.ShareSheetClosed` event.
@external(javascript, "roblox:event_once", "ShareSheetClosed")
pub fn once_share_sheet_closed(
  self: Instance(SocialService),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `SocialService.ShareSheetClosed` fires.
@external(javascript, "roblox:event_wait", "ShareSheetClosed")
pub fn wait_share_sheet_closed(
  self: Instance(SocialService),
  yield: Yield,
) -> Instance(Player)
