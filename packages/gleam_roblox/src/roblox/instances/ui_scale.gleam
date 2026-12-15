import roblox/types.{type ClassToken, type Instance, type UIScale}

/// Class token for narrowing values to `UIScale`.
pub fn class() -> ClassToken(Instance(UIScale)) {
  types.class_token("UIScale")
}

/// Creates a new `UIScale` instance.
@external(javascript, "roblox:new", "UIScale")
pub fn new() -> Instance(UIScale)

/// Reads the `Scale` property of `UIScale`.
@external(javascript, "roblox:get", "Scale")
pub fn scale(self: Instance(UIScale)) -> Float

/// Sets the `Scale` property of `UIScale`.
@external(javascript, "roblox:set", "Scale")
pub fn set_scale(self: Instance(UIScale), value value: Float) -> Nil
