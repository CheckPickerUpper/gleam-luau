import roblox/enums/tracker_error
import roblox/enums/tracker_prompt_event
import roblox/types.{
  type ClassToken, type Connection, type Instance, type RTAnimationTracker,
  type Yield,
}

/// Class token for narrowing values to `RTAnimationTracker`.
pub fn class() -> ClassToken(Instance(RTAnimationTracker)) {
  types.class_token("RTAnimationTracker")
}

/// Creates a new `RTAnimationTracker` instance.
@external(javascript, "roblox:new", "RTAnimationTracker")
pub fn new() -> Instance(RTAnimationTracker)

/// Connects to the `RTAnimationTracker.TrackerError` event.
@external(javascript, "roblox:event_connect", "TrackerError")
pub fn on_tracker_error(
  self: Instance(RTAnimationTracker),
  notify: fn(tracker_error.TrackerError, String) -> Nil,
) -> Connection

/// Connects once to the `RTAnimationTracker.TrackerError` event.
@external(javascript, "roblox:event_once", "TrackerError")
pub fn once_tracker_error(
  self: Instance(RTAnimationTracker),
  notify: fn(tracker_error.TrackerError, String) -> Nil,
) -> Connection

/// Yields until `RTAnimationTracker.TrackerError` fires.
@external(javascript, "roblox:event_wait_tuple", "TrackerError")
pub fn wait_tracker_error(
  self: Instance(RTAnimationTracker),
  yield: Yield,
) -> #(tracker_error.TrackerError, String)

/// Connects to the `RTAnimationTracker.TrackerPrompt` event.
@external(javascript, "roblox:event_connect", "TrackerPrompt")
pub fn on_tracker_prompt(
  self: Instance(RTAnimationTracker),
  notify: fn(tracker_prompt_event.TrackerPromptEvent) -> Nil,
) -> Connection

/// Connects once to the `RTAnimationTracker.TrackerPrompt` event.
@external(javascript, "roblox:event_once", "TrackerPrompt")
pub fn once_tracker_prompt(
  self: Instance(RTAnimationTracker),
  notify: fn(tracker_prompt_event.TrackerPromptEvent) -> Nil,
) -> Connection

/// Yields until `RTAnimationTracker.TrackerPrompt` fires.
@external(javascript, "roblox:event_wait", "TrackerPrompt")
pub fn wait_tracker_prompt(
  self: Instance(RTAnimationTracker),
  yield: Yield,
) -> tracker_prompt_event.TrackerPromptEvent
