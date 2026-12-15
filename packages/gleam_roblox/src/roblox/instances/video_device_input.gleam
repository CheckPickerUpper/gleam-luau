import roblox/enums/video_device_capture_quality
import roblox/types.{type ClassToken, type Instance, type VideoDeviceInput}

/// Class token for narrowing values to `VideoDeviceInput`.
pub fn class() -> ClassToken(Instance(VideoDeviceInput)) {
  types.class_token("VideoDeviceInput")
}

/// Creates a new `VideoDeviceInput` instance.
@external(javascript, "roblox:new", "VideoDeviceInput")
pub fn new() -> Instance(VideoDeviceInput)

/// Reads the `Active` property of `VideoDeviceInput`.
@external(javascript, "roblox:get", "Active")
pub fn active(self: Instance(VideoDeviceInput)) -> Bool

/// Sets the `Active` property of `VideoDeviceInput`.
@external(javascript, "roblox:set", "Active")
pub fn set_active(self: Instance(VideoDeviceInput), value value: Bool) -> Nil

/// Reads the `CameraId` property of `VideoDeviceInput`.
@external(javascript, "roblox:get", "CameraId")
pub fn camera_id(self: Instance(VideoDeviceInput)) -> String

/// Sets the `CameraId` property of `VideoDeviceInput`.
@external(javascript, "roblox:set", "CameraId")
pub fn set_camera_id(
  self: Instance(VideoDeviceInput),
  value value: String,
) -> Nil

/// Reads the `CaptureQuality` property of `VideoDeviceInput`.
@external(javascript, "roblox:get", "CaptureQuality")
pub fn capture_quality(
  self: Instance(VideoDeviceInput),
) -> video_device_capture_quality.VideoDeviceCaptureQuality

/// Sets the `CaptureQuality` property of `VideoDeviceInput`.
@external(javascript, "roblox:set", "CaptureQuality")
pub fn set_capture_quality(
  self: Instance(VideoDeviceInput),
  value value: video_device_capture_quality.VideoDeviceCaptureQuality,
) -> Nil

/// Reads the `IsReady` property of `VideoDeviceInput`.
@external(javascript, "roblox:get", "IsReady")
pub fn is_ready(self: Instance(VideoDeviceInput)) -> Bool
