import roblox/types.{type ClassToken, type Instance, type PathfindingModifier}

/// Class token for narrowing values to `PathfindingModifier`.
pub fn class() -> ClassToken(Instance(PathfindingModifier)) {
  types.class_token("PathfindingModifier")
}

/// Creates a new `PathfindingModifier` instance.
@external(javascript, "roblox:new", "PathfindingModifier")
pub fn new() -> Instance(PathfindingModifier)

/// Reads the `Label` property of `PathfindingModifier`.
@external(javascript, "roblox:get", "Label")
pub fn label(self: Instance(PathfindingModifier)) -> String

/// Sets the `Label` property of `PathfindingModifier`.
@external(javascript, "roblox:set", "Label")
pub fn set_label(
  self: Instance(PathfindingModifier),
  value value: String,
) -> Nil

/// Reads the `PassThrough` property of `PathfindingModifier`.
@external(javascript, "roblox:get", "PassThrough")
pub fn pass_through(self: Instance(PathfindingModifier)) -> Bool

/// Sets the `PassThrough` property of `PathfindingModifier`.
@external(javascript, "roblox:set", "PassThrough")
pub fn set_pass_through(
  self: Instance(PathfindingModifier),
  value value: Bool,
) -> Nil
