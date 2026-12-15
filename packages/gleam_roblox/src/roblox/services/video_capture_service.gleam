import roblox/types.{
  type ClassToken, type Content, type Instance, type Variant,
  type VideoCaptureService, type Yield,
}

/// Class token for narrowing values to `VideoCaptureService`.
pub fn class() -> ClassToken(Instance(VideoCaptureService)) {
  types.class_token("VideoCaptureService")
}

/// Returns the `VideoCaptureService` singleton service.
@external(javascript, "roblox:service", "VideoCaptureService")
pub fn service() -> Instance(VideoCaptureService)

/// Calls `VideoCaptureService:ClearMockInput`.
@external(javascript, "roblox:method", "ClearMockInput")
pub fn clear_mock_input(self: Instance(VideoCaptureService)) -> Nil

/// Calls `VideoCaptureService:SetMockInputAsync`.
@external(javascript, "roblox:yield_method", "SetMockInputAsync")
pub fn set_mock_input_async(
  self: Instance(VideoCaptureService),
  video_content video_content: Content,
  yield yield: Yield,
) -> Variant
