import roblox/types.{
  type ClassToken, type Controller, type HumanoidController, type Instance,
}

/// Class token for narrowing values to `HumanoidController`.
pub fn class() -> ClassToken(Instance(Controller(HumanoidController))) {
  types.class_token("HumanoidController")
}

/// Creates a new `HumanoidController` instance.
@external(javascript, "roblox:new", "HumanoidController")
pub fn new() -> Instance(Controller(HumanoidController))
