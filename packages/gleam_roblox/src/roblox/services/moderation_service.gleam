import roblox/types.{
  type ClassToken, type Connection, type Content, type Instance,
  type LuauFunction, type ModerationService, type Variant, type Yield,
}

/// Class token for narrowing values to `ModerationService`.
pub fn class() -> ClassToken(Instance(ModerationService)) {
  types.class_token("ModerationService")
}

/// Returns the `ModerationService` singleton service.
@external(javascript, "roblox:service", "ModerationService")
pub fn service() -> Instance(ModerationService)

/// Calls `ModerationService:BindReviewableContentEventProcessor`.
@external(javascript, "roblox:method", "BindReviewableContentEventProcessor")
pub fn bind_reviewable_content_event_processor(
  self: Instance(ModerationService),
  priority priority: Int,
  callback callback: LuauFunction,
) -> Connection

/// Calls `ModerationService:BindViolationProcessor`.
@external(javascript, "roblox:method", "BindViolationProcessor")
pub fn bind_violation_processor(
  self: Instance(ModerationService),
  priority priority: Int,
  callback callback: LuauFunction,
) -> Connection

/// Calls `ModerationService:CreateReviewableContentKey`.
@external(javascript, "roblox:method", "CreateReviewableContentKey")
pub fn create_reviewable_content_key(
  self: Instance(ModerationService),
  content content: Content,
) -> String

/// Calls `ModerationService:MockViolationCallbackAsync`.
@external(javascript, "roblox:method", "MockViolationCallbackAsync")
pub fn mock_violation_callback_async(
  self: Instance(ModerationService),
  report report: Variant,
) -> Nil

/// Calls `ModerationService:CreateReviewableContentAsync`.
@external(javascript, "roblox:yield_method", "CreateReviewableContentAsync")
pub fn create_reviewable_content_async(
  self: Instance(ModerationService),
  config config: Variant,
  yield yield: Yield,
) -> String

/// Calls `ModerationService:InternalRequestReviewableContentReviewAsync`.
@external(javascript, "roblox:yield_method", "InternalRequestReviewableContentReviewAsync")
pub fn internal_request_reviewable_content_review_async(
  self: Instance(ModerationService),
  config config: Variant,
  yield yield: Yield,
) -> Nil
