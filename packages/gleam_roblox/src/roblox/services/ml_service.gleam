import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type MLService, type MLSession, type Yield,
}

/// Class token for narrowing values to `MLService`.
pub fn class() -> ClassToken(Instance(MLService)) {
  types.class_token("MLService")
}

/// Returns the `MLService` singleton service.
@external(javascript, "roblox:service", "MLService")
pub fn service() -> Instance(MLService)

/// Calls `MLService:IsPostProcessReady`.
@external(javascript, "roblox:method", "IsPostProcessReady")
pub fn is_post_process_ready(self: Instance(MLService)) -> Bool

/// Calls `MLService:SetPostProcessEnabled`.
@external(javascript, "roblox:method", "SetPostProcessEnabled")
pub fn set_post_process_enabled(
  self: Instance(MLService),
  enabled enabled: Bool,
) -> Nil

/// Calls `MLService:CreateSessionAsync`.
@external(javascript, "roblox:yield_method_option", "CreateSessionAsync")
pub fn create_session_async(
  self: Instance(MLService),
  asset_id asset_id: String,
  yield yield: Yield,
) -> Option(MLSession)

/// Calls `MLService:LoadPostProcessModelAsync`.
@external(javascript, "roblox:yield_method", "LoadPostProcessModelAsync")
pub fn load_post_process_model_async(
  self: Instance(MLService),
  asset_id asset_id: Int,
  yield yield: Yield,
) -> Nil
