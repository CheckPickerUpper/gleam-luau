import roblox/types.{
  type Array, type Color3, type ColorSequence, type ColorSequenceKeypoint,
}

/// Constructs a constant `ColorSequence` holding `color`.
@external(javascript, "roblox:call:ColorSequence", "new")
pub fn new(color: Color3) -> ColorSequence

/// Constructs a linear `ColorSequence` from `start` to `finish`.
@external(javascript, "roblox:call:ColorSequence", "new")
pub fn from_range(start start: Color3, finish finish: Color3) -> ColorSequence

/// Constructs a `ColorSequence` from an ordered array of keypoints.
@external(javascript, "roblox:call:ColorSequence", "new")
pub fn from_keypoints(keypoints: Array(ColorSequenceKeypoint)) -> ColorSequence

/// Constructs a `ColorSequenceKeypoint` at `time` with `value`.
@external(javascript, "roblox:call:ColorSequenceKeypoint", "new")
pub fn keypoint(time time: Float, value value: Color3) -> ColorSequenceKeypoint

/// Returns the normalized time position of a `ColorSequenceKeypoint`.
@external(javascript, "roblox:get", "Time")
pub fn keypoint_time(self: ColorSequenceKeypoint) -> Float

/// Returns the `Color3` value of a `ColorSequenceKeypoint`.
@external(javascript, "roblox:get", "Value")
pub fn keypoint_value(self: ColorSequenceKeypoint) -> Color3

/// Returns the ordered array of keypoints in a `ColorSequence`.
@external(javascript, "roblox:get_array", "Keypoints")
pub fn keypoints(self: ColorSequence) -> Array(ColorSequenceKeypoint)
