import roblox/types.{
  type ClassToken, type Instance, type JointInstance, type Motor, type Motor6D,
}

/// Class token for narrowing values to `Motor6D`.
pub fn class() -> ClassToken(Instance(JointInstance(Motor(Motor6D)))) {
  types.class_token("Motor6D")
}

/// Creates a new `Motor6D` instance.
@external(javascript, "roblox:new", "Motor6D")
pub fn new() -> Instance(JointInstance(Motor(Motor6D)))
