import roblox/enums/in_out
import roblox/enums/left_right
import roblox/enums/normal_id
import roblox/enums/top_bottom
import roblox/types.{type ClassToken, type Feature, type Instance, type Unknown}

/// Class token for narrowing values to `Feature`.
pub fn class() -> ClassToken(Instance(Feature(Unknown))) {
  types.class_token("Feature")
}

/// Reads the `FaceId` property of `Feature`.
@external(javascript, "roblox:get", "FaceId")
pub fn face_id(self: Instance(Feature(sub))) -> normal_id.NormalId

/// Sets the `FaceId` property of `Feature`.
@external(javascript, "roblox:set", "FaceId")
pub fn set_face_id(
  self: Instance(Feature(sub)),
  value value: normal_id.NormalId,
) -> Nil

/// Reads the `InOut` property of `Feature`.
@external(javascript, "roblox:get", "InOut")
pub fn in_out(self: Instance(Feature(sub))) -> in_out.InOut

/// Sets the `InOut` property of `Feature`.
@external(javascript, "roblox:set", "InOut")
pub fn set_in_out(
  self: Instance(Feature(sub)),
  value value: in_out.InOut,
) -> Nil

/// Reads the `LeftRight` property of `Feature`.
@external(javascript, "roblox:get", "LeftRight")
pub fn left_right(self: Instance(Feature(sub))) -> left_right.LeftRight

/// Sets the `LeftRight` property of `Feature`.
@external(javascript, "roblox:set", "LeftRight")
pub fn set_left_right(
  self: Instance(Feature(sub)),
  value value: left_right.LeftRight,
) -> Nil

/// Reads the `TopBottom` property of `Feature`.
@external(javascript, "roblox:get", "TopBottom")
pub fn top_bottom(self: Instance(Feature(sub))) -> top_bottom.TopBottom

/// Sets the `TopBottom` property of `Feature`.
@external(javascript, "roblox:set", "TopBottom")
pub fn set_top_bottom(
  self: Instance(Feature(sub)),
  value value: top_bottom.TopBottom,
) -> Nil
