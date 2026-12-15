import roblox/types.{
  type Attachment, type Bone, type CFrame, type ClassToken, type Instance,
}

/// Class token for narrowing values to `Bone`.
pub fn class() -> ClassToken(Instance(Attachment(Bone))) {
  types.class_token("Bone")
}

/// Creates a new `Bone` instance.
@external(javascript, "roblox:new", "Bone")
pub fn new() -> Instance(Attachment(Bone))

/// Reads the `Transform` property of `Bone`.
@external(javascript, "roblox:get", "Transform")
pub fn transform(self: Instance(Attachment(Bone))) -> CFrame

/// Sets the `Transform` property of `Bone`.
@external(javascript, "roblox:set", "Transform")
pub fn set_transform(
  self: Instance(Attachment(Bone)),
  value value: CFrame,
) -> Nil

/// Reads the `TransformedWorldCFrame` property of `Bone`.
@external(javascript, "roblox:get", "TransformedWorldCFrame")
pub fn transformed_world_cframe(self: Instance(Attachment(Bone))) -> CFrame
