import gleam/option.{type Option}
import roblox/enums/digits_rig_description_side
import roblox/enums/rig_label
import roblox/types.{
  type CFrame, type ClassToken, type DigitsRigDescription, type Instance,
  type Unknown, type Vector3,
}

/// Class token for narrowing values to `DigitsRigDescription`.
pub fn class() -> ClassToken(Instance(DigitsRigDescription)) {
  types.class_token("DigitsRigDescription")
}

/// Creates a new `DigitsRigDescription` instance.
@external(javascript, "roblox:new", "DigitsRigDescription")
pub fn new() -> Instance(DigitsRigDescription)

/// Reads the `Index1` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Index1")
pub fn index1(self: Instance(DigitsRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Index1` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Index1")
pub fn set_index1(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Index1TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Index1TposeAdjustment")
pub fn index1_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Index1TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Index1TposeAdjustment")
pub fn set_index1_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Index2` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Index2")
pub fn index2(self: Instance(DigitsRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Index2` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Index2")
pub fn set_index2(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Index2TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Index2TposeAdjustment")
pub fn index2_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Index2TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Index2TposeAdjustment")
pub fn set_index2_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Index3` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Index3")
pub fn index3(self: Instance(DigitsRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Index3` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Index3")
pub fn set_index3(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Index3TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Index3TposeAdjustment")
pub fn index3_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Index3TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Index3TposeAdjustment")
pub fn set_index3_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `IndexRange` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "IndexRange")
pub fn index_range(self: Instance(DigitsRigDescription)) -> Vector3

/// Sets the `IndexRange` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "IndexRange")
pub fn set_index_range(
  self: Instance(DigitsRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `IndexSize` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "IndexSize")
pub fn index_size(self: Instance(DigitsRigDescription)) -> Float

/// Sets the `IndexSize` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "IndexSize")
pub fn set_index_size(
  self: Instance(DigitsRigDescription),
  value value: Float,
) -> Nil

/// Reads the `Middle1` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Middle1")
pub fn middle1(
  self: Instance(DigitsRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `Middle1` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Middle1")
pub fn set_middle1(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Middle1TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Middle1TposeAdjustment")
pub fn middle1_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Middle1TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Middle1TposeAdjustment")
pub fn set_middle1_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Middle2` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Middle2")
pub fn middle2(
  self: Instance(DigitsRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `Middle2` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Middle2")
pub fn set_middle2(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Middle2TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Middle2TposeAdjustment")
pub fn middle2_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Middle2TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Middle2TposeAdjustment")
pub fn set_middle2_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Middle3` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Middle3")
pub fn middle3(
  self: Instance(DigitsRigDescription),
) -> Option(Instance(Unknown))

/// Sets the `Middle3` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Middle3")
pub fn set_middle3(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Middle3TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Middle3TposeAdjustment")
pub fn middle3_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Middle3TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Middle3TposeAdjustment")
pub fn set_middle3_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `MiddleRange` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "MiddleRange")
pub fn middle_range(self: Instance(DigitsRigDescription)) -> Vector3

/// Sets the `MiddleRange` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "MiddleRange")
pub fn set_middle_range(
  self: Instance(DigitsRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `MiddleSize` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "MiddleSize")
pub fn middle_size(self: Instance(DigitsRigDescription)) -> Float

/// Sets the `MiddleSize` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "MiddleSize")
pub fn set_middle_size(
  self: Instance(DigitsRigDescription),
  value value: Float,
) -> Nil

/// Reads the `Pinky1` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Pinky1")
pub fn pinky1(self: Instance(DigitsRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Pinky1` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Pinky1")
pub fn set_pinky1(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Pinky1TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Pinky1TposeAdjustment")
pub fn pinky1_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Pinky1TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Pinky1TposeAdjustment")
pub fn set_pinky1_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Pinky2` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Pinky2")
pub fn pinky2(self: Instance(DigitsRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Pinky2` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Pinky2")
pub fn set_pinky2(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Pinky2TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Pinky2TposeAdjustment")
pub fn pinky2_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Pinky2TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Pinky2TposeAdjustment")
pub fn set_pinky2_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Pinky3` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Pinky3")
pub fn pinky3(self: Instance(DigitsRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Pinky3` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Pinky3")
pub fn set_pinky3(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Pinky3TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Pinky3TposeAdjustment")
pub fn pinky3_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Pinky3TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Pinky3TposeAdjustment")
pub fn set_pinky3_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `PinkyRange` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "PinkyRange")
pub fn pinky_range(self: Instance(DigitsRigDescription)) -> Vector3

/// Sets the `PinkyRange` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "PinkyRange")
pub fn set_pinky_range(
  self: Instance(DigitsRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `PinkySize` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "PinkySize")
pub fn pinky_size(self: Instance(DigitsRigDescription)) -> Float

/// Sets the `PinkySize` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "PinkySize")
pub fn set_pinky_size(
  self: Instance(DigitsRigDescription),
  value value: Float,
) -> Nil

/// Reads the `Ring1` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Ring1")
pub fn ring1(self: Instance(DigitsRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Ring1` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Ring1")
pub fn set_ring1(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Ring1TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Ring1TposeAdjustment")
pub fn ring1_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Ring1TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Ring1TposeAdjustment")
pub fn set_ring1_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Ring2` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Ring2")
pub fn ring2(self: Instance(DigitsRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Ring2` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Ring2")
pub fn set_ring2(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Ring2TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Ring2TposeAdjustment")
pub fn ring2_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Ring2TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Ring2TposeAdjustment")
pub fn set_ring2_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Ring3` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Ring3")
pub fn ring3(self: Instance(DigitsRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Ring3` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Ring3")
pub fn set_ring3(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Ring3TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Ring3TposeAdjustment")
pub fn ring3_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Ring3TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Ring3TposeAdjustment")
pub fn set_ring3_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `RingRange` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "RingRange")
pub fn ring_range(self: Instance(DigitsRigDescription)) -> Vector3

/// Sets the `RingRange` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "RingRange")
pub fn set_ring_range(
  self: Instance(DigitsRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `RingSize` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "RingSize")
pub fn ring_size(self: Instance(DigitsRigDescription)) -> Float

/// Sets the `RingSize` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "RingSize")
pub fn set_ring_size(
  self: Instance(DigitsRigDescription),
  value value: Float,
) -> Nil

/// Reads the `Side` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Side")
pub fn side(
  self: Instance(DigitsRigDescription),
) -> digits_rig_description_side.DigitsRigDescriptionSide

/// Sets the `Side` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Side")
pub fn set_side(
  self: Instance(DigitsRigDescription),
  value value: digits_rig_description_side.DigitsRigDescriptionSide,
) -> Nil

/// Reads the `Thumb1` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Thumb1")
pub fn thumb1(self: Instance(DigitsRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Thumb1` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Thumb1")
pub fn set_thumb1(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Thumb1TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Thumb1TposeAdjustment")
pub fn thumb1_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Thumb1TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Thumb1TposeAdjustment")
pub fn set_thumb1_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Thumb2` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Thumb2")
pub fn thumb2(self: Instance(DigitsRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Thumb2` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Thumb2")
pub fn set_thumb2(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Thumb2TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Thumb2TposeAdjustment")
pub fn thumb2_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Thumb2TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Thumb2TposeAdjustment")
pub fn set_thumb2_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `Thumb3` property of `DigitsRigDescription`.
@external(javascript, "roblox:get_option", "Thumb3")
pub fn thumb3(self: Instance(DigitsRigDescription)) -> Option(Instance(Unknown))

/// Sets the `Thumb3` property of `DigitsRigDescription`.
@external(javascript, "roblox:set_option", "Thumb3")
pub fn set_thumb3(
  self: Instance(DigitsRigDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Thumb3TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "Thumb3TposeAdjustment")
pub fn thumb3_tpose_adjustment(self: Instance(DigitsRigDescription)) -> CFrame

/// Sets the `Thumb3TposeAdjustment` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "Thumb3TposeAdjustment")
pub fn set_thumb3_tpose_adjustment(
  self: Instance(DigitsRigDescription),
  value value: CFrame,
) -> Nil

/// Reads the `ThumbRange` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "ThumbRange")
pub fn thumb_range(self: Instance(DigitsRigDescription)) -> Vector3

/// Sets the `ThumbRange` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "ThumbRange")
pub fn set_thumb_range(
  self: Instance(DigitsRigDescription),
  value value: Vector3,
) -> Nil

/// Reads the `ThumbSize` property of `DigitsRigDescription`.
@external(javascript, "roblox:get", "ThumbSize")
pub fn thumb_size(self: Instance(DigitsRigDescription)) -> Float

/// Sets the `ThumbSize` property of `DigitsRigDescription`.
@external(javascript, "roblox:set", "ThumbSize")
pub fn set_thumb_size(
  self: Instance(DigitsRigDescription),
  value value: Float,
) -> Nil

/// Calls `DigitsRigDescription:GetFingerControl`.
@external(javascript, "roblox:method", "GetFingerControl")
pub fn get_finger_control(
  self: Instance(DigitsRigDescription),
  finger_index finger_index: Int,
) -> Vector3

/// Calls `DigitsRigDescription:GetFingerTip`.
@external(javascript, "roblox:method", "GetFingerTip")
pub fn get_finger_tip(
  self: Instance(DigitsRigDescription),
  finger_index finger_index: Int,
) -> Vector3

/// Calls `DigitsRigDescription:SetFingerControl`.
@external(javascript, "roblox:method", "SetFingerControl")
pub fn set_finger_control(
  self: Instance(DigitsRigDescription),
  finger_index finger_index: Int,
  control control: Vector3,
) -> Nil

/// Calls `DigitsRigDescription:SetFingerTip`.
@external(javascript, "roblox:method", "SetFingerTip")
pub fn set_finger_tip(
  self: Instance(DigitsRigDescription),
  finger_index finger_index: Int,
  point point: Vector3,
) -> Nil

/// Calls `DigitsRigDescription:SetJoint`.
@external(javascript, "roblox:method", "SetJoint")
pub fn set_joint(
  self: Instance(DigitsRigDescription),
  label label: rig_label.RigLabel,
  joint joint: Instance(sub_1),
) -> Nil
