import roblox/enums/rendering_test_comparison_method
import roblox/types.{
  type CFrame, type ClassToken, type Connection, type Instance,
  type RenderingTest, type Yield,
}

/// Class token for narrowing values to `RenderingTest`.
pub fn class() -> ClassToken(Instance(RenderingTest)) {
  types.class_token("RenderingTest")
}

/// Creates a new `RenderingTest` instance.
@external(javascript, "roblox:new", "RenderingTest")
pub fn new() -> Instance(RenderingTest)

/// Reads the `CFrame` property of `RenderingTest`.
@external(javascript, "roblox:get", "CFrame")
pub fn cframe(self: Instance(RenderingTest)) -> CFrame

/// Sets the `CFrame` property of `RenderingTest`.
@external(javascript, "roblox:set", "CFrame")
pub fn set_cframe(self: Instance(RenderingTest), value value: CFrame) -> Nil

/// Reads the `ComparisonDiffThreshold` property of `RenderingTest`.
@external(javascript, "roblox:get", "ComparisonDiffThreshold")
pub fn comparison_diff_threshold(self: Instance(RenderingTest)) -> Int

/// Sets the `ComparisonDiffThreshold` property of `RenderingTest`.
@external(javascript, "roblox:set", "ComparisonDiffThreshold")
pub fn set_comparison_diff_threshold(
  self: Instance(RenderingTest),
  value value: Int,
) -> Nil

/// Reads the `ComparisonMethod` property of `RenderingTest`.
@external(javascript, "roblox:get", "ComparisonMethod")
pub fn comparison_method(
  self: Instance(RenderingTest),
) -> rendering_test_comparison_method.RenderingTestComparisonMethod

/// Sets the `ComparisonMethod` property of `RenderingTest`.
@external(javascript, "roblox:set", "ComparisonMethod")
pub fn set_comparison_method(
  self: Instance(RenderingTest),
  value value: rendering_test_comparison_method.RenderingTestComparisonMethod,
) -> Nil

/// Reads the `ComparisonPsnrThreshold` property of `RenderingTest`.
@external(javascript, "roblox:get", "ComparisonPsnrThreshold")
pub fn comparison_psnr_threshold(self: Instance(RenderingTest)) -> Float

/// Sets the `ComparisonPsnrThreshold` property of `RenderingTest`.
@external(javascript, "roblox:set", "ComparisonPsnrThreshold")
pub fn set_comparison_psnr_threshold(
  self: Instance(RenderingTest),
  value value: Float,
) -> Nil

/// Reads the `Description` property of `RenderingTest`.
@external(javascript, "roblox:get", "Description")
pub fn description(self: Instance(RenderingTest)) -> String

/// Sets the `Description` property of `RenderingTest`.
@external(javascript, "roblox:set", "Description")
pub fn set_description(
  self: Instance(RenderingTest),
  value value: String,
) -> Nil

/// Reads the `FieldOfView` property of `RenderingTest`.
@external(javascript, "roblox:get", "FieldOfView")
pub fn field_of_view(self: Instance(RenderingTest)) -> Float

/// Sets the `FieldOfView` property of `RenderingTest`.
@external(javascript, "roblox:set", "FieldOfView")
pub fn set_field_of_view(
  self: Instance(RenderingTest),
  value value: Float,
) -> Nil

/// Reads the `PerfTest` property of `RenderingTest`.
@external(javascript, "roblox:get", "PerfTest")
pub fn perf_test(self: Instance(RenderingTest)) -> Bool

/// Sets the `PerfTest` property of `RenderingTest`.
@external(javascript, "roblox:set", "PerfTest")
pub fn set_perf_test(self: Instance(RenderingTest), value value: Bool) -> Nil

/// Reads the `QualityAuto` property of `RenderingTest`.
@external(javascript, "roblox:get", "QualityAuto")
pub fn quality_auto(self: Instance(RenderingTest)) -> Bool

/// Sets the `QualityAuto` property of `RenderingTest`.
@external(javascript, "roblox:set", "QualityAuto")
pub fn set_quality_auto(self: Instance(RenderingTest), value value: Bool) -> Nil

/// Reads the `QualityLevel` property of `RenderingTest`.
@external(javascript, "roblox:get", "QualityLevel")
pub fn quality_level(self: Instance(RenderingTest)) -> Int

/// Sets the `QualityLevel` property of `RenderingTest`.
@external(javascript, "roblox:set", "QualityLevel")
pub fn set_quality_level(self: Instance(RenderingTest), value value: Int) -> Nil

/// Reads the `RenderingTestFrameCount` property of `RenderingTest`.
@external(javascript, "roblox:get", "RenderingTestFrameCount")
pub fn rendering_test_frame_count(self: Instance(RenderingTest)) -> Int

/// Sets the `RenderingTestFrameCount` property of `RenderingTest`.
@external(javascript, "roblox:set", "RenderingTestFrameCount")
pub fn set_rendering_test_frame_count(
  self: Instance(RenderingTest),
  value value: Int,
) -> Nil

/// Reads the `ShouldSkip` property of `RenderingTest`.
@external(javascript, "roblox:get", "ShouldSkip")
pub fn should_skip(self: Instance(RenderingTest)) -> Bool

/// Sets the `ShouldSkip` property of `RenderingTest`.
@external(javascript, "roblox:set", "ShouldSkip")
pub fn set_should_skip(self: Instance(RenderingTest), value value: Bool) -> Nil

/// Reads the `Ticket` property of `RenderingTest`.
@external(javascript, "roblox:get", "Ticket")
pub fn ticket(self: Instance(RenderingTest)) -> String

/// Sets the `Ticket` property of `RenderingTest`.
@external(javascript, "roblox:set", "Ticket")
pub fn set_ticket(self: Instance(RenderingTest), value value: String) -> Nil

/// Reads the `Timeout` property of `RenderingTest`.
@external(javascript, "roblox:get", "Timeout")
pub fn timeout(self: Instance(RenderingTest)) -> Int

/// Sets the `Timeout` property of `RenderingTest`.
@external(javascript, "roblox:set", "Timeout")
pub fn set_timeout(self: Instance(RenderingTest), value value: Int) -> Nil

/// Calls `RenderingTest:RenderdocTriggerCapture`.
@external(javascript, "roblox:method", "RenderdocTriggerCapture")
pub fn renderdoc_trigger_capture(self: Instance(RenderingTest)) -> Nil

/// Connects to the `RenderingTest.TestFramesCountdownAboutToStart` event.
@external(javascript, "roblox:event_connect", "TestFramesCountdownAboutToStart")
pub fn on_test_frames_countdown_about_to_start(
  self: Instance(RenderingTest),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `RenderingTest.TestFramesCountdownAboutToStart` event.
@external(javascript, "roblox:event_once", "TestFramesCountdownAboutToStart")
pub fn once_test_frames_countdown_about_to_start(
  self: Instance(RenderingTest),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `RenderingTest.TestFramesCountdownAboutToStart` fires.
@external(javascript, "roblox:event_wait", "TestFramesCountdownAboutToStart")
pub fn wait_test_frames_countdown_about_to_start(
  self: Instance(RenderingTest),
  yield: Yield,
) -> Nil
