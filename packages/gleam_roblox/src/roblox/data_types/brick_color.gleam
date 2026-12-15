import roblox/types.{type BrickColor, type Color3}

/// Constructs a `BrickColor` by Roblox color name.
@external(javascript, "roblox:call:BrickColor", "new")
pub fn new(name: String) -> BrickColor

/// Returns the `Color3` equivalent of a `BrickColor`.
@external(javascript, "roblox:get", "Color")
pub fn color(brick_color: BrickColor) -> Color3

/// Returns the Roblox name of a `BrickColor`.
@external(javascript, "roblox:get", "Name")
pub fn name(brick_color: BrickColor) -> String
