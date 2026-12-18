import gleam/option.{type Option}
import roblox/enums/rig_label
import roblox/types.{
  type Array, type CFrame, type ClassToken, type HumanoidRigDescription,
  type Instance, type Unknown, type Variant, type Vector3,
}

/// Class token for narrowing values to `HumanoidRigDescription`.
pub fn class() -> ClassToken(Instance(HumanoidRigDescription)) {
  types.class_token("HumanoidRigDescription")
}

/// Creates a new `HumanoidRigDescription` instance.
@external(javascript, "roblox:new", "HumanoidRigDescription")
pub fn new() -> Instance(HumanoidRigDescription)

/// Reads the `Chest` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "Chest")
pub fn chest(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `Chest` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "Chest")
pub fn set_chest(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `ChestRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "ChestRangeMax")
pub fn chest_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `ChestRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "ChestRangeMax")
pub fn set_chest_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `ChestRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "ChestRangeMin")
pub fn chest_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `ChestRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "ChestRangeMin")
pub fn set_chest_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `ChestSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "ChestSize")
pub fn chest_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `ChestSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "ChestSize")
pub fn set_chest_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `ChestTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "ChestTposeAdjustment")
pub fn chest_tpose_adjustment(self: Instance(HumanoidRigDescription)) -> CFrame

/// Sets the `ChestTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "ChestTposeAdjustment")
pub fn set_chest_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `HeadBase` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "HeadBase")
pub fn head_base(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `HeadBase` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "HeadBase")
pub fn set_head_base(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `HeadBaseRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "HeadBaseRangeMax")
pub fn head_base_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `HeadBaseRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "HeadBaseRangeMax")
pub fn set_head_base_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `HeadBaseRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "HeadBaseRangeMin")
pub fn head_base_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `HeadBaseRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "HeadBaseRangeMin")
pub fn set_head_base_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `HeadBaseSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "HeadBaseSize")
pub fn head_base_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `HeadBaseSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "HeadBaseSize")
pub fn set_head_base_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `HeadBaseTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "HeadBaseTposeAdjustment")
pub fn head_base_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `HeadBaseTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "HeadBaseTposeAdjustment")
pub fn set_head_base_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `LeftAnkle` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "LeftAnkle")
pub fn left_ankle(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `LeftAnkle` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "LeftAnkle")
pub fn set_left_ankle(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `LeftAnkleRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftAnkleRangeMax")
pub fn left_ankle_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `LeftAnkleRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftAnkleRangeMax")
pub fn set_left_ankle_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftAnkleRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftAnkleRangeMin")
pub fn left_ankle_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `LeftAnkleRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftAnkleRangeMin")
pub fn set_left_ankle_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftAnkleSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftAnkleSize")
pub fn left_ankle_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `LeftAnkleSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftAnkleSize")
pub fn set_left_ankle_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `LeftAnkleTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftAnkleTposeAdjustment")
pub fn left_ankle_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `LeftAnkleTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftAnkleTposeAdjustment")
pub fn set_left_ankle_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `LeftClavicle` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "LeftClavicle")
pub fn left_clavicle(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `LeftClavicle` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "LeftClavicle")
pub fn set_left_clavicle(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `LeftClavicleRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftClavicleRangeMax")
pub fn left_clavicle_range_max(
  self: Instance(HumanoidRigDescription),
) -> Vector3

/// Sets the `LeftClavicleRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftClavicleRangeMax")
pub fn set_left_clavicle_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftClavicleRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftClavicleRangeMin")
pub fn left_clavicle_range_min(
  self: Instance(HumanoidRigDescription),
) -> Vector3

/// Sets the `LeftClavicleRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftClavicleRangeMin")
pub fn set_left_clavicle_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftClavicleSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftClavicleSize")
pub fn left_clavicle_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `LeftClavicleSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftClavicleSize")
pub fn set_left_clavicle_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `LeftClavicleTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftClavicleTposeAdjustment")
pub fn left_clavicle_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `LeftClavicleTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftClavicleTposeAdjustment")
pub fn set_left_clavicle_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `LeftElbow` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "LeftElbow")
pub fn left_elbow(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `LeftElbow` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "LeftElbow")
pub fn set_left_elbow(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `LeftElbowRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftElbowRangeMax")
pub fn left_elbow_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `LeftElbowRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftElbowRangeMax")
pub fn set_left_elbow_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftElbowRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftElbowRangeMin")
pub fn left_elbow_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `LeftElbowRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftElbowRangeMin")
pub fn set_left_elbow_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftElbowSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftElbowSize")
pub fn left_elbow_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `LeftElbowSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftElbowSize")
pub fn set_left_elbow_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `LeftElbowTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftElbowTposeAdjustment")
pub fn left_elbow_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `LeftElbowTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftElbowTposeAdjustment")
pub fn set_left_elbow_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `LeftHip` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "LeftHip")
pub fn left_hip(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `LeftHip` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "LeftHip")
pub fn set_left_hip(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `LeftHipRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftHipRangeMax")
pub fn left_hip_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `LeftHipRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftHipRangeMax")
pub fn set_left_hip_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftHipRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftHipRangeMin")
pub fn left_hip_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `LeftHipRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftHipRangeMin")
pub fn set_left_hip_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftHipSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftHipSize")
pub fn left_hip_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `LeftHipSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftHipSize")
pub fn set_left_hip_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `LeftHipTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftHipTposeAdjustment")
pub fn left_hip_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `LeftHipTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftHipTposeAdjustment")
pub fn set_left_hip_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `LeftKnee` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "LeftKnee")
pub fn left_knee(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `LeftKnee` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "LeftKnee")
pub fn set_left_knee(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `LeftKneeRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftKneeRangeMax")
pub fn left_knee_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `LeftKneeRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftKneeRangeMax")
pub fn set_left_knee_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftKneeRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftKneeRangeMin")
pub fn left_knee_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `LeftKneeRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftKneeRangeMin")
pub fn set_left_knee_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftKneeSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftKneeSize")
pub fn left_knee_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `LeftKneeSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftKneeSize")
pub fn set_left_knee_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `LeftKneeTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftKneeTposeAdjustment")
pub fn left_knee_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `LeftKneeTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftKneeTposeAdjustment")
pub fn set_left_knee_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `LeftShoulder` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "LeftShoulder")
pub fn left_shoulder(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `LeftShoulder` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "LeftShoulder")
pub fn set_left_shoulder(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `LeftShoulderRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftShoulderRangeMax")
pub fn left_shoulder_range_max(
  self: Instance(HumanoidRigDescription),
) -> Vector3

/// Sets the `LeftShoulderRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftShoulderRangeMax")
pub fn set_left_shoulder_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftShoulderRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftShoulderRangeMin")
pub fn left_shoulder_range_min(
  self: Instance(HumanoidRigDescription),
) -> Vector3

/// Sets the `LeftShoulderRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftShoulderRangeMin")
pub fn set_left_shoulder_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftShoulderSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftShoulderSize")
pub fn left_shoulder_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `LeftShoulderSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftShoulderSize")
pub fn set_left_shoulder_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `LeftShoulderTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftShoulderTposeAdjustment")
pub fn left_shoulder_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `LeftShoulderTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftShoulderTposeAdjustment")
pub fn set_left_shoulder_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `LeftToeBase` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "LeftToeBase")
pub fn left_toe_base(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `LeftToeBase` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "LeftToeBase")
pub fn set_left_toe_base(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `LeftToeBaseRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftToeBaseRangeMax")
pub fn left_toe_base_range_max(
  self: Instance(HumanoidRigDescription),
) -> Vector3

/// Sets the `LeftToeBaseRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftToeBaseRangeMax")
pub fn set_left_toe_base_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftToeBaseRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftToeBaseRangeMin")
pub fn left_toe_base_range_min(
  self: Instance(HumanoidRigDescription),
) -> Vector3

/// Sets the `LeftToeBaseRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftToeBaseRangeMin")
pub fn set_left_toe_base_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftToeBaseSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftToeBaseSize")
pub fn left_toe_base_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `LeftToeBaseSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftToeBaseSize")
pub fn set_left_toe_base_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `LeftToeBaseTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftToeBaseTposeAdjustment")
pub fn left_toe_base_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `LeftToeBaseTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftToeBaseTposeAdjustment")
pub fn set_left_toe_base_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `LeftWrist` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "LeftWrist")
pub fn left_wrist(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `LeftWrist` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "LeftWrist")
pub fn set_left_wrist(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `LeftWristRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftWristRangeMax")
pub fn left_wrist_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `LeftWristRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftWristRangeMax")
pub fn set_left_wrist_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftWristRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftWristRangeMin")
pub fn left_wrist_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `LeftWristRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftWristRangeMin")
pub fn set_left_wrist_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `LeftWristSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftWristSize")
pub fn left_wrist_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `LeftWristSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftWristSize")
pub fn set_left_wrist_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `LeftWristTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "LeftWristTposeAdjustment")
pub fn left_wrist_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `LeftWristTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "LeftWristTposeAdjustment")
pub fn set_left_wrist_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Neck` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "Neck")
pub fn neck(self: Instance(HumanoidRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Neck` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "Neck")
pub fn set_neck(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `NeckRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "NeckRangeMax")
pub fn neck_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `NeckRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "NeckRangeMax")
pub fn set_neck_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `NeckRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "NeckRangeMin")
pub fn neck_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `NeckRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "NeckRangeMin")
pub fn set_neck_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `NeckSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "NeckSize")
pub fn neck_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `NeckSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "NeckSize")
pub fn set_neck_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `NeckTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "NeckTposeAdjustment")
pub fn neck_tpose_adjustment(self: Instance(HumanoidRigDescription)) -> CFrame

/// Sets the `NeckTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "NeckTposeAdjustment")
pub fn set_neck_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `OriginOffset` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "OriginOffset")
pub fn origin_offset(self: Instance(HumanoidRigDescription)) -> CFrame

/// Sets the `OriginOffset` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "OriginOffset")
pub fn set_origin_offset(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `RightAnkle` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "RightAnkle")
pub fn right_ankle(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `RightAnkle` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "RightAnkle")
pub fn set_right_ankle(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `RightAnkleRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightAnkleRangeMax")
pub fn right_ankle_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `RightAnkleRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightAnkleRangeMax")
pub fn set_right_ankle_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightAnkleRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightAnkleRangeMin")
pub fn right_ankle_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `RightAnkleRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightAnkleRangeMin")
pub fn set_right_ankle_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightAnkleSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightAnkleSize")
pub fn right_ankle_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `RightAnkleSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightAnkleSize")
pub fn set_right_ankle_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `RightAnkleTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightAnkleTposeAdjustment")
pub fn right_ankle_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `RightAnkleTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightAnkleTposeAdjustment")
pub fn set_right_ankle_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `RightClavicle` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "RightClavicle")
pub fn right_clavicle(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `RightClavicle` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "RightClavicle")
pub fn set_right_clavicle(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `RightClavicleRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightClavicleRangeMax")
pub fn right_clavicle_range_max(
  self: Instance(HumanoidRigDescription),
) -> Vector3

/// Sets the `RightClavicleRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightClavicleRangeMax")
pub fn set_right_clavicle_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightClavicleRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightClavicleRangeMin")
pub fn right_clavicle_range_min(
  self: Instance(HumanoidRigDescription),
) -> Vector3

/// Sets the `RightClavicleRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightClavicleRangeMin")
pub fn set_right_clavicle_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightClavicleSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightClavicleSize")
pub fn right_clavicle_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `RightClavicleSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightClavicleSize")
pub fn set_right_clavicle_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `RightClavicleTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightClavicleTposeAdjustment")
pub fn right_clavicle_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `RightClavicleTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightClavicleTposeAdjustment")
pub fn set_right_clavicle_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `RightElbow` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "RightElbow")
pub fn right_elbow(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `RightElbow` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "RightElbow")
pub fn set_right_elbow(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `RightElbowRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightElbowRangeMax")
pub fn right_elbow_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `RightElbowRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightElbowRangeMax")
pub fn set_right_elbow_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightElbowRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightElbowRangeMin")
pub fn right_elbow_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `RightElbowRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightElbowRangeMin")
pub fn set_right_elbow_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightElbowSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightElbowSize")
pub fn right_elbow_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `RightElbowSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightElbowSize")
pub fn set_right_elbow_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `RightElbowTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightElbowTposeAdjustment")
pub fn right_elbow_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `RightElbowTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightElbowTposeAdjustment")
pub fn set_right_elbow_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `RightHip` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "RightHip")
pub fn right_hip(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `RightHip` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "RightHip")
pub fn set_right_hip(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `RightHipRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightHipRangeMax")
pub fn right_hip_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `RightHipRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightHipRangeMax")
pub fn set_right_hip_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightHipRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightHipRangeMin")
pub fn right_hip_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `RightHipRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightHipRangeMin")
pub fn set_right_hip_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightHipSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightHipSize")
pub fn right_hip_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `RightHipSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightHipSize")
pub fn set_right_hip_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `RightHipTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightHipTposeAdjustment")
pub fn right_hip_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `RightHipTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightHipTposeAdjustment")
pub fn set_right_hip_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `RightKnee` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "RightKnee")
pub fn right_knee(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `RightKnee` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "RightKnee")
pub fn set_right_knee(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `RightKneeRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightKneeRangeMax")
pub fn right_knee_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `RightKneeRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightKneeRangeMax")
pub fn set_right_knee_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightKneeRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightKneeRangeMin")
pub fn right_knee_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `RightKneeRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightKneeRangeMin")
pub fn set_right_knee_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightKneeSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightKneeSize")
pub fn right_knee_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `RightKneeSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightKneeSize")
pub fn set_right_knee_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `RightKneeTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightKneeTposeAdjustment")
pub fn right_knee_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `RightKneeTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightKneeTposeAdjustment")
pub fn set_right_knee_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `RightShoulder` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "RightShoulder")
pub fn right_shoulder(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `RightShoulder` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "RightShoulder")
pub fn set_right_shoulder(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `RightShoulderRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightShoulderRangeMax")
pub fn right_shoulder_range_max(
  self: Instance(HumanoidRigDescription),
) -> Vector3

/// Sets the `RightShoulderRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightShoulderRangeMax")
pub fn set_right_shoulder_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightShoulderRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightShoulderRangeMin")
pub fn right_shoulder_range_min(
  self: Instance(HumanoidRigDescription),
) -> Vector3

/// Sets the `RightShoulderRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightShoulderRangeMin")
pub fn set_right_shoulder_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightShoulderSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightShoulderSize")
pub fn right_shoulder_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `RightShoulderSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightShoulderSize")
pub fn set_right_shoulder_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `RightShoulderTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightShoulderTposeAdjustment")
pub fn right_shoulder_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `RightShoulderTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightShoulderTposeAdjustment")
pub fn set_right_shoulder_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `RightToeBase` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "RightToeBase")
pub fn right_toe_base(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `RightToeBase` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "RightToeBase")
pub fn set_right_toe_base(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `RightToeBaseRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightToeBaseRangeMax")
pub fn right_toe_base_range_max(
  self: Instance(HumanoidRigDescription),
) -> Vector3

/// Sets the `RightToeBaseRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightToeBaseRangeMax")
pub fn set_right_toe_base_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightToeBaseRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightToeBaseRangeMin")
pub fn right_toe_base_range_min(
  self: Instance(HumanoidRigDescription),
) -> Vector3

/// Sets the `RightToeBaseRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightToeBaseRangeMin")
pub fn set_right_toe_base_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightToeBaseSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightToeBaseSize")
pub fn right_toe_base_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `RightToeBaseSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightToeBaseSize")
pub fn set_right_toe_base_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `RightToeBaseTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightToeBaseTposeAdjustment")
pub fn right_toe_base_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `RightToeBaseTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightToeBaseTposeAdjustment")
pub fn set_right_toe_base_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `RightWrist` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "RightWrist")
pub fn right_wrist(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `RightWrist` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "RightWrist")
pub fn set_right_wrist(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `RightWristRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightWristRangeMax")
pub fn right_wrist_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `RightWristRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightWristRangeMax")
pub fn set_right_wrist_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightWristRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightWristRangeMin")
pub fn right_wrist_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `RightWristRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightWristRangeMin")
pub fn set_right_wrist_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RightWristSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightWristSize")
pub fn right_wrist_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `RightWristSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightWristSize")
pub fn set_right_wrist_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `RightWristTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RightWristTposeAdjustment")
pub fn right_wrist_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
) -> CFrame

/// Sets the `RightWristTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RightWristTposeAdjustment")
pub fn set_right_wrist_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Root` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "Root")
pub fn root(self: Instance(HumanoidRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Root` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "Root")
pub fn set_root(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `RootRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RootRangeMax")
pub fn root_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `RootRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RootRangeMax")
pub fn set_root_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RootRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RootRangeMin")
pub fn root_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `RootRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RootRangeMin")
pub fn set_root_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RootSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RootSize")
pub fn root_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `RootSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RootSize")
pub fn set_root_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `RootTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "RootTposeAdjustment")
pub fn root_tpose_adjustment(self: Instance(HumanoidRigDescription)) -> CFrame

/// Sets the `RootTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "RootTposeAdjustment")
pub fn set_root_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Spine` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "Spine")
pub fn spine(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `Spine` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "Spine")
pub fn set_spine(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `SpineRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "SpineRangeMax")
pub fn spine_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `SpineRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "SpineRangeMax")
pub fn set_spine_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `SpineRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "SpineRangeMin")
pub fn spine_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `SpineRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "SpineRangeMin")
pub fn set_spine_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `SpineSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "SpineSize")
pub fn spine_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `SpineSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "SpineSize")
pub fn set_spine_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `SpineTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "SpineTposeAdjustment")
pub fn spine_tpose_adjustment(self: Instance(HumanoidRigDescription)) -> CFrame

/// Sets the `SpineTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "SpineTposeAdjustment")
pub fn set_spine_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Waist` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get_option", "Waist")
pub fn waist(
  self: Instance(HumanoidRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `Waist` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set_option", "Waist")
pub fn set_waist(
  self: Instance(HumanoidRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `WaistRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "WaistRangeMax")
pub fn waist_range_max(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `WaistRangeMax` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "WaistRangeMax")
pub fn set_waist_range_max(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `WaistRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "WaistRangeMin")
pub fn waist_range_min(self: Instance(HumanoidRigDescription)) -> Vector3

/// Sets the `WaistRangeMin` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "WaistRangeMin")
pub fn set_waist_range_min(
  self: Instance(HumanoidRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `WaistSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "WaistSize")
pub fn waist_size(self: Instance(HumanoidRigDescription)) -> Float

/// Sets the `WaistSize` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "WaistSize")
pub fn set_waist_size(
  self: Instance(HumanoidRigDescription),
  value value: Float,
) -> Nil

/// Reads the `WaistTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:get", "WaistTposeAdjustment")
pub fn waist_tpose_adjustment(self: Instance(HumanoidRigDescription)) -> CFrame

/// Sets the `WaistTposeAdjustment` property of `HumanoidRigDescription`.
@external(javascript, "roblox:set", "WaistTposeAdjustment")
pub fn set_waist_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  value value: CFrame,
) -> Nil

/// Calls `HumanoidRigDescription:GetJoint`.
@external(javascript, "roblox:method_option", "GetJoint")
pub fn get_joint(
  self: Instance(HumanoidRigDescription),
  label label: rig_label.RigLabel,
) -> Option(Instance(Unknown))

/// Calls `HumanoidRigDescription:GetJointFromName`.
@external(javascript, "roblox:method_option", "GetJointFromName")
pub fn get_joint_from_name(
  self: Instance(HumanoidRigDescription),
  name name: String,
) -> Option(Instance(Unknown))

/// Calls `HumanoidRigDescription:GetJointNames`.
@external(javascript, "roblox:method_array", "GetJointNames")
pub fn get_joint_names(self: Instance(HumanoidRigDescription)) -> Array(Variant)

/// Calls `HumanoidRigDescription:GetR15JointLabels`.
@external(javascript, "roblox:method_array", "GetR15JointLabels")
pub fn get_r15_joint_labels(
  self: Instance(HumanoidRigDescription),
) -> Array(Variant)

/// Calls `HumanoidRigDescription:GetR15JointNames`.
@external(javascript, "roblox:method_array", "GetR15JointNames")
pub fn get_r15_joint_names(
  self: Instance(HumanoidRigDescription),
) -> Array(Variant)

/// Calls `HumanoidRigDescription:GetR6JointNames`.
@external(javascript, "roblox:method_array", "GetR6JointNames")
pub fn get_r6_joint_names(
  self: Instance(HumanoidRigDescription),
) -> Array(Variant)

/// Calls `HumanoidRigDescription:SetJoint`.
@external(javascript, "roblox:method", "SetJoint")
pub fn set_joint(
  self: Instance(HumanoidRigDescription),
  label label: rig_label.RigLabel,
  joint joint: Instance(sub_1),
) -> Nil

/// Calls `HumanoidRigDescription:SetTposeAdjustment`.
@external(javascript, "roblox:method", "SetTposeAdjustment")
pub fn set_tpose_adjustment(
  self: Instance(HumanoidRigDescription),
  label label: rig_label.RigLabel,
  transform transform: CFrame,
) -> Nil
