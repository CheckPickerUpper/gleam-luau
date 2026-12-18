import roblox/types.{
  type Array, type NumberSequence, type NumberSequenceKeypoint,
}

/// Constructs a constant `NumberSequence` holding `value`.
@external(javascript, "roblox:call:NumberSequence", "new")
pub fn new(value: Float) -> NumberSequence

/// Constructs a linear `NumberSequence` from `start` to `finish`.
@external(javascript, "roblox:call:NumberSequence", "new")
pub fn from_range(start start: Float, finish finish: Float) -> NumberSequence

/// Constructs a `NumberSequence` from an ordered array of keypoints.
@external(javascript, "roblox:call:NumberSequence", "new")
pub fn from_keypoints(
  keypoints: Array(NumberSequenceKeypoint),
) -> NumberSequence

/// Constructs a `NumberSequenceKeypoint` with zero envelope.
@external(javascript, "roblox:call:NumberSequenceKeypoint", "new")
pub fn keypoint(time time: Float, value value: Float) -> NumberSequenceKeypoint

/// Constructs a `NumberSequenceKeypoint` with an explicit envelope.
@external(javascript, "roblox:call:NumberSequenceKeypoint", "new")
pub fn keypoint_with_envelope(
  time time: Float,
  value value: Float,
  envelope envelope: Float,
) -> NumberSequenceKeypoint

/// Returns the normalized time position of a `NumberSequenceKeypoint`.
@external(javascript, "roblox:get", "Time")
pub fn keypoint_time(self: NumberSequenceKeypoint) -> Float

/// Returns the numeric value of a `NumberSequenceKeypoint`.
@external(javascript, "roblox:get", "Value")
pub fn keypoint_value(self: NumberSequenceKeypoint) -> Float

/// Returns the maximum random deviation envelope of a `NumberSequenceKeypoint`.
@external(javascript, "roblox:get", "Envelope")
pub fn keypoint_envelope(self: NumberSequenceKeypoint) -> Float

/// Returns the ordered array of keypoints in a `NumberSequence`.
@external(javascript, "roblox:get_array", "Keypoints")
pub fn keypoints(self: NumberSequence) -> Array(NumberSequenceKeypoint)
