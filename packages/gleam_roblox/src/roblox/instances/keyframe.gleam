import roblox/types.{
  type Array, type ClassToken, type Instance, type Keyframe, type Unknown,
}

/// Class token for narrowing values to `Keyframe`.
pub fn class() -> ClassToken(Instance(Keyframe)) {
  types.class_token("Keyframe")
}

/// Creates a new `Keyframe` instance.
@external(javascript, "roblox:new", "Keyframe")
pub fn new() -> Instance(Keyframe)

/// Reads the `Time` property of `Keyframe`.
@external(javascript, "roblox:get", "Time")
pub fn time(self: Instance(Keyframe)) -> Float

/// Sets the `Time` property of `Keyframe`.
@external(javascript, "roblox:set", "Time")
pub fn set_time(self: Instance(Keyframe), value value: Float) -> Nil

/// Calls `Keyframe:AddMarker`.
@external(javascript, "roblox:method", "AddMarker")
pub fn add_marker(
  self: Instance(Keyframe),
  marker marker: Instance(sub_1),
) -> Nil

/// Calls `Keyframe:AddPose`.
@external(javascript, "roblox:method", "AddPose")
pub fn add_pose(self: Instance(Keyframe), pose pose: Instance(sub_1)) -> Nil

/// Calls `Keyframe:GetMarkers`.
@external(javascript, "roblox:method_array", "GetMarkers")
pub fn get_markers(self: Instance(Keyframe)) -> Array(Instance(Unknown))

/// Calls `Keyframe:GetPoses`.
@external(javascript, "roblox:method_array", "GetPoses")
pub fn get_poses(self: Instance(Keyframe)) -> Array(Instance(Unknown))

/// Calls `Keyframe:RemoveMarker`.
@external(javascript, "roblox:method", "RemoveMarker")
pub fn remove_marker(
  self: Instance(Keyframe),
  marker marker: Instance(sub_1),
) -> Nil

/// Calls `Keyframe:RemovePose`.
@external(javascript, "roblox:method", "RemovePose")
pub fn remove_pose(self: Instance(Keyframe), pose pose: Instance(sub_1)) -> Nil
