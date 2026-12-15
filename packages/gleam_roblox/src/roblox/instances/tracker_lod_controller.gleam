import roblox/enums/tracker_extrapolation_flag_mode
import roblox/enums/tracker_lod_flag_mode
import roblox/enums/tracker_lod_value_mode
import roblox/types.{type ClassToken, type Instance, type TrackerLodController}

/// Class token for narrowing values to `TrackerLodController`.
pub fn class() -> ClassToken(Instance(TrackerLodController)) {
  types.class_token("TrackerLodController")
}

/// Reads the `AudioMode` property of `TrackerLodController`.
@external(javascript, "roblox:get", "AudioMode")
pub fn audio_mode(
  self: Instance(TrackerLodController),
) -> tracker_lod_flag_mode.TrackerLodFlagMode

/// Sets the `AudioMode` property of `TrackerLodController`.
@external(javascript, "roblox:set", "AudioMode")
pub fn set_audio_mode(
  self: Instance(TrackerLodController),
  value value: tracker_lod_flag_mode.TrackerLodFlagMode,
) -> Nil

/// Reads the `VideoExtrapolationMode` property of `TrackerLodController`.
@external(javascript, "roblox:get", "VideoExtrapolationMode")
pub fn video_extrapolation_mode(
  self: Instance(TrackerLodController),
) -> tracker_extrapolation_flag_mode.TrackerExtrapolationFlagMode

/// Sets the `VideoExtrapolationMode` property of `TrackerLodController`.
@external(javascript, "roblox:set", "VideoExtrapolationMode")
pub fn set_video_extrapolation_mode(
  self: Instance(TrackerLodController),
  value value: tracker_extrapolation_flag_mode.TrackerExtrapolationFlagMode,
) -> Nil

/// Reads the `VideoLodMode` property of `TrackerLodController`.
@external(javascript, "roblox:get", "VideoLodMode")
pub fn video_lod_mode(
  self: Instance(TrackerLodController),
) -> tracker_lod_value_mode.TrackerLodValueMode

/// Sets the `VideoLodMode` property of `TrackerLodController`.
@external(javascript, "roblox:set", "VideoLodMode")
pub fn set_video_lod_mode(
  self: Instance(TrackerLodController),
  value value: tracker_lod_value_mode.TrackerLodValueMode,
) -> Nil

/// Reads the `VideoMode` property of `TrackerLodController`.
@external(javascript, "roblox:get", "VideoMode")
pub fn video_mode(
  self: Instance(TrackerLodController),
) -> tracker_lod_flag_mode.TrackerLodFlagMode

/// Sets the `VideoMode` property of `TrackerLodController`.
@external(javascript, "roblox:set", "VideoMode")
pub fn set_video_mode(
  self: Instance(TrackerLodController),
  value value: tracker_lod_flag_mode.TrackerLodFlagMode,
) -> Nil
