import roblox/enums/analytics_economy_flow_type
import roblox/enums/analytics_progression_type
import roblox/types.{
  type AnalyticsService, type ClassToken, type Instance, type Player,
  type Variant, type Yield,
}

/// Class token for narrowing values to `AnalyticsService`.
pub fn class() -> ClassToken(Instance(AnalyticsService)) {
  types.class_token("AnalyticsService")
}

/// Returns the `AnalyticsService` singleton service.
@external(javascript, "roblox:service", "AnalyticsService")
pub fn service() -> Instance(AnalyticsService)

/// Calls `AnalyticsService:GetDurationLoggerTimestamp`.
@external(javascript, "roblox:method", "GetDurationLoggerTimestamp")
pub fn get_duration_logger_timestamp(self: Instance(AnalyticsService)) -> Int

/// Calls `AnalyticsService:LogCustomEvent`.
@external(javascript, "roblox:method", "LogCustomEvent")
pub fn log_custom_event(
  self: Instance(AnalyticsService),
  player player: Instance(Player),
  event_name event_name: String,
  value value: Float,
  custom_fields custom_fields: Variant,
) -> Nil

/// Calls `AnalyticsService:LogEconomyEvent`.
@external(javascript, "roblox:method", "LogEconomyEvent")
pub fn log_economy_event(
  self: Instance(AnalyticsService),
  player player: Instance(Player),
  flow_type flow_type: analytics_economy_flow_type.AnalyticsEconomyFlowType,
  currency_type currency_type: String,
  amount amount: Float,
  ending_balance ending_balance: Float,
  transaction_type transaction_type: String,
  item_sku item_sku: String,
  custom_fields custom_fields: Variant,
) -> Nil

/// Calls `AnalyticsService:LogFunnelStepEvent`.
@external(javascript, "roblox:method", "LogFunnelStepEvent")
pub fn log_funnel_step_event(
  self: Instance(AnalyticsService),
  player player: Instance(Player),
  funnel_name funnel_name: String,
  funnel_session_id funnel_session_id: String,
  step step: Int,
  step_name step_name: String,
  custom_fields custom_fields: Variant,
) -> Nil

/// Calls `AnalyticsService:LogJourneyEvent`.
@external(javascript, "roblox:method", "LogJourneyEvent")
pub fn log_journey_event(
  self: Instance(AnalyticsService),
  player player: Instance(Player),
  journey_name journey_name: String,
  node_name node_name: String,
  journey_session_id journey_session_id: String,
  custom_fields custom_fields: Variant,
) -> Nil

/// Calls `AnalyticsService:LogOnboardingFunnelStepEvent`.
@external(javascript, "roblox:method", "LogOnboardingFunnelStepEvent")
pub fn log_onboarding_funnel_step_event(
  self: Instance(AnalyticsService),
  player player: Instance(Player),
  step step: Int,
  step_name step_name: String,
  custom_fields custom_fields: Variant,
) -> Nil

/// Calls `AnalyticsService:LogProgressionCompleteEvent`.
@external(javascript, "roblox:method", "LogProgressionCompleteEvent")
pub fn log_progression_complete_event(
  self: Instance(AnalyticsService),
  player player: Instance(Player),
  progression_path_name progression_path_name: String,
  level level: Int,
  level_name level_name: String,
  custom_fields custom_fields: Variant,
) -> Nil

/// Calls `AnalyticsService:LogProgressionEvent`.
@external(javascript, "roblox:method", "LogProgressionEvent")
pub fn log_progression_event(
  self: Instance(AnalyticsService),
  player player: Instance(Player),
  progression_path_name progression_path_name: String,
  status status: analytics_progression_type.AnalyticsProgressionType,
  level level: Int,
  level_name level_name: String,
  custom_fields custom_fields: Variant,
) -> Nil

/// Calls `AnalyticsService:LogProgressionFailEvent`.
@external(javascript, "roblox:method", "LogProgressionFailEvent")
pub fn log_progression_fail_event(
  self: Instance(AnalyticsService),
  player player: Instance(Player),
  progression_path_name progression_path_name: String,
  level level: Int,
  level_name level_name: String,
  custom_fields custom_fields: Variant,
) -> Nil

/// Calls `AnalyticsService:LogProgressionStartEvent`.
@external(javascript, "roblox:method", "LogProgressionStartEvent")
pub fn log_progression_start_event(
  self: Instance(AnalyticsService),
  player player: Instance(Player),
  progression_path_name progression_path_name: String,
  level level: Int,
  level_name level_name: String,
  custom_fields custom_fields: Variant,
) -> Nil

/// Calls `AnalyticsService:GetPlayerSegmentsAsync`.
@external(javascript, "roblox:yield_method", "GetPlayerSegmentsAsync")
pub fn get_player_segments_async(
  self: Instance(AnalyticsService),
  player player: Instance(Player),
  yield yield: Yield,
) -> Variant
