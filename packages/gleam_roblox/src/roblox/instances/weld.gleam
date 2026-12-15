import roblox/types.{
  type ClassToken, type Instance, type JointInstance, type Weld,
}

/// Class token for narrowing values to `Weld`.
pub fn class() -> ClassToken(Instance(JointInstance(Weld))) {
  types.class_token("Weld")
}

/// Creates a new `Weld` instance.
@external(javascript, "roblox:new", "Weld")
pub fn new() -> Instance(JointInstance(Weld))
