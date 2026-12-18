import roblox/types.{
  type Array, type Attachment, type CFrame, type ClassToken, type Exact,
  type Instance, type Unknown, type Vector3,
}

/// Class token for narrowing values to `Attachment`.
pub fn class() -> ClassToken(Instance(Attachment(Unknown))) {
  types.class_token("Attachment")
}

/// Creates a new `Attachment` instance.
@external(javascript, "roblox:new", "Attachment")
pub fn new() -> Instance(Attachment(Exact))

/// Reads the `Axis` property of `Attachment`.
@external(javascript, "roblox:get", "Axis")
pub fn axis(self: Instance(Attachment(sub))) -> Vector3

/// Sets the `Axis` property of `Attachment`.
@external(javascript, "roblox:set", "Axis")
pub fn set_axis(self: Instance(Attachment(sub)), value value: Vector3) -> Nil

/// Reads the `CFrame` property of `Attachment`.
@external(javascript, "roblox:get", "CFrame")
pub fn cframe(self: Instance(Attachment(sub))) -> CFrame

/// Sets the `CFrame` property of `Attachment`.
@external(javascript, "roblox:set", "CFrame")
pub fn set_cframe(self: Instance(Attachment(sub)), value value: CFrame) -> Nil

/// Reads the `SecondaryAxis` property of `Attachment`.
@external(javascript, "roblox:get", "SecondaryAxis")
pub fn secondary_axis(self: Instance(Attachment(sub))) -> Vector3

/// Sets the `SecondaryAxis` property of `Attachment`.
@external(javascript, "roblox:set", "SecondaryAxis")
pub fn set_secondary_axis(
  self: Instance(Attachment(sub)),
  value value: Vector3,
) -> Nil

/// Reads the `Visible` property of `Attachment`.
@external(javascript, "roblox:get", "Visible")
pub fn visible(self: Instance(Attachment(sub))) -> Bool

/// Sets the `Visible` property of `Attachment`.
@external(javascript, "roblox:set", "Visible")
pub fn set_visible(self: Instance(Attachment(sub)), value value: Bool) -> Nil

/// Reads the `WorldAxis` property of `Attachment`.
@external(javascript, "roblox:get", "WorldAxis")
pub fn world_axis(self: Instance(Attachment(sub))) -> Vector3

/// Sets the `WorldAxis` property of `Attachment`.
@external(javascript, "roblox:set", "WorldAxis")
pub fn set_world_axis(
  self: Instance(Attachment(sub)),
  value value: Vector3,
) -> Nil

/// Reads the `WorldCFrame` property of `Attachment`.
@external(javascript, "roblox:get", "WorldCFrame")
pub fn world_cframe(self: Instance(Attachment(sub))) -> CFrame

/// Sets the `WorldCFrame` property of `Attachment`.
@external(javascript, "roblox:set", "WorldCFrame")
pub fn set_world_cframe(
  self: Instance(Attachment(sub)),
  value value: CFrame,
) -> Nil

/// Reads the `WorldSecondaryAxis` property of `Attachment`.
@external(javascript, "roblox:get", "WorldSecondaryAxis")
pub fn world_secondary_axis(self: Instance(Attachment(sub))) -> Vector3

/// Sets the `WorldSecondaryAxis` property of `Attachment`.
@external(javascript, "roblox:set", "WorldSecondaryAxis")
pub fn set_world_secondary_axis(
  self: Instance(Attachment(sub)),
  value value: Vector3,
) -> Nil

/// Calls `Attachment:GetConstraints`.
@external(javascript, "roblox:method_array", "GetConstraints")
pub fn get_constraints(
  self: Instance(Attachment(sub)),
) -> Array(Instance(Unknown))
