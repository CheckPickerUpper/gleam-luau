import gleam/option.{type Option}
import roblox/types.{
  type Array, type ClassToken, type Connection, type Instance, type LuauFunction,
  type TestCase, type TestRunResult, type TestService, type TestSuite,
  type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `TestService`.
pub fn class() -> ClassToken(Instance(TestService)) {
  types.class_token("TestService")
}

/// Creates a new `TestService` instance.
@external(javascript, "roblox:new", "TestService")
pub fn new() -> Instance(TestService)

/// Returns the `TestService` singleton service.
@external(javascript, "roblox:service", "TestService")
pub fn service() -> Instance(TestService)

/// Reads the `AutoRuns` property of `TestService`.
@external(javascript, "roblox:get", "AutoRuns")
pub fn auto_runs(self: Instance(TestService)) -> Bool

/// Sets the `AutoRuns` property of `TestService`.
@external(javascript, "roblox:set", "AutoRuns")
pub fn set_auto_runs(self: Instance(TestService), value value: Bool) -> Nil

/// Reads the `Description` property of `TestService`.
@external(javascript, "roblox:get", "Description")
pub fn description(self: Instance(TestService)) -> String

/// Sets the `Description` property of `TestService`.
@external(javascript, "roblox:set", "Description")
pub fn set_description(self: Instance(TestService), value value: String) -> Nil

/// Reads the `Enabled` property of `TestService`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(TestService)) -> Bool

/// Reads the `ErrorCount` property of `TestService`.
@external(javascript, "roblox:get", "ErrorCount")
pub fn error_count(self: Instance(TestService)) -> Int

/// Reads the `ExecuteWithStudioRun` property of `TestService`.
@external(javascript, "roblox:get", "ExecuteWithStudioRun")
pub fn execute_with_studio_run(self: Instance(TestService)) -> Bool

/// Sets the `ExecuteWithStudioRun` property of `TestService`.
@external(javascript, "roblox:set", "ExecuteWithStudioRun")
pub fn set_execute_with_studio_run(
  self: Instance(TestService),
  value value: Bool,
) -> Nil

/// Reads the `IsPhysicsEnvironmentalThrottled` property of `TestService`.
@external(javascript, "roblox:get", "IsPhysicsEnvironmentalThrottled")
pub fn is_physics_environmental_throttled(self: Instance(TestService)) -> Bool

/// Sets the `IsPhysicsEnvironmentalThrottled` property of `TestService`.
@external(javascript, "roblox:set", "IsPhysicsEnvironmentalThrottled")
pub fn set_is_physics_environmental_throttled(
  self: Instance(TestService),
  value value: Bool,
) -> Nil

/// Reads the `IsSleepAllowed` property of `TestService`.
@external(javascript, "roblox:get", "IsSleepAllowed")
pub fn is_sleep_allowed(self: Instance(TestService)) -> Bool

/// Sets the `IsSleepAllowed` property of `TestService`.
@external(javascript, "roblox:set", "IsSleepAllowed")
pub fn set_is_sleep_allowed(
  self: Instance(TestService),
  value value: Bool,
) -> Nil

/// Reads the `NumberOfPlayers` property of `TestService`.
@external(javascript, "roblox:get", "NumberOfPlayers")
pub fn number_of_players(self: Instance(TestService)) -> Int

/// Sets the `NumberOfPlayers` property of `TestService`.
@external(javascript, "roblox:set", "NumberOfPlayers")
pub fn set_number_of_players(
  self: Instance(TestService),
  value value: Int,
) -> Nil

/// Reads the `SimulateSecondsLag` property of `TestService`.
@external(javascript, "roblox:get", "SimulateSecondsLag")
pub fn simulate_seconds_lag(self: Instance(TestService)) -> Float

/// Sets the `SimulateSecondsLag` property of `TestService`.
@external(javascript, "roblox:set", "SimulateSecondsLag")
pub fn set_simulate_seconds_lag(
  self: Instance(TestService),
  value value: Float,
) -> Nil

/// Reads the `TestCount` property of `TestService`.
@external(javascript, "roblox:get", "TestCount")
pub fn test_count(self: Instance(TestService)) -> Int

/// Reads the `ThrottlePhysicsToRealtime` property of `TestService`.
@external(javascript, "roblox:get", "ThrottlePhysicsToRealtime")
pub fn throttle_physics_to_realtime(self: Instance(TestService)) -> Bool

/// Sets the `ThrottlePhysicsToRealtime` property of `TestService`.
@external(javascript, "roblox:set", "ThrottlePhysicsToRealtime")
pub fn set_throttle_physics_to_realtime(
  self: Instance(TestService),
  value value: Bool,
) -> Nil

/// Reads the `Timeout` property of `TestService`.
@external(javascript, "roblox:get", "Timeout")
pub fn timeout(self: Instance(TestService)) -> Float

/// Sets the `Timeout` property of `TestService`.
@external(javascript, "roblox:set", "Timeout")
pub fn set_timeout(self: Instance(TestService), value value: Float) -> Nil

/// Reads the `WarnCount` property of `TestService`.
@external(javascript, "roblox:get", "WarnCount")
pub fn warn_count(self: Instance(TestService)) -> Int

/// Calls `TestService:Check`.
@external(javascript, "roblox:method", "Check")
pub fn check(
  self: Instance(TestService),
  condition condition: Bool,
  description description: String,
  source source: Instance(sub_1),
  line line: Int,
) -> Nil

/// Calls `TestService:Checkpoint`.
@external(javascript, "roblox:method", "Checkpoint")
pub fn checkpoint(
  self: Instance(TestService),
  text text: String,
  source source: Instance(sub_1),
  line line: Int,
) -> Nil

/// Calls `TestService:Done`.
@external(javascript, "roblox:method", "Done")
pub fn done(self: Instance(TestService)) -> Nil

/// Calls `TestService:Error`.
@external(javascript, "roblox:method", "Error")
pub fn error(
  self: Instance(TestService),
  description description: String,
  source source: Instance(sub_1),
  line line: Int,
) -> Nil

/// Calls `TestService:Fail`.
@external(javascript, "roblox:method", "Fail")
pub fn fail(
  self: Instance(TestService),
  description description: String,
  source source: Instance(sub_1),
  line line: Int,
) -> Nil

/// Calls `TestService:GetTestControlSchema`.
@external(javascript, "roblox:method", "GetTestControlSchema")
pub fn get_test_control_schema(
  self: Instance(TestService),
  provider_name provider_name: String,
) -> Variant

/// Calls `TestService:GetTestControls`.
@external(javascript, "roblox:method", "GetTestControls")
pub fn get_test_controls(
  self: Instance(TestService),
  provider_name provider_name: String,
) -> Variant

/// Calls `TestService:ListTests`.
@external(javascript, "roblox:method_array", "ListTests")
pub fn list_tests(self: Instance(TestService)) -> Array(Variant)

/// Calls `TestService:Message`.
@external(javascript, "roblox:method", "Message")
pub fn message(
  self: Instance(TestService),
  text text: String,
  source source: Instance(sub_1),
  line line: Int,
) -> Nil

/// Calls `TestService:RegisterSuite`.
@external(javascript, "roblox:method_option", "RegisterSuite")
pub fn register_suite(
  self: Instance(TestService),
  suite_name suite_name: String,
  options options: Variant,
) -> Option(TestSuite)

/// Calls `TestService:RegisterTest`.
@external(javascript, "roblox:method_option", "RegisterTest")
pub fn register_test(
  self: Instance(TestService),
  test_name test_name: String,
  callback callback: LuauFunction,
  options options: Variant,
) -> Option(TestCase)

/// Calls `TestService:Require`.
@external(javascript, "roblox:method", "Require")
pub fn require(
  self: Instance(TestService),
  condition condition: Bool,
  description description: String,
  source source: Instance(sub_1),
  line line: Int,
) -> Nil

/// Calls `TestService:ResetTestControl`.
@external(javascript, "roblox:method", "ResetTestControl")
pub fn reset_test_control(
  self: Instance(TestService),
  provider_name provider_name: String,
  control_name control_name: String,
) -> Nil

/// Calls `TestService:ResetTestRegistry`.
@external(javascript, "roblox:method", "ResetTestRegistry")
pub fn reset_test_registry(self: Instance(TestService)) -> Nil

/// Calls `TestService:ScopeTime`.
@external(javascript, "roblox:method", "ScopeTime")
pub fn scope_time(self: Instance(TestService)) -> Variant

/// Calls `TestService:SetTestControl`.
@external(javascript, "roblox:method", "SetTestControl")
pub fn set_test_control(
  self: Instance(TestService),
  provider_name provider_name: String,
  control_name control_name: String,
  value value: Variant,
) -> Nil

/// Calls `TestService:SignalProfilingCapture`.
@external(javascript, "roblox:method", "SignalProfilingCapture")
pub fn signal_profiling_capture(
  self: Instance(TestService),
  target target: String,
  options options: Variant,
) -> Nil

/// Calls `TestService:SignalProfilingStart`.
@external(javascript, "roblox:method", "SignalProfilingStart")
pub fn signal_profiling_start(
  self: Instance(TestService),
  target target: String,
  options options: Variant,
) -> Nil

/// Calls `TestService:SignalProfilingStop`.
@external(javascript, "roblox:method", "SignalProfilingStop")
pub fn signal_profiling_stop(
  self: Instance(TestService),
  target target: String,
) -> Nil

/// Calls `TestService:StartTestSession`.
@external(javascript, "roblox:method", "StartTestSession")
pub fn start_test_session(self: Instance(TestService)) -> Nil

/// Calls `TestService:StopTestSession`.
@external(javascript, "roblox:method", "StopTestSession")
pub fn stop_test_session(self: Instance(TestService)) -> Nil

/// Calls `TestService:TakeSnapshot`.
@external(javascript, "roblox:method", "TakeSnapshot")
pub fn take_snapshot(
  self: Instance(TestService),
  snapshotname snapshotname: String,
  source source: Instance(sub_1),
) -> Nil

/// Calls `TestService:Warn`.
@external(javascript, "roblox:method", "Warn")
pub fn warn(
  self: Instance(TestService),
  condition condition: Bool,
  description description: String,
  source source: Instance(sub_1),
  line line: Int,
) -> Nil

/// Calls `TestService:getTestSessionProviderStats`.
@external(javascript, "roblox:method", "getTestSessionProviderStats")
pub fn get_test_session_provider_stats(
  self: Instance(TestService),
  provider_name provider_name: String,
) -> Variant

/// Calls `TestService:isFeatureEnabled`.
@external(javascript, "roblox:method", "isFeatureEnabled")
pub fn is_feature_enabled(
  self: Instance(TestService),
  name name: String,
) -> Bool

/// Calls `TestService:CaptureScreenshotAsync`.
@external(javascript, "roblox:yield_method", "CaptureScreenshotAsync")
pub fn capture_screenshot_async(
  self: Instance(TestService),
  artifact_name artifact_name: String,
  options options: Variant,
  yield yield: Yield,
) -> Variant

/// Calls `TestService:FetchTestControlsAsync`.
@external(javascript, "roblox:yield_method", "FetchTestControlsAsync")
pub fn fetch_test_controls_async(
  self: Instance(TestService),
  category category: String,
  yield yield: Yield,
) -> Variant

/// Calls `TestService:RequestValidationAsync`.
@external(javascript, "roblox:yield_method", "RequestValidationAsync")
pub fn request_validation_async(
  self: Instance(TestService),
  module module: String,
  artifact_name artifact_name: String,
  options options: Variant,
  yield yield: Yield,
) -> Variant

/// Calls `TestService:RunTestsAsync`.
@external(javascript, "roblox:yield_method_option", "RunTestsAsync")
pub fn run_tests_async(
  self: Instance(TestService),
  filter filter: Variant,
  yield yield: Yield,
) -> Option(TestRunResult)

/// Calls `TestService:StartAudioCaptureAsync`.
@external(javascript, "roblox:yield_method", "StartAudioCaptureAsync")
pub fn start_audio_capture_async(
  self: Instance(TestService),
  artifact_name artifact_name: String,
  options options: Variant,
  yield yield: Yield,
) -> Variant

/// Calls `TestService:StartVideoCaptureAsync`.
@external(javascript, "roblox:yield_method", "StartVideoCaptureAsync")
pub fn start_video_capture_async(
  self: Instance(TestService),
  artifact_name artifact_name: String,
  options options: Variant,
  yield yield: Yield,
) -> Variant

/// Calls `TestService:StopAudioCaptureAsync`.
@external(javascript, "roblox:yield_method", "StopAudioCaptureAsync")
pub fn stop_audio_capture_async(
  self: Instance(TestService),
  yield yield: Yield,
) -> Variant

/// Calls `TestService:StopVideoCaptureAsync`.
@external(javascript, "roblox:yield_method", "StopVideoCaptureAsync")
pub fn stop_video_capture_async(
  self: Instance(TestService),
  yield yield: Yield,
) -> Variant

/// Connects to the `TestService.ServerCollectConditionalResult` event.
@external(javascript, "roblox:event_connect", "ServerCollectConditionalResult")
pub fn on_server_collect_conditional_result(
  self: Instance(TestService),
  notify: fn(Bool, String, Instance(Unknown), Int) -> Nil,
) -> Connection

/// Connects once to the `TestService.ServerCollectConditionalResult` event.
@external(javascript, "roblox:event_once", "ServerCollectConditionalResult")
pub fn once_server_collect_conditional_result(
  self: Instance(TestService),
  notify: fn(Bool, String, Instance(Unknown), Int) -> Nil,
) -> Connection

/// Yields until `TestService.ServerCollectConditionalResult` fires.
@external(javascript, "roblox:event_wait_tuple", "ServerCollectConditionalResult")
pub fn wait_server_collect_conditional_result(
  self: Instance(TestService),
  yield: Yield,
) -> #(Bool, String, Instance(Unknown), Int)

/// Connects to the `TestService.ServerCollectResult` event.
@external(javascript, "roblox:event_connect", "ServerCollectResult")
pub fn on_server_collect_result(
  self: Instance(TestService),
  notify: fn(String, Instance(Unknown), Int) -> Nil,
) -> Connection

/// Connects once to the `TestService.ServerCollectResult` event.
@external(javascript, "roblox:event_once", "ServerCollectResult")
pub fn once_server_collect_result(
  self: Instance(TestService),
  notify: fn(String, Instance(Unknown), Int) -> Nil,
) -> Connection

/// Yields until `TestService.ServerCollectResult` fires.
@external(javascript, "roblox:event_wait_tuple", "ServerCollectResult")
pub fn wait_server_collect_result(
  self: Instance(TestService),
  yield: Yield,
) -> #(String, Instance(Unknown), Int)

/// Connects to the `TestService.TestRegistryChanged` event.
@external(javascript, "roblox:event_connect", "TestRegistryChanged")
pub fn on_test_registry_changed(
  self: Instance(TestService),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `TestService.TestRegistryChanged` event.
@external(javascript, "roblox:event_once", "TestRegistryChanged")
pub fn once_test_registry_changed(
  self: Instance(TestService),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `TestService.TestRegistryChanged` fires.
@external(javascript, "roblox:event_wait", "TestRegistryChanged")
pub fn wait_test_registry_changed(
  self: Instance(TestService),
  yield: Yield,
) -> Nil
