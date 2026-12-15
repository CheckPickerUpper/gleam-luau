import roblox/types.{
  type ClassToken, type Instance, type UISizeConstraint, type Vector2,
}

/// Class token for narrowing values to `UISizeConstraint`.
pub fn class() -> ClassToken(Instance(UISizeConstraint)) {
  types.class_token("UISizeConstraint")
}

/// Creates a new `UISizeConstraint` instance.
@external(javascript, "roblox:new", "UISizeConstraint")
pub fn new() -> Instance(UISizeConstraint)

/// Reads the `MaxSize` property of `UISizeConstraint`.
@external(javascript, "roblox:get", "MaxSize")
pub fn max_size(self: Instance(UISizeConstraint)) -> Vector2

/// Sets the `MaxSize` property of `UISizeConstraint`.
@external(javascript, "roblox:set", "MaxSize")
pub fn set_max_size(
  self: Instance(UISizeConstraint),
  value value: Vector2,
) -> Nil

/// Reads the `MinSize` property of `UISizeConstraint`.
@external(javascript, "roblox:get", "MinSize")
pub fn min_size(self: Instance(UISizeConstraint)) -> Vector2

/// Sets the `MinSize` property of `UISizeConstraint`.
@external(javascript, "roblox:set", "MinSize")
pub fn set_min_size(
  self: Instance(UISizeConstraint),
  value value: Vector2,
) -> Nil
