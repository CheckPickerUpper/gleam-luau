import roblox/types.{
  type AnimationRigData, type Array, type ClassToken, type Instance,
  type Variant,
}

/// Class token for narrowing values to `AnimationRigData`.
pub fn class() -> ClassToken(Instance(AnimationRigData)) {
  types.class_token("AnimationRigData")
}

/// Creates a new `AnimationRigData` instance.
@external(javascript, "roblox:new", "AnimationRigData")
pub fn new() -> Instance(AnimationRigData)

/// Calls `AnimationRigData:Inspect`.
@external(javascript, "roblox:method_array", "Inspect")
pub fn inspect(self: Instance(AnimationRigData)) -> Array(Variant)

/// Calls `AnimationRigData:LoadFromModel`.
@external(javascript, "roblox:method", "LoadFromModel")
pub fn load_from_model(
  self: Instance(AnimationRigData),
  model model: Instance(sub_1),
) -> Bool
