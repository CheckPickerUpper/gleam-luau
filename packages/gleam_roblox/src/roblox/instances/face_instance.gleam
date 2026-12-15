import roblox/enums/normal_id
import roblox/types.{
  type ClassToken, type FaceInstance, type Instance, type Unknown,
}

/// Class token for narrowing values to `FaceInstance`.
pub fn class() -> ClassToken(Instance(FaceInstance(Unknown))) {
  types.class_token("FaceInstance")
}

/// Reads the `Face` property of `FaceInstance`.
@external(javascript, "roblox:get", "Face")
pub fn face(self: Instance(FaceInstance(sub))) -> normal_id.NormalId

/// Sets the `Face` property of `FaceInstance`.
@external(javascript, "roblox:set", "Face")
pub fn set_face(
  self: Instance(FaceInstance(sub)),
  value value: normal_id.NormalId,
) -> Nil
