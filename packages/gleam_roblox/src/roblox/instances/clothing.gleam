import roblox/types.{
  type ClassToken, type Clothing, type Color3, type Instance, type Unknown,
}

/// Class token for narrowing values to `Clothing`.
pub fn class() -> ClassToken(Instance(Clothing(Unknown))) {
  types.class_token("Clothing")
}

/// Reads the `Color3` property of `Clothing`.
@external(javascript, "roblox:get", "Color3")
pub fn color3(self: Instance(Clothing(sub))) -> Color3

/// Sets the `Color3` property of `Clothing`.
@external(javascript, "roblox:set", "Color3")
pub fn set_color3(self: Instance(Clothing(sub)), value value: Color3) -> Nil
