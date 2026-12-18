import roblox/types.{
  type Array, type CFrame, type ClassToken, type Instance, type Pose,
  type PoseBase, type Unknown,
}

/// Class token for narrowing values to `Pose`.
pub fn class() -> ClassToken(Instance(PoseBase(Pose))) {
  types.class_token("Pose")
}

/// Creates a new `Pose` instance.
@external(javascript, "roblox:new", "Pose")
pub fn new() -> Instance(PoseBase(Pose))

/// Reads the `CFrame` property of `Pose`.
@external(javascript, "roblox:get", "CFrame")
pub fn cframe(self: Instance(PoseBase(Pose))) -> CFrame

/// Sets the `CFrame` property of `Pose`.
@external(javascript, "roblox:set", "CFrame")
pub fn set_cframe(self: Instance(PoseBase(Pose)), value value: CFrame) -> Nil

/// Calls `Pose:AddSubPose`.
@external(javascript, "roblox:method", "AddSubPose")
pub fn add_sub_pose(
  self: Instance(PoseBase(Pose)),
  pose pose: Instance(sub_1),
) -> Nil

/// Calls `Pose:GetSubPoses`.
@external(javascript, "roblox:method_array", "GetSubPoses")
pub fn get_sub_poses(self: Instance(PoseBase(Pose))) -> Array(Instance(Unknown))

/// Calls `Pose:RemoveSubPose`.
@external(javascript, "roblox:method", "RemoveSubPose")
pub fn remove_sub_pose(
  self: Instance(PoseBase(Pose)),
  pose pose: Instance(sub_1),
) -> Nil
