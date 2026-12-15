import roblox/types.{type ClassToken, type ForceField, type Instance}

/// Class token for narrowing values to `ForceField`.
pub fn class() -> ClassToken(Instance(ForceField)) {
  types.class_token("ForceField")
}

/// Creates a new `ForceField` instance.
@external(javascript, "roblox:new", "ForceField")
pub fn new() -> Instance(ForceField)

/// Reads the `Visible` property of `ForceField`.
@external(javascript, "roblox:get", "Visible")
pub fn visible(self: Instance(ForceField)) -> Bool

/// Sets the `Visible` property of `ForceField`.
@external(javascript, "roblox:set", "Visible")
pub fn set_visible(self: Instance(ForceField), value value: Bool) -> Nil
