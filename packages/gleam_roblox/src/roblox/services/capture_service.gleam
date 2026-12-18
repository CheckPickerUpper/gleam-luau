import roblox/enums/capture_gallery_permission
import roblox/enums/capture_type
import roblox/enums/video_capture_started_result
import roblox/types.{
  type Array, type Capture, type CaptureService, type ClassToken,
  type Connection, type Content, type ContentId, type Instance,
  type LuauFunction, type Variant, type Yield,
}

/// Class token for narrowing values to `CaptureService`.
pub fn class() -> ClassToken(Instance(CaptureService)) {
  types.class_token("CaptureService")
}

/// Returns the `CaptureService` singleton service.
@external(javascript, "roblox:service", "CaptureService")
pub fn service() -> Instance(CaptureService)

/// Calls `CaptureService:CaptureScreenshot`.
@external(javascript, "roblox:method", "CaptureScreenshot")
pub fn capture_screenshot(
  self: Instance(CaptureService),
  on_capture_ready on_capture_ready: LuauFunction,
) -> Nil

/// Calls `CaptureService:GetDeviceInfo`.
@external(javascript, "roblox:method", "GetDeviceInfo")
pub fn get_device_info(self: Instance(CaptureService)) -> Variant

/// Calls `CaptureService:PromptSaveCapturesToGallery`.
@external(javascript, "roblox:method", "PromptSaveCapturesToGallery")
pub fn prompt_save_captures_to_gallery(
  self: Instance(CaptureService),
  captures captures: Array(Variant),
  result_callback result_callback: LuauFunction,
) -> Nil

/// Calls `CaptureService:PromptShareCapture`.
@external(javascript, "roblox:method", "PromptShareCapture")
pub fn prompt_share_capture(
  self: Instance(CaptureService),
  capture_content capture_content: Content,
  launch_data launch_data: String,
  on_accepted_callback on_accepted_callback: LuauFunction,
  on_denied_callback on_denied_callback: LuauFunction,
) -> Nil

/// Calls `CaptureService:StopVideoCapture`.
@external(javascript, "roblox:method", "StopVideoCapture")
pub fn stop_video_capture(self: Instance(CaptureService)) -> Nil

/// Calls `CaptureService:TakeScreenshotCaptureAsync`.
@external(javascript, "roblox:method", "TakeScreenshotCaptureAsync")
pub fn take_screenshot_capture_async(
  self: Instance(CaptureService),
  on_capture_ready on_capture_ready: LuauFunction,
  capture_params capture_params: Variant,
) -> Nil

/// Calls `CaptureService:CheckUploadCaptureStatusAsync`.
@external(javascript, "roblox:yield_method", "CheckUploadCaptureStatusAsync")
pub fn check_upload_capture_status_async(
  self: Instance(CaptureService),
  token token: String,
  yield yield: Yield,
) -> Variant

/// Calls `CaptureService:InternalCheckPlayabilityAsync`.
@external(javascript, "roblox:yield_method", "InternalCheckPlayabilityAsync")
pub fn internal_check_playability_async(
  self: Instance(CaptureService),
  universe_id universe_id: Int,
  yield yield: Yield,
) -> Bool

/// Calls `CaptureService:InternalGetStartPlaceIdAsync`.
@external(javascript, "roblox:yield_method", "InternalGetStartPlaceIdAsync")
pub fn internal_get_start_place_id_async(
  self: Instance(CaptureService),
  universe_id universe_id: Int,
  yield yield: Yield,
) -> Int

/// Calls `CaptureService:PromptCaptureGalleryPermissionAsync`.
@external(javascript, "roblox:yield_method", "PromptCaptureGalleryPermissionAsync")
pub fn prompt_capture_gallery_permission_async(
  self: Instance(CaptureService),
  capture_gallery_permission capture_gallery_permission: capture_gallery_permission.CaptureGalleryPermission,
  yield yield: Yield,
) -> Bool

/// Calls `CaptureService:ReadCapturesFromGalleryAsync`.
@external(javascript, "roblox:yield_method", "ReadCapturesFromGalleryAsync")
pub fn read_captures_from_gallery_async(
  self: Instance(CaptureService),
  capture_type_filters capture_type_filters: Array(Variant),
  read_from_all_eligible_experiences read_from_all_eligible_experiences: Bool,
  yield yield: Yield,
) -> Variant

/// Calls `CaptureService:StartUploadCaptureAsync`.
@external(javascript, "roblox:yield_method", "StartUploadCaptureAsync")
pub fn start_upload_capture_async(
  self: Instance(CaptureService),
  capture capture: Capture,
  yield yield: Yield,
) -> Variant

/// Calls `CaptureService:StartVideoCaptureAsync`.
@external(javascript, "roblox:yield_method", "StartVideoCaptureAsync")
pub fn start_video_capture_async(
  self: Instance(CaptureService),
  on_capture_ready on_capture_ready: LuauFunction,
  capture_params capture_params: Variant,
  yield yield: Yield,
) -> video_capture_started_result.VideoCaptureStartedResult

/// Calls `CaptureService:UploadCaptureAsync`.
@external(javascript, "roblox:yield_method", "UploadCaptureAsync")
pub fn upload_capture_async(
  self: Instance(CaptureService),
  capture capture: Capture,
  yield yield: Yield,
) -> Variant

/// Connects to the `CaptureService.CaptureBegan` event.
@external(javascript, "roblox:event_connect", "CaptureBegan")
pub fn on_capture_began(
  self: Instance(CaptureService),
  notify: fn(capture_type.CaptureType) -> Nil,
) -> Connection

/// Connects once to the `CaptureService.CaptureBegan` event.
@external(javascript, "roblox:event_once", "CaptureBegan")
pub fn once_capture_began(
  self: Instance(CaptureService),
  notify: fn(capture_type.CaptureType) -> Nil,
) -> Connection

/// Yields until `CaptureService.CaptureBegan` fires.
@external(javascript, "roblox:event_wait", "CaptureBegan")
pub fn wait_capture_began(
  self: Instance(CaptureService),
  yield: Yield,
) -> capture_type.CaptureType

/// Connects to the `CaptureService.CaptureEnded` event.
@external(javascript, "roblox:event_connect", "CaptureEnded")
pub fn on_capture_ended(
  self: Instance(CaptureService),
  notify: fn(capture_type.CaptureType) -> Nil,
) -> Connection

/// Connects once to the `CaptureService.CaptureEnded` event.
@external(javascript, "roblox:event_once", "CaptureEnded")
pub fn once_capture_ended(
  self: Instance(CaptureService),
  notify: fn(capture_type.CaptureType) -> Nil,
) -> Connection

/// Yields until `CaptureService.CaptureEnded` fires.
@external(javascript, "roblox:event_wait", "CaptureEnded")
pub fn wait_capture_ended(
  self: Instance(CaptureService),
  yield: Yield,
) -> capture_type.CaptureType

/// Connects to the `CaptureService.UserCaptureSaved` event.
@external(javascript, "roblox:event_connect", "UserCaptureSaved")
pub fn on_user_capture_saved(
  self: Instance(CaptureService),
  notify: fn(ContentId) -> Nil,
) -> Connection

/// Connects once to the `CaptureService.UserCaptureSaved` event.
@external(javascript, "roblox:event_once", "UserCaptureSaved")
pub fn once_user_capture_saved(
  self: Instance(CaptureService),
  notify: fn(ContentId) -> Nil,
) -> Connection

/// Yields until `CaptureService.UserCaptureSaved` fires.
@external(javascript, "roblox:event_wait", "UserCaptureSaved")
pub fn wait_user_capture_saved(
  self: Instance(CaptureService),
  yield: Yield,
) -> ContentId
